import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../mapper/product_mapper.dart';
import '../models/product/product_model.dart';
import 'product_local_data_source.dart';

@LazySingleton(as: ProductsLocalDataSource)
class ProductsLocalDataSourceImpl implements ProductsLocalDataSource {
  final AppDatabase _database;

  const ProductsLocalDataSourceImpl(this._database);

  // =========================================================
  // PRODUCTS
  // =========================================================

  @override
  Future<List<ProductModel>> getAllProducts() async {
    final result = await _database.productsDao.getAllProducts();

    return result
        .map<ProductModel>((product) => ProductMapper.fromDb(product))
        .toList();
  }

  @override
  Stream<List<ProductModel>> watchAllProducts() {
    return _database.productsDao.watchAllProducts().map(
          (products) => products
              .map<ProductModel>((product) => ProductMapper.fromDb(product))
              .toList(),
        );
  }

  @override
  Future<ProductModel?> getProductById(int id) async {
    final result = await _database.productsDao.getProductById(id);

    if (result == null) return null;

    return ProductMapper.fromDb(result);
  }

  @override
  Stream<ProductModel?> watchProductById(int id) {
    return _database.productsDao.watchProductById(id).map(
          (product) => product == null ? null : ProductMapper.fromDb(product),
        );
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty) {
      return getAllProducts();
    }

    final result = await _database.productsDao.searchProducts(normalizedQuery);

    return result
        .map<ProductModel>((product) => ProductMapper.fromDb(product))
        .toList();
  }

  @override
  Stream<List<ProductModel>> watchProductsByCategory(
    int categoryId,
  ) {
    return _database.productsDao.watchProductsByCategory(categoryId).map(
          (products) => products
              .map<ProductModel>((product) => ProductMapper.fromDb(product))
              .toList(),
        );
  }

  @override
  Stream<List<ProductModel>> watchProductsByBrand(
    int brandId,
  ) {
    return _database.productsDao.watchProductsByBrand(brandId).map(
          (products) => products
              .map<ProductModel>((product) => ProductMapper.fromDb(product))
              .toList(),
        );
  }

  @override
  Future<int> insertProduct(ProductModel model) {
    final companion = ProductMapper.toCompanion(
      ProductMapper.toEntity(model),
    );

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
  @override
  Future<ProductModel> updateProduct(
    int id,
    ProductModel model,
  ) async {
    final entity = ProductMapper.toEntity(model);

    final companion = ProductMapper.toCompanion(entity);

    final updatedProduct = await _database.productsDao.updateProduct(
      id,
      companion,
    );

    return ProductMapper.fromDb(updatedProduct);
  }

  @override
  Future<int> deleteProduct(int id) {
    return _database.productsDao.deleteProduct(id);
  }

  // =========================================================
  // PRODUCT UNITS
  // =========================================================

}
