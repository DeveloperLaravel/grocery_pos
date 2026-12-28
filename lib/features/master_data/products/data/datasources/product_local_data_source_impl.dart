import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../mappers/product_mapper.dart';
import '../models/product/product_model.dart';
import 'product_local_data_source.dart';

@LazySingleton(as: ProductsLocalDataSource)
class ProductsLocalDataSourceImpl implements ProductsLocalDataSource {
  final AppDatabase _database;

  const ProductsLocalDataSourceImpl(this._database);

  // =========================================================
  // PRODUCTS
  // =========================================================

  Stream<List<ProductModel>> _products([int? id]) => _database
      .customSelect(
        '''
 SELECT p.*, COALESCE(SUM(s.available_quantity),0.0) AS available,
 COALESCE(SUM(s.min_stock),0.0) AS minimum FROM products p
 LEFT JOIN product_stocks s ON s.product_id=p.id AND s.is_active=1
 ${id == null ? '' : 'WHERE p.id = $id'} GROUP BY p.id ORDER BY p.name
 ''',
        readsFrom: {_database.products, _database.productStocks},
      )
      .watch()
      .map(
        (rows) => rows
            .map(
              (row) => ProductMapper.fromDb(_database.products.map(row.data))
                  .copyWith(
                    quantity: row.read<double>('available'),
                    minStock: row.read<double>('minimum'),
                  ),
            )
            .toList(),
      );
  @override
  Future<List<ProductModel>> getAllProducts() => _products().first;
  @override
  Stream<List<ProductModel>> watchAllProducts() => _products();
  @override
  Future<ProductModel?> getProductById(int id) => watchProductById(id).first;
  @override
  Stream<ProductModel?> watchProductById(int id) =>
      _products(id).map((rows) => rows.firstOrNull);

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty) {
      return getAllProducts();
    }

    final ids = await _database.productsDao.searchProducts(normalizedQuery);
    final matches = ids.map((e) => e.id).toSet();
    return (await getAllProducts())
        .where((p) => matches.contains(p.id))
        .toList();
  }

  @override
  Stream<List<ProductModel>> watchProductsByCategory(int categoryId) =>
      _products().map(
        (list) => list.where((p) => p.categoryId == categoryId).toList(),
      );
  @override
  Stream<List<ProductModel>> watchProductsByBrand(int brandId) => _products()
      .map((list) => list.where((p) => p.brandId == brandId).toList());

  @override
  Future<int> insertProduct(ProductModel model) {
    final companion = ProductMapper.toCompanion(ProductMapper.toEntity(model));

    return _database.productsDao.insertProduct(companion);
  }

  @override
  Future<int> createProductWithBaseUnit({
    required ProductModel product,
    required String unitName,
  }) {
    final companion = ProductMapper.toCompanion(
      ProductMapper.toEntity(product),
    );

    return _database.productsDao.createProductWithBaseUnit(
      product: companion,
      unitName: unitName,
    );
  }

  @override
  Future<ProductModel> updateProduct(int id, ProductModel model) async {
    final entity = ProductMapper.toEntity(model);

    final companion = ProductMapper.toCompanion(entity);

    await _database.transaction(() async {
      await _database.productsDao.updateProduct(id, companion);
      final units = _database.productUnits;
      await (_database.update(units)
            ..where((u) => u.productId.equals(id) & u.isBaseUnit.equals(true)))
          .write(
            ProductUnitsCompanion(
              costPrice: companion.costPrice,
              salePrice: companion.salePrice,
              updatedAt: Value(DateTime.now()),
            ),
          );
    });
    return (await getProductById(id))!;
  }

  @override
  Future<int> deleteProduct(int id) {
    return _database.productsDao.deleteProduct(id);
  }

  // =========================================================
  // PRODUCT UNITS
  // =========================================================
}
