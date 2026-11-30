import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_stock.dart';

part 'product_stocks_event.freezed.dart';

enum ProductStocksWatchList {
  stocks,
  lowStocks,
  outOfStock,
}

@freezed
sealed class ProductStocksEvent with _$ProductStocksEvent {
  // =====================================================
  // Queries
  // =====================================================

  const factory ProductStocksEvent.loadAll() = LoadAllStocksEvent;

  const factory ProductStocksEvent.loadActive() = LoadActiveStocksEvent;

  const factory ProductStocksEvent.getById({
    required int id,
  }) = GetStockByIdEvent;

  const factory ProductStocksEvent.getProductStock({
    required int storeId,
    required int productId,
  }) = GetProductStockEvent;

  const factory ProductStocksEvent.loadByStore({
    required int storeId,
    @Default(false) bool activeOnly,
  }) = LoadStocksByStoreEvent;

  const factory ProductStocksEvent.loadByProduct({
    required int productId,
    @Default(false) bool activeOnly,
  }) = LoadStocksByProductEvent;

  const factory ProductStocksEvent.loadLowStocks({
    int? storeId,
  }) = LoadLowStocksEvent;

  const factory ProductStocksEvent.loadOutOfStock({
    int? storeId,
  }) = LoadOutOfStockEvent;

  // =====================================================
  // CRUD
  // =====================================================

  const factory ProductStocksEvent.insert({
    required ProductStock stock,
  }) = InsertStockEvent;

  const factory ProductStocksEvent.update({
    required ProductStock stock,
  }) = UpdateStockEvent;

  const factory ProductStocksEvent.activate({
    required int id,
  }) = ActivateStockEvent;

  const factory ProductStocksEvent.deactivate({
    required int id,
  }) = DeactivateStockEvent;

  // =====================================================
  // Watch Streams
  // =====================================================

  const factory ProductStocksEvent.watchAll() = WatchAllStocksEvent;

  const factory ProductStocksEvent.watchActive() = WatchActiveStocksEvent;

  const factory ProductStocksEvent.watchByStore({
    required int storeId,
  }) = WatchStocksByStoreEvent;

  const factory ProductStocksEvent.watchProductStock({
    required int storeId,
    required int productId,
  }) = WatchProductStockEvent;

  const factory ProductStocksEvent.watchLowStocks({
    int? storeId,
  }) = WatchLowStocksEvent;

  const factory ProductStocksEvent.watchOutOfStock({
    int? storeId,
  }) = WatchOutOfStockEvent;

  const factory ProductStocksEvent.stopWatching() = StopWatchingStocksEvent;

  const factory ProductStocksEvent.watchListUpdated({
    required int subscriptionId,
    required ProductStocksWatchList target,
    required List<ProductStock> stocks,
  }) = WatchListUpdatedEvent;

  const factory ProductStocksEvent.watchProductUpdated({
    required int subscriptionId,
    required ProductStock? stock,
  }) = WatchProductUpdatedEvent;

  const factory ProductStocksEvent.watchFailed({
    required int subscriptionId,
    required String message,
  }) = WatchFailedEvent;

  const factory ProductStocksEvent.watchDone({
    required int subscriptionId,
  }) = WatchDoneEvent;

  // =====================================================
  // Statistics
  // =====================================================

  const factory ProductStocksEvent.loadStatistics({
    required int storeId,
  }) = LoadStockStatisticsEvent;

  const factory ProductStocksEvent.refresh() = RefreshStocksEvent;

  // =====================================================
  // Selection
  // =====================================================

  const factory ProductStocksEvent.selectStock({
    required ProductStock stock,
  }) = SelectStockEvent;

  const factory ProductStocksEvent.clearSelection() = ClearStockSelectionEvent;

  // =====================================================
  // Clear
  // =====================================================

  const factory ProductStocksEvent.clearError() = ClearStockErrorEvent;
}
