import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/database/app_database.dart';

class CatalogIndex {
  final codes = <int, List<String>>{};
  final photos = <int, String>{};
  final categories = <int, String>{};
  final brands = <int, String>{};
}

typedef CatalogChanges = ({
  String barcode,
  int? store,
  double? minimum,
  List<String> photos,
});
typedef ProductOptions = ({
  String barcode,
  Map<int, String> stores,
  Map<int, double> limits,
  int? mainStore,
});

@lazySingleton
class CatalogRepository {
  final AppDatabase db;
  CatalogRepository(this.db);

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
          db.productBarcodes,
          db.productImages,
          db.categories,
          db.brands,
        },
      )
      .watch()
      .map((rows) {
        final index = CatalogIndex();
        for (final row in rows) {
          final id = row.read<int>('ref'), label = row.read<String>('label');
          switch (row.read<String>('kind')) {
            case 'code':
              (index.codes[id] ??= []).add(label);
            case 'photo':
              index.photos[id] ??= label;
            case 'category':
              index.categories[id] = label;
            case 'brand':
              index.brands[id] = label;
          }
        }
        return index;
      });

  Future<ProductOptions> options(int? id) async {
    final stores = await (db.select(
      db.stores,
    )..where((s) => s.isActive.equals(true))).get();
    final limits = <int, double>{};
    if (id != null) {
      for (final row in await (db.select(
        db.productStocks,
      )..where((s) => s.productId.equals(id))).get()) {
        limits[row.storeId] = row.minStock;
      }
    }
    final codes = id == null
        ? <ProductBarcodeDb>[]
        : await db.productsDao.getProductBarcodes(id);
    return (
      barcode:
          codes.where((c) => c.isActive && c.isDefault).firstOrNull?.barcode ??
          '',
      stores: {for (final s in stores) s.id: s.name},
      limits: limits,
      mainStore:
          stores.where((s) => s.isMain).firstOrNull?.id ??
          stores.firstOrNull?.id,
    );
  }

  Future<int> save(Future<int> Function() persist, CatalogChanges changes) =>
      db.transaction(() async {
        final id = await persist();
        final dao = db.productsDao;
        if (changes.barcode.isNotEmpty) {
          final existing = await dao.getBarcode(changes.barcode);
          if (existing != null &&
              (existing.productId != id || !existing.isActive)) {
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
                  target: [
                    db.productStocks.storeId,
                    db.productStocks.productId,
                  ],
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
        return id;
      });
}
