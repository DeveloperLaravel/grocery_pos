
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/supplier_product.dart';

part 'supplier_products_state.freezed.dart';

enum SupplierProductsStatus {
  initial,
  loading,
  success,
  failure,
}

@freezed
abstract class SupplierProductsState with _$SupplierProductsState {
  const factory SupplierProductsState({
    @Default(SupplierProductsStatus.initial)
    SupplierProductsStatus status,

    @Default(<SupplierProduct>[])
    List<SupplierProduct> products,

    SupplierProduct? selectedProduct,

    // Loading states
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isDeleting,
    @Default(false) bool isArchiving,
    @Default(false) bool isUpdatingHistory,

    // Stream
    @Default(false) bool isWatching,

    // Messages
    String? errorMessage,
    String? successMessage,

    // Search
    @Default('') String searchQuery,
  }) = _SupplierProductsState;
}
