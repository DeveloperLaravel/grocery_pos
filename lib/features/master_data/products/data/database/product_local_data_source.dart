

import '../models/product/product_model.dart';

abstract class ProductsLocalDataSource {
  // =========================================================
  // PRODUCTS
  // =========================================================

  Future<List<ProductModel>> getAllProducts();

  Stream<List<ProductModel>> watchAllProducts();

  Future<ProductModel?> getProductById(int id);

  Stream<ProductModel?> watchProductById(int id);

  Future<List<ProductModel>> searchProducts(String query);

  Stream<List<ProductModel>> watchProductsByCategory(int categoryId);

  Stream<List<ProductModel>> watchProductsByBrand(int brandId);

  Future<int> insertProduct(ProductModel model);

  Future<int> createProductWithBaseUnit({
    required ProductModel product,
    required String unitName,
  });

  Future<ProductModel> updateProduct(
    int id,
    ProductModel model,
  );

  Future<int> deleteProduct(int id);

 
  
}
