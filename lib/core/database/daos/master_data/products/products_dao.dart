import 'package:drift/drift.dart';

import '../../../app_database.dart';
import '../../../tables/master_data/products/products_table.dart';
import '../../../tables/master_data/products/product_units_table.dart';

part 'products_dao.g.dart';

@DriftAccessor(tables: [Products, ProductUnits])
class ProductsDao extends DatabaseAccessor<AppDatabase>
    with _$ProductsDaoMixin {
  ProductsDao(super.db);

  Future<List<ProductDb>> getAllProducts() {
    return (select(products)
          ..orderBy([
            (t) => OrderingTerm(expression: t.name),
          ]))
        .get();
  }

  Stream<List<ProductDb>> watchAllProducts() {
    return (select(products)
          ..orderBy([
            (t) => OrderingTerm(expression: t.name),
          ]))
        .watch();
  }

  Future<ProductDb?> getProductById(int id) {
    return (select(products)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Stream<ProductDb?> watchProductById(int id) {
    return (select(products)..where((t) => t.id.equals(id)))
        .watchSingleOrNull();
  }

  Future<List<ProductDb>> searchProducts(String query) {
    return (select(products)
          ..where(
            (t) => t.name.contains(query),
          )
          ..orderBy([
            (t) => OrderingTerm(expression: t.name),
          ]))
        .get();
  }

  Stream<List<ProductDb>> watchProductsByCategory(int categoryId) {
    return (select(products)
          ..where((t) => t.categoryId.equals(categoryId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.name),
          ]))
        .watch();
  }

  Stream<List<ProductDb>> watchProductsByBrand(int brandId) {
    return (select(products)
          ..where((t) => t.brandId.equals(brandId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.name),
          ]))
        .watch();
  }

  Future<int> insertProduct(ProductsCompanion entry) {
    return into(products).insert(entry);
  }

  Future<ProductDb> updateProduct(
    int id,
    ProductsCompanion companion,
  ) async {
    final rows =
        await (update(products)..where((tbl) => tbl.id.equals(id))).write(
      companion.copyWith(
        updatedAt: Value(DateTime.now()),
      ),
    );

    if (rows == 0) {
      throw Exception('Product with id $id not found');
    }

    return (select(products)..where((tbl) => tbl.id.equals(id))).getSingle();
  }

  Future<int> deleteProduct(int id) {
    return (delete(products)..where((t) => t.id.equals(id))).go();
  }

  // Create product + its base unit atomically.
  Future<int> createProductWithBaseUnit({
    required ProductsCompanion product,
    required String unitName,
  }) {
    final normalizedUnitName = unitName.trim();

    if (normalizedUnitName.isEmpty) {
      throw ArgumentError('Unit name cannot be empty.');
    }

    return transaction(() async {
      final productId = await into(products).insert(
        product.copyWith(
          baseUnit: Value(normalizedUnitName),
        ),
      );

      final cost = product.costPrice.present ? product.costPrice.value : 0.0;

      final sale = product.salePrice.present ? product.salePrice.value : 0.0;

      await into(productUnits).insert(
        ProductUnitsCompanion.insert(
          productId: productId,
          unitName: normalizedUnitName,
          conversionFactor: const Value(1.0),
          costPrice: Value(cost),
          salePrice: Value(sale),
          isBaseUnit: const Value(true),
          isDefault: const Value(true),
        ),
      );

      return productId;
    });
  }
}
