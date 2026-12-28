import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/catalog.dart';
import '../../domain/entities/product/product.dart';

import '../../domain/entities/catalog_filter.dart';

part 'products_event.freezed.dart';

@freezed
sealed class ProductsEvent with _$ProductsEvent {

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
  const factory ProductsEvent.importPhotos(List<String> paths) = ImportDraftPhotos;
  const factory ProductsEvent.primaryPhoto(String path) = ChooseDraftPhoto;
  const factory ProductsEvent.removePhoto(String path) = RemoveDraftPhoto;
  const factory ProductsEvent.indexChanged(CatalogIndex index) = IndexChanged;
  const factory ProductsEvent.indexFailed(String message) = IndexFailed;
  const factory ProductsEvent.filterChanged(CatalogFilter filter) = CatalogFilterChanged;
  const factory ProductsEvent.loadOptions(int? productId) = LoadCatalogOptions;
}
