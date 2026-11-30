import 'package:injectable/injectable.dart';

import '../../entities/product/product.dart';
import '../../repositories/product_repository.dart';

@lazySingleton
class GetAllProducts {
  final ProductsRepository repository;
  GetAllProducts(this.repository);

  Future<List<Product>> call() => repository.getAllProducts();
}

@lazySingleton
class WatchAllProducts {
  final ProductsRepository repository;
  WatchAllProducts(this.repository);

  Stream<List<Product>> call() => repository.watchAllProducts();
}

@lazySingleton
class GetProductById {
  final ProductsRepository repository;
  GetProductById(this.repository);

  Future<Product?> call(int id) => repository.getProductById(id);
}

@lazySingleton
class WatchProductById {
  final ProductsRepository repository;
  WatchProductById(this.repository);

  Stream<Product?> call(int id) => repository.watchProductById(id);
}

@lazySingleton
class SearchProducts {
  final ProductsRepository repository;
  SearchProducts(this.repository);

  Future<List<Product>> call(String query) => repository.searchProducts(query);
}

@lazySingleton
class WatchProductsByCategory {
  final ProductsRepository repository;
  WatchProductsByCategory(this.repository);

  Stream<List<Product>> call(int categoryId) =>
      repository.watchProductsByCategory(categoryId);
}

@lazySingleton
class WatchProductsByBrand {
  final ProductsRepository repository;
  WatchProductsByBrand(this.repository);

  Stream<List<Product>> call(int brandId) =>
      repository.watchProductsByBrand(brandId);
}

@lazySingleton
class InsertProduct {
  final ProductsRepository repository;
  InsertProduct(this.repository);

  Future<int> call(Product product) => repository.insertProduct(product);
}

@lazySingleton
class CreateProductWithBaseUnit {
  final ProductsRepository repository;
  CreateProductWithBaseUnit(this.repository);

  Future<int> call({
    required Product product,
    required String unitName,
  }) =>
      repository.createProductWithBaseUnit(
        product: product,
        unitName: unitName,
      );
}

@lazySingleton
class UpdateProduct {
  final ProductsRepository repository;
  UpdateProduct(this.repository);

  Future<Product> call({
    required int id,
    required Product product,
  }) =>
      repository.updateProduct(id, product);
}

@lazySingleton
class DeleteProduct {
  final ProductsRepository repository;
  DeleteProduct(this.repository);

  Future<int> call(int id) => repository.deleteProduct(id);
}
