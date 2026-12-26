import '../../data/catalog_repository.dart';
import '../../domain/entities/product/product.dart';

sealed class ProductsEvent {
  const ProductsEvent();

  const factory ProductsEvent.load() = LoadProducts;
  const factory ProductsEvent.watch() = WatchProducts;
  const factory ProductsEvent.getById({required int id}) = GetProductByIdEvent;
  const factory ProductsEvent.search(String query) = SearchProductsEvent;
  const factory ProductsEvent.watchByCategory({required int categoryId}) =
      WatchProductsByCategoryEvent;
  const factory ProductsEvent.watchByBrand({required int brandId}) =
      WatchProductsByBrandEvent;
  const factory ProductsEvent.insert(Product product) = InsertProductEvent;
  const factory ProductsEvent.createWithBaseUnit({
    required Product product,
    CatalogChanges? changes,
    required String unitName,
  }) = CreateProductWithBaseUnitEvent;
  const factory ProductsEvent.update({
    required int id,
    required Product product,
    CatalogChanges? changes,
  }) = UpdateProductEvent;
  const factory ProductsEvent.delete(int id) = DeleteProductEvent;
  const factory ProductsEvent.clearFilters() = ClearProductFilters;
  const factory ProductsEvent.clearSelection() = ClearProductSelection;
  const factory ProductsEvent.productsUpdated({
    required List<Product> products,
  }) = ProductsUpdated;
  const factory ProductsEvent.watchFailed({required String message}) =
      ProductWatchFailed;
}

class LoadProducts extends ProductsEvent {
  const LoadProducts();
}

class WatchProducts extends ProductsEvent {
  const WatchProducts();
}

class GetProductByIdEvent extends ProductsEvent {
  final int id;
  const GetProductByIdEvent({required this.id});
}

class SearchProductsEvent extends ProductsEvent {
  final String query;
  const SearchProductsEvent(this.query);
}

class WatchProductsByCategoryEvent extends ProductsEvent {
  final int categoryId;
  const WatchProductsByCategoryEvent({required this.categoryId});
}

class WatchProductsByBrandEvent extends ProductsEvent {
  final int brandId;
  const WatchProductsByBrandEvent({required this.brandId});
}

class InsertProductEvent extends ProductsEvent {
  final Product product;
  const InsertProductEvent(this.product);
}

class CreateProductWithBaseUnitEvent extends ProductsEvent {
  final Product product;
  final String unitName;
  final CatalogChanges? changes;
  const CreateProductWithBaseUnitEvent({
    required this.product,
    required this.unitName,
    this.changes,
  });
}

class UpdateProductEvent extends ProductsEvent {
  final int id;
  final Product product;
  final CatalogChanges? changes;
  const UpdateProductEvent({
    this.changes,
    required this.id,
    required this.product,
  });
}

class DeleteProductEvent extends ProductsEvent {
  final int id;
  const DeleteProductEvent(this.id);
}

class ClearProductFilters extends ProductsEvent {
  const ClearProductFilters();
}

class ClearProductSelection extends ProductsEvent {
  const ClearProductSelection();
}

class ProductsUpdated extends ProductsEvent {
  final List<Product> products;
  const ProductsUpdated({required this.products});
}

class ProductWatchFailed extends ProductsEvent {
  final String message;
  const ProductWatchFailed({required this.message});
}
