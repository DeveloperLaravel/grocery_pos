
import 'package:grocery_pos/features/master_data/products/domain/entities/product/product.dart';

enum ProductsStatus { initial, loading, success, failure }

class ProductsState {
  final ProductsStatus status;
  final List<Product> products;
  final Product? selectedProduct;
  final String searchQuery;
  final int? selectedCategoryId;
  final int? selectedBrandId;
  final bool isLoading;
  final bool isWatching;
  final bool isSubmitting;
  final int? lastInsertedId;
  final String? errorMessage;
  final String? successMessage;

  const ProductsState({
    this.status = ProductsStatus.initial,
    this.products = const [],
    this.selectedProduct,
    this.searchQuery = '',
    this.selectedCategoryId,
    this.selectedBrandId,
    this.isLoading = false,
    this.isWatching = false,
    this.isSubmitting = false,
    this.lastInsertedId,
    this.errorMessage,
    this.successMessage,
  });

  int get productsCount => products.length;

  ProductsState copyWith({
    ProductsStatus? status,
    List<Product>? products,
    Object? selectedProduct = _unset,
    String? searchQuery,
    Object? selectedCategoryId = _unset,
    Object? selectedBrandId = _unset,
    bool? isLoading,
    bool? isWatching,
    bool? isSubmitting,
    Object? lastInsertedId = _unset,
    Object? errorMessage = _unset,
    Object? successMessage = _unset,
  }) {
    return ProductsState(
      status: status ?? this.status,
      products: products ?? this.products,
      selectedProduct: identical(selectedProduct, _unset)
          ? this.selectedProduct
          : selectedProduct as Product?,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategoryId: identical(selectedCategoryId, _unset)
          ? this.selectedCategoryId
          : selectedCategoryId as int?,
      selectedBrandId: identical(selectedBrandId, _unset)
          ? this.selectedBrandId
          : selectedBrandId as int?,
      isLoading: isLoading ?? this.isLoading,
      isWatching: isWatching ?? this.isWatching,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      lastInsertedId: identical(lastInsertedId, _unset)
          ? this.lastInsertedId
          : lastInsertedId as int?,
      errorMessage: identical(errorMessage, _unset)
          ? this.errorMessage
          : errorMessage as String?,
      successMessage: identical(successMessage, _unset)
          ? this.successMessage
          : successMessage as String?,
    );
  }
}

const Object _unset = Object();
