import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/product/product.dart';
import '../../domain/entities/catalog.dart';
import '../../domain/entities/catalog_filter.dart';

part 'products_state.freezed.dart';

enum ProductsStatus { initial, loading, success, failure }

@freezed
abstract class ProductsState with _$ProductsState {
  const ProductsState._();
  const factory ProductsState({
    @Default(ProductsStatus.initial) ProductsStatus status,
    @Default(<Product>[]) List<Product> products,
    Product? selectedProduct,
    @Default('') String searchQuery,
    int? selectedCategoryId,
    int? selectedBrandId,
    @Default(false) bool isLoading,
    @Default(false) bool isWatching,
    @Default(false) bool isSubmitting,
    int? lastInsertedId,
    String? errorMessage,
    String? successMessage,
    @Default(<String>[]) List<String> draftPhotos,
    @Default(false) bool importing,
    CatalogIndex? index,
    String? indexError,
    ProductOptions? options,
    String? optionsError,
    @Default(0) int optionsRevision,
    @Default(CatalogFilter()) CatalogFilter filter,
  }) = _ProductsState;

  int get productsCount => products.length;
}
