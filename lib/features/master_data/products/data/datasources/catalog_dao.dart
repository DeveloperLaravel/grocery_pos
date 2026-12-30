import 'package:grocery_pos/app/di/injection.dart' show getIt;
import 'package:grocery_pos/core/staff/access.dart' show StaffSession;
import 'package:grocery_pos/features/master_data/products/domain/entities/repack.dart';
import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import '../../domain/entities/catalog.dart';

part 'repack.dart';

@lazySingleton
class CatalogDao {
  final AppDatabase db;
  CatalogDao(this.db);

  Stream<void> dashboardChanges() => db
      .tableUpdates(
        TableUpdateQuery.onAllTables([db.products, db.productStocks, db.sales]),
      )
      .map((_) {});
  Stream<CatalogIndex> watch() => db
      .customSelect(
        '''
 SELECT product_id AS ref, barcode AS label, 'code' AS kind, is_default AS priority FROM product_barcodes WHERE is_active=1
 UNION ALL SELECT product_id,image_path,'photo',is_primary FROM product_images
 UNION ALL SELECT id,name,'category',0 FROM categories
 UNION ALL SELECT id,name,'brand',0 FROM brands
 ORDER BY priority DESC
 ''',
        readsFrom: {
          db.productUnits,
          db.productStocks,
          db.productBarcodes,
          db.productImages,
          db.categories,
          db.brands,
        },
      )
      .watch()
      .asyncMap((rows) async {
        final codes = <int, List<String>>{};
        final photos = <int, String>{};
        final categories = <int, String>{};
        final brands = <int, String>{};
        for (final row in rows) {
          final id = row.read<int>('ref'), label = row.read<String>('label');
          switch (row.read<String>('kind')) {
            case 'code':
              (codes[id] ??= []).add(label);
            case 'photo':
              photos[id] ??= label;
            case 'category':
              categories[id] = label;
            case 'brand':
              brands[id] = label;
          }
        }
        final units = <int, List<PackDraft>>{};
        for (final u
            in await (db.select(db.productUnits)
                  ..where((r) => r.isActive.equals(true))
                  ..orderBy([(r) => OrderingTerm.asc(r.sortOrder)]))
                .get()) {
          (units[u.productId] ??= []).add(_pack(u, []));
        }
        return CatalogIndex(
          units: Map.unmodifiable(
            units.map(
              (key, list) => MapEntry(key, List<PackDraft>.unmodifiable(list)),
            ),
          ),
          codes: codes,
          photos: photos,
          categories: categories,
          brands: brands,
        );
      });

  Future<ProductOptions> options(int? id) async {
    final stores = await (db.select(
      db.stores,
    )..where((s) => s.isActive.equals(true))).get();
    final balances = <int, double>{};
    final limits = <int, double>{};
    if (id != null) {
      for (final row in await (db.select(
        db.productStocks,
      )..where((s) => s.productId.equals(id))).get()) {
        balances[row.storeId] = row.availableQuantity;
        limits[row.storeId] = row.minStock;
      }
    }
    final codes = id == null
        ? <ProductBarcodeDb>[]
        : await db.productsDao.getProductBarcodes(id);
    final p = id == null ? null : await db.productsDao.getProductById(id);
    final units = id == null
        ? <ProductUnitDb>[]
        : await db.productsDao.getProductUnits(id);
    final recent = id == null
        ? []
        : await (db.select(db.stockMovements)
                ..where((r) => r.productId.equals(id))
                ..orderBy([(r) => OrderingTerm.desc(r.movementDate)])
                ..limit(50))
              .get();
    return (
      units: List<PackDraft>.unmodifiable([
        if (p != null && !units.any((u) => u.isBaseUnit))
          PackDraft(
            name: p.baseUnit,
            cost: p.costPrice,
            sale: p.salePrice,
            base: true,
            preferred: !units.any((u) => u.isDefault),
          ),
        ...units.map((u) => _pack(u, codes)),
      ]),
      type: p?.productType ?? 'piece',
      decimal: p?.allowDecimalQuantity ?? false,
      balances: Map<int, double>.unmodifiable(balances),
      untouched: recent.isEmpty && await _unused(id),
      history: List<String>.unmodifiable([
        for (final r in recent)
          '${r.movementDate.toLocal().toString().substring(0, 16)} • ${r.movementNumber}\n${r.enteredQuantity} ${r.unitName} | ${r.previousQuantity} ← ${r.newQuantity} • مخزن ${r.storeId}',
      ]),
      barcode:
          codes.where((c) => c.isActive && c.isDefault).firstOrNull?.barcode ??
          '',
      stores: Map<int, String>.unmodifiable({
        for (final s in stores) s.id: s.name,
      }),
      limits: Map<int, double>.unmodifiable(limits),
      mainStore:
          stores.where((s) => s.isMain).firstOrNull?.id ??
          stores.firstOrNull?.id,
    );
  }

  Future<int> save(
    Future<int> Function() persist,
    CatalogChanges changes,
  ) => db.transaction(() async {
    final id = await persist();
    final dao = db.productsDao;
    final p = await dao.getProductById(id);
    if (p == null) throw StateError('تعذر حفظ المنتج');
    if (changes.units != null) {
      await _saveUnits(p, changes.units!);
    } else {
      await (db.update(db.productUnits)
            ..where((r) => r.productId.equals(id) & r.isBaseUnit.equals(true)))
          .write(
            ProductUnitsCompanion(
              costPrice: Value(p.costPrice),
              salePrice: Value(p.salePrice),
            ),
          );
    }
    if (changes.barcode.isNotEmpty) {
      final existing = await dao.getBarcode(changes.barcode);
      if (existing != null &&
          (existing.productId != id ||
              existing.productUnitId != null ||
              !existing.isActive)) {
        throw StateError('الباركود مستخدم أو معطّل');
      }
      final codeId =
          existing?.id ??
          await dao.insertProductBarcode(
            ProductBarcodesCompanion.insert(
              productId: id,
              barcode: changes.barcode,
            ),
          );
      if (existing?.isDefault != true) {
        await dao.setDefaultBarcode(productId: id, barcodeId: codeId);
      }
    }
    if (changes.store != null && changes.minimum != null) {
      final store = changes.store!;
      final value = Value(changes.minimum!);
      await db
          .into(db.productStocks)
          .insert(
            ProductStocksCompanion.insert(
              productId: id,
              storeId: store,
              minStock: value,
            ),
            onConflict: DoUpdate(
              (_) => ProductStocksCompanion(minStock: value),
              target: [db.productStocks.storeId, db.productStocks.productId],
            ),
          );
    }
    final previous = await dao.getProductImages(id);
    for (final (order, path) in changes.photos.indexed) {
      await dao.insertProductImage(
        ProductImagesCompanion.insert(
          productId: id,
          imagePath: path,
          isPrimary: Value(previous.isEmpty && order == 0),
          sortOrder: Value(previous.length + order),
        ),
      );
    }
    if (changes.opening != null) await _move(id, changes.opening!);
    return id;
  });

  PackDraft _pack(ProductUnitDb u, List<ProductBarcodeDb> codes) => PackDraft(
    id: u.id,
    name: u.unitName,
    factor: u.conversionFactor,
    cost: u.costPrice,
    sale: u.salePrice,
    base: u.isBaseUnit,
    preferred: u.isDefault,
    active: u.isActive,
    order: u.sortOrder,
    code:
        codes
            .where((b) => b.isActive && b.productUnitId == u.id)
            .firstOrNull
            ?.barcode ??
        '',
  );

  Future<bool> _unused(int? id) async =>
      id == null || !await db.productUnitsDao.hasActivity(id);
  Future<void> applyEdits(List<CatalogEdit> edits) => db.transaction(() async {
    for (final e in edits) {
      final product = await db.productsDao.getProductById(e.product);
      if (product == null) throw StateError('المنتج غير موجود');
      if (e.units != null) await _saveUnits(product, e.units!);
      if (e.stock != null) await _move(e.product, e.stock!);
      if (e.active != null) {
        await (db.update(
          db.products,
        )..where((r) => r.id.equals(e.product))).write(
          ProductsCompanion(
            isActive: Value(e.active!),
            updatedAt: Value(DateTime.now()),
          ),
        );
      }
    }
  });

  Future<void> _saveUnits(ProductDb p, List<PackDraft> packs) async {
    PackDraft.validate(packs, p.allowDecimalQuantity);
    final previous = await db.productsDao.getProductUnits(p.id);
    final base = packs.singleWhere((u) => u.base);
    final oldBase = previous.where((u) => u.isBaseUnit).firstOrNull;
    final unused = await _unused(p.id);
    if (!unused &&
        (base.name != p.baseUnit || oldBase != null && oldBase.id != base.id)) {
      throw StateError('لا يمكن تغيير الوحدة الأساسية بعد بدء النشاط');
    }
    if (oldBase != null &&
        oldBase.id != base.id &&
        base.id != 0 &&
        (!getIt.isRegistered<StaffSession>() || !getIt<StaffSession>().admin)) {
      throw StateError('permission');
    }
    // Clear partial unique flags within the surrounding transaction before reassignment.
    await (db.update(
      db.productUnits,
    )..where((u) => u.productId.equals(p.id))).write(
      const ProductUnitsCompanion(
        isDefault: Value(false),
        isBaseUnit: Value(false),
      ),
    );
    final retained = <int>{};
    for (final u in packs) {
      final prior = previous
          .where(
            (r) =>
                r.id == u.id ||
                u.id == 0 && u.base && r.isBaseUnit && r.unitName == u.name,
          )
          .firstOrNull;
      if (u.id != 0 && prior == null) {
        throw StateError('تغيّرت الوحدات، أعد تحميل المنتج');
      }
      if (prior != null) {
        if (!retained.add(prior.id)) throw StateError('وحدة مكررة');
        if (!unused && prior.conversionFactor != u.factor) {
          throw StateError('عطّل الوحدة القديمة وأضف وحدة جديدة بمعامل مختلف');
        }
      }
      final entry = ProductUnitsCompanion.insert(
        productId: p.id,
        unitName: u.name.trim(),
        conversionFactor: Value(u.factor),
        costPrice: Value(u.cost),
        salePrice: Value(u.sale),
        sortOrder: Value(u.order),
        isBaseUnit: Value(u.base),
        isActive: Value(u.active),
        isDefault: Value(u.preferred),
        updatedAt: Value(DateTime.now()),
      );
      final int key;
      if (prior == null) {
        key = await db.into(db.productUnits).insert(entry);
      } else {
        key = prior.id;
        await (db.update(
          db.productUnits,
        )..where((r) => r.id.equals(key))).write(entry);
      }
      if (u.code.isNotEmpty) {
        final b = await db.productsDao.getBarcode(u.code);
        if (b == null) {
          await db.productsDao.insertProductBarcode(
            ProductBarcodesCompanion.insert(
              productId: p.id,
              productUnitId: Value(key),
              barcode: u.code,
            ),
          );
        } else if (b.productUnitId != key || !b.isActive) {
          throw StateError('باركود الوحدة مستخدم أو معطّل');
        }
      }
    }
    if (retained.length != previous.length) {
      throw StateError('لا يمكن حذف وحدات محفوظة، استخدم التعطيل');
    }
    await (db.update(db.products)..where((r) => r.id.equals(p.id))).write(
      ProductsCompanion(
        baseUnit: Value(base.name),
        costPrice: Value(base.cost),
        salePrice: Value(base.sale),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> _move(int id, StockEntry e) async {
    if (e.actor <= 0 ||
        e.token.isEmpty ||
        !e.quantity.isFinite ||
        e.quantity < 0 ||
        !e.cost.isFinite ||
        e.cost < 0) {
      throw StateError('راجع بيانات الحركة والمستخدم');
    }
    final product = await db.productsDao.getProductById(id);
    if (product == null || !product.isActive) {
      throw StateError('اختر منتجًا نشطًا');
    }
    if (!product.allowDecimalQuantity && e.quantity != e.quantity.truncate()) {
      throw StateError('هذا المنتج لا يسمح بالكسور');
    }
    var units = await db.productsDao.getProductUnits(id);
    if (units.isEmpty && product.baseUnit == e.unit && e.factor == 1) {
      await db.productsDao.insertProductUnit(
        ProductUnitsCompanion.insert(
          productId: id,
          unitName: product.baseUnit,
          isBaseUnit: const Value(true),
          isDefault: const Value(true),
          costPrice: Value(product.costPrice),
          salePrice: Value(product.salePrice),
        ),
      );
      units = await db.productsDao.getProductUnits(id);
    }
    final u = units
        .where((u) => u.unitName == e.unit && u.isActive)
        .firstOrNull;
    if (u == null || u.conversionFactor != e.factor) {
      throw StateError('تحقق من الوحدة ومعامل التحويل');
    }
    final stock =
        await (db.select(
              db.productStocks,
            )..where((r) => r.productId.equals(id) & r.storeId.equals(e.store)))
            .getSingleOrNull();
    if (e.action == StockAction.opening && !await _unused(id)) {
      throw StateError('سبق تسجيل نشاط مخزني لهذا المنتج');
    }
    final dao = db.stockMovementsDao;
    if (e.action == StockAction.transfer) {
      if (e.target == null) throw StateError('حدد المخزن المستلم');
      await dao.transferStock(
        fromStoreId: e.store,
        toStoreId: e.target!,
        productId: id,
        productUnitId: u.id,
        enteredQuantity: e.quantity,
        conversionFactor: e.factor,
        movementNumber: 'TR-${e.token}',
        createdBy: e.actor,
        note: e.note,
        movementDate: e.date,
      );
      return;
    }
    final count = e.action == StockAction.count;
    final delta = count
        ? e.baseQuantity - (stock?.quantity ?? 0)
        : e.baseQuantity;
    if (delta == 0) throw StateError('لا توجد كمية لتسجيلها');
    await dao.recordMovementInTransaction(
      storeId: e.store,
      productId: id,
      productUnitId: count ? null : u.id,
      enteredQuantity: count ? delta.abs() : e.quantity,
      conversionFactor: count ? 1 : e.factor,
      unitCost: count ? e.cost / e.factor : e.cost,
      movementNumber: 'CAT-${e.token}',
      movementType: count ? 'adjustment' : 'in',
      adjustmentIsIncoming: count ? delta > 0 : null,
      referenceType: e.action == StockAction.opening
          ? 'opening_balance'
          : 'catalog_${e.action.name}',
      referenceId: id,
      createdBy: e.actor,
      movementDate: e.date,
      note: count ? 'جرد ${e.quantity} ${e.unit} • ${e.note}' : e.note,
    );
  }
}
