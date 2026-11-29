import 'package:drift/drift.dart';

import '../../../app_database.dart';
import '../../../tables/master_data/products/products_table.dart';
import '../../../tables/master_data/products/product_units_table.dart';

part 'product_units_dao.g.dart';

@DriftAccessor(tables: [Products, ProductUnits])
class ProductUnitsDao extends DatabaseAccessor<AppDatabase>
    with _$ProductUnitsDaoMixin {
  ProductUnitsDao(super.db);

  Future<List<ProductUnitDb>> getProductUnits(int productId) {
    return (select(productUnits)
          ..where((t) => t.productId.equals(productId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.sortOrder),
          ]))
        .get();
  }

  Stream<List<ProductUnitDb>> watchProductUnits(int productId) {
    return (select(productUnits)
          ..where((t) => t.productId.equals(productId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.sortOrder),
          ]))
        .watch();
  }

  Future<ProductUnitDb?> getUnitById(int id) {
    return (select(productUnits)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<int> insertProductUnit(
    ProductUnitsCompanion entry,
  ) async {
    // The product must exist.
    final product = await (select(products)
          ..where((t) => t.id.equals(entry.productId.value)))
        .getSingleOrNull();

    if (product == null) {
      throw StateError('Product does not exist.');
    }

    return into(productUnits).insert(entry);
  }

  Future<bool> updateProductUnit(
    int id,
    ProductUnitsCompanion entry,
  ) async {
    final current = await getUnitById(id);

    if (current == null) return false;

    if (entry.productId.present && entry.productId.value != current.productId) {
      throw StateError(
        'Moving a unit to another product is not allowed.',
      );
    }

    return transaction(() async {
      final willBeBase = entry.isBaseUnit.present
          ? entry.isBaseUnit.value
          : current.isBaseUnit;

      final willBeDefault =
          entry.isDefault.present ? entry.isDefault.value : current.isDefault;

      if (current.isBaseUnit && !willBeBase) {
        throw StateError(
          'Use setBaseUnit() to change the base unit.',
        );
      }

      final newUnitName = entry.unitName.present
          ? entry.unitName.value.trim()
          : current.unitName;

      if (newUnitName.isEmpty) {
        throw ArgumentError('Unit name cannot be empty.');
      }

      if (willBeBase) {
        await (update(productUnits)
              ..where((t) =>
                  t.productId.equals(current.productId) & t.id.isNotValue(id)))
            .write(
          ProductUnitsCompanion(
            isBaseUnit: const Value(false),
            updatedAt: Value(DateTime.now()),
          ),
        );
      }

      if (willBeDefault) {
        await (update(productUnits)
              ..where((t) =>
                  t.productId.equals(current.productId) & t.id.isNotValue(id)))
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
          : entry.copyWith(
              unitName: Value(newUnitName),
            );

      final rows =
          await (update(productUnits)..where((t) => t.id.equals(id))).write(
        normalizedEntry.copyWith(
          updatedAt: Value(DateTime.now()),
        ),
      );

      if (rows > 0 && willBeBase) {
        await (update(products)..where((t) => t.id.equals(current.productId)))
            .write(
          ProductsCompanion(
            baseUnit: Value(newUnitName),
            updatedAt: Value(DateTime.now()),
          ),
        );
      }

      return rows > 0;
    });
  }

  // Set the base unit and reset its conversion factor to 1.
  Future<void> setBaseUnit({
    required int productId,
    required int unitId,
  }) {
    return transaction(() async {
      final unit = await (select(productUnits)
            ..where((t) => t.id.equals(unitId)))
          .getSingleOrNull();

      if (unit == null || unit.productId != productId) {
        throw StateError('Unit does not belong to this product.');
      }

      await (update(productUnits)..where((t) => t.productId.equals(productId)))
          .write(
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

      await (update(products)..where((t) => t.id.equals(productId))).write(
        ProductsCompanion(
          baseUnit: Value(unit.unitName),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  Future<void> _syncProductBaseUnit(
    int productId,
    String unitName,
  ) async {
    await (update(products)..where((t) => t.id.equals(productId))).write(
      ProductsCompanion(
        baseUnit: Value(unitName),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
Future<bool> toggleProductUnit({
  required int id,
  required bool isActive,
}) async {
  final rows = await (update(productUnits)
        ..where((t) => t.id.equals(id)))
      .write(
    ProductUnitsCompanion(
      isActive: Value(isActive),
      updatedAt: Value(DateTime.now()),
    ),
  );

  return rows > 0;
}
  // Set default unit.
  Future<void> setDefaultUnit({
    required int productId,
    required int unitId,
  }) {
    return transaction(() async {
      final unit = await (select(productUnits)
            ..where((t) => t.id.equals(unitId)))
          .getSingleOrNull();

      if (unit == null || unit.productId != productId) {
        throw StateError('Unit does not belong to this product.');
      }

      await (update(productUnits)..where((t) => t.productId.equals(productId)))
          .write(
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

  Future<int> deleteProductUnit(int id) {
    return (delete(productUnits)..where((t) => t.id.equals(id))).go();
  }
}
