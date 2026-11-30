
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_stock.dart';

part 'product_stocks_state.freezed.dart';

@freezed
abstract class ProductStocksState with _$ProductStocksState {
  const factory ProductStocksState({
    // Data
    @Default([]) List<ProductStock> stocks,

    ProductStock? selectedStock,

    ProductStock? productStock,

    @Default([]) List<ProductStock> lowStocks,

    @Default([]) List<ProductStock> outOfStock,

    // Statistics
    @Default(0) int totalProducts,

    @Default(0) int lowStockCount,

    @Default(0) int outOfStockCount,

    // Loading
    @Default(false) bool isLoading,

    @Default(false) bool isSaving,

    @Default(false) bool isLoadingStatistics,

    // Streams
    @Default(false) bool isWatching,

    // Operation Status
    @Default(false) bool isSuccess,

    // Errors
    String? errorMessage,

    String? successMessage,

    // Filter
    int? currentStoreId,

    int? currentProductId,

    @Default(false) bool activeOnly,
  }) = _ProductStocksState;

  factory ProductStocksState.initial() =>
      const ProductStocksState();
}