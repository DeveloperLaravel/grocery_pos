import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../app_database.dart';
import '../../../tables/master_data/products/products_table.dart';
import '../../../tables/master_data/products/product_units_table.dart';

part 'product_units_dao.g.dart';

@DriftAccessor(tables: [Products, ProductUnits])
@lazySingleton
class ProductUnitsDao extends DatabaseAccessor<AppDatabase>
    with _$ProductUnitsDaoMixin {
  ProductUnitsDao(super.db);

  Future<List<ProductUnitDb>> getProductUnits(int productId) {
    return (select(productUnits)
          ..where((t) => t.productId.equals(productId))
          ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
        .get();
  }

  Stream<List<ProductUnitDb>> watchProductUnits(int productId) {
    return (select(productUnits)
          ..where((t) => t.productId.equals(productId))
          ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
        .watch();
  }

  Future<ProductUnitDb?> getUnitById(int id) {
    return (select(
      productUnits,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<bool> hasActivity(int id) async {
    final row = await db
        .customSelect(
          'SELECT EXISTS(SELECT 1 FROM stock_movements WHERE product_id=?1 UNION ALL SELECT 1 FROM product_stocks WHERE product_id=?1 AND (quantity<>0 OR reserved_quantity<>0) UNION ALL SELECT 1 FROM sale_items WHERE product_id=?1 UNION ALL SELECT 1 FROM purchase_items WHERE product_id=?1) AS used',
          variables: [Variable.withInt(id)],
        )
        .getSingle();
    return row.read<int>('used') != 0;
  }

  Future<int> insertProductUnit(ProductUnitsCompanion entry) async {
    // The product must exist.
    final product = await (select(
      products,
    )..where((t) => t.id.equals(entry.productId.value))).getSingleOrNull();

    if (product == null) {
      throw StateError('Product does not exist.');
    }

    return transaction(() async {
      final units = await getProductUnits(product.id);
      final base = entry.isBaseUnit.present && entry.isBaseUnit.value;
      final preferred = entry.isDefault.present && entry.isDefault.value;
      final factor = entry.conversionFactor.present
          ? entry.conversionFactor.value
          : 1.0;
      if (!factor.isFinite ||
          factor <= 0 ||
          !product.allowDecimalQuantity && factor != factor.truncate() ||
          base && factor != 1) {
        throw StateError('راجع معامل التحويل');
      }
      if (units.any(
        (u) =>
            u.unitName.trim().toLowerCase() ==
                entry.unitName.value.trim().toLowerCase() ||
            base && u.isBaseUnit ||
            preferred && u.isDefault,
      )) {
        throw StateError('اسم أو دور الوحدة مكرر');
      }
      if ((base || preferred) &&
          entry.isActive.present &&
          !entry.isActive.value) {
        throw StateError('يجب تفعيل الوحدة');
      }
      if (units.isEmpty &&
          (!base || !preferred || entry.unitName.value != product.baseUnit)) {
        throw StateError('أضف الوحدة الأساسية والافتراضية أولاً');
      }
      return into(
        productUnits,
      ).insert(entry.copyWith(unitName: Value(entry.unitName.value.trim())));
    });
  }

  Future<bool> updateProductUnit(int id, ProductUnitsCompanion entry) async {
    final current = await getUnitById(id);

    if (current == null) return false;

    if (entry.productId.present && entry.productId.value != current.productId) {
      throw StateError('Moving a unit to another product is not allowed.');
    }

    return transaction(() async {
      final willBeBase = entry.isBaseUnit.present
          ? entry.isBaseUnit.value
          : current.isBaseUnit;

      final willBeDefault = entry.isDefault.present
          ? entry.isDefault.value
          : current.isDefault;

      if (current.isBaseUnit && !willBeBase) {
        throw StateError('Use setBaseUnit() to change the base unit.');
      }

      final newUnitName = entry.unitName.present
          ? entry.unitName.value.trim()
          : current.unitName;

      final factor = entry.conversionFactor.present
          ? entry.conversionFactor.value
          : current.conversionFactor;
      final active = entry.isActive.present
          ? entry.isActive.value
          : current.isActive;
      final p = await db.productsDao.getProductById(current.productId);
      if (!factor.isFinite ||
          factor <= 0 ||
          willBeBase && factor != 1 ||
          p?.allowDecimalQuantity != true && factor != factor.truncate()) {
        throw StateError('راجع معامل التحويل');
      }
      if ((willBeBase || willBeDefault) && !active ||
          current.isDefault && !willBeDefault) {
        throw StateError('اختر وحدة افتراضية نشطة أولاً');
      }
      if ((current.isBaseUnit != willBeBase ||
              willBeBase && newUnitName != current.unitName ||
              current.conversionFactor != factor) &&
          await hasActivity(current.productId)) {
        throw StateError('لا يمكن تغيير أساس الحركات السابقة');
      }
      if ((await getProductUnits(current.productId)).any(
        (u) =>
            u.id != id && u.unitName.toLowerCase() == newUnitName.toLowerCase(),
      )) {
        throw StateError('اسم الوحدة مكرر');
      }
      if (newUnitName.isEmpty) {
        throw ArgumentError('Unit name cannot be empty.');
      }

      if (willBeBase) {
        await (update(productUnits)..where(
              (t) =>
                  t.productId.equals(current.productId) & t.id.isNotValue(id),
            ))
            .write(
              ProductUnitsCompanion(
                isBaseUnit: const Value(false),
                updatedAt: Value(DateTime.now()),
              ),
            );
      }

      if (willBeDefault) {
        await (update(productUnits)..where(
              (t) =>
                  t.productId.equals(current.productId) & t.id.isNotValue(id),
            ))
            .write(
              ProductUnitsCompanion(
                isDefault: const Value(false),
                updatedAt: Value(DateTime.now()),
              ),
            );
      }

      final normalizedEntry = willBeBase
          ? entry.copyWith(
              unitName: Value(newUnitName),
              conversionFactor: const Value(1.0),
            )
          : entry.copyWith(unitName: Value(newUnitName));

      final rows = await (update(productUnits)..where((t) => t.id.equals(id)))
          .write(normalizedEntry.copyWith(updatedAt: Value(DateTime.now())));

      if (rows > 0 && willBeBase) {
        await _syncProductBaseUnit(current.productId, newUnitName);
      }

      return rows > 0;
    });
  }

  // Set the base unit and reset its conversion factor to 1.
  Future<void> setBaseUnit({required int productId, required int unitId}) {
    return transaction(() async {
      if (await hasActivity(productId)) {
        throw StateError('لا يمكن تغيير الأساس بعد بدء النشاط');
      }
      final unit = await (select(
        productUnits,
      )..where((t) => t.id.equals(unitId))).getSingleOrNull();

      if (unit == null || !unit.isActive || unit.productId != productId) {
        throw StateError('Unit does not belong to this product.');
      }

      if (unit.conversionFactor != 1) {
        throw StateError('راجع معامل التحويل قبل تغيير الوحدة الأساسية');
      }
      await (update(
        productUnits,
      )..where((t) => t.productId.equals(productId))).write(
        ProductUnitsCompanion(
          isBaseUnit: const Value(false),
          updatedAt: Value(DateTime.now()),
        ),
      );

      await (update(productUnits)..where((t) => t.id.equals(unitId))).write(
        ProductUnitsCompanion(
          isBaseUnit: const Value(true),
          conversionFactor: const Value(1.0),
          updatedAt: Value(DateTime.now()),
        ),
      );

      await _syncProductBaseUnit(productId, unit.unitName);
    });
  }

  Future<void> _syncProductBaseUnit(int productId, String unitName) async {
    final base =
        await (select(productUnits)..where(
              (t) => t.productId.equals(productId) & t.isBaseUnit.equals(true),
            ))
            .getSingle();
    await (update(products)..where((t) => t.id.equals(productId))).write(
      ProductsCompanion(
        baseUnit: Value(unitName),
        costPrice: Value(base.costPrice),
        salePrice: Value(base.salePrice),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<bool> toggleProductUnit({
    required int id,
    required bool isActive,
  }) async {
    return updateProductUnit(
      id,
      ProductUnitsCompanion(isActive: Value(isActive)),
    );
  }

  // Set default unit.
  Future<void> setDefaultUnit({required int productId, required int unitId}) {
    return transaction(() async {
      final unit = await (select(
        productUnits,
      )..where((t) => t.id.equals(unitId))).getSingleOrNull();

      if (unit == null || !unit.isActive || unit.productId != productId) {
        throw StateError('Unit does not belong to this product.');
      }

      await (update(
        productUnits,
      )..where((t) => t.productId.equals(productId))).write(
        ProductUnitsCompanion(
          isDefault: const Value(false),
          updatedAt: Value(DateTime.now()),
        ),
      );

      await (update(productUnits)..where((t) => t.id.equals(unitId))).write(
        ProductUnitsCompanion(
          isDefault: const Value(true),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  Future<int> deleteProductUnit(int id) async {
    final unit = await getUnitById(id);
    if (unit != null &&
        (unit.isBaseUnit ||
            unit.isDefault ||
            await hasActivity(unit.productId))) {
      throw StateError('لا يمكن حذف هذه الوحدة، استخدم التعطيل');
    }
    return (delete(productUnits)..where((t) => t.id.equals(id))).go();
  }
}
