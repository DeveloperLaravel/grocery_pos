
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_movements_event.freezed.dart';

enum StockMovementsWatchList {
  all,
  byProduct,
  byStore,
}

@freezed
sealed class StockMovementsEvent with _$StockMovementsEvent {
  // =====================================================
  // Queries
  // =====================================================

  const factory StockMovementsEvent.loadAll({
    int? limit,
    int? offset,
  }) = LoadAllMovementsEvent;

  const factory StockMovementsEvent.loadById(
    int id,
  ) = LoadMovementByIdEvent;

  const factory StockMovementsEvent.loadByNumber(
    String number,
  ) = LoadMovementByNumberEvent;

  const factory StockMovementsEvent.loadByProduct({
    required int productId,
    int? limit,
    int? offset,
  }) = LoadMovementsByProductEvent;

  const factory StockMovementsEvent.loadByStore({
    required int storeId,
    int? limit,
    int? offset,
  }) = LoadMovementsByStoreEvent;

  const factory StockMovementsEvent.loadByType(
    String type,
  ) = LoadMovementsByTypeEvent;

  const factory StockMovementsEvent.loadByReference({
    required String referenceType,
    required int referenceId,
  }) = LoadMovementsByReferenceEvent;

  const factory StockMovementsEvent.loadByDateRange({
    required DateTime startDate,
    required DateTime endDate,
    int? storeId,
    int? productId,
  }) = LoadMovementsByDateRangeEvent;

  // =====================================================
  // Watch
  // =====================================================

  const factory StockMovementsEvent.watchAll() =
      WatchAllMovementsEvent;

  const factory StockMovementsEvent.watchByProduct(
    int productId,
  ) = WatchMovementsByProductEvent;

  const factory StockMovementsEvent.watchByStore(
    int storeId,
  ) = WatchMovementsByStoreEvent;

  const factory StockMovementsEvent.stopWatching() =
      StopWatchingMovementsEvent;

  // =====================================================
  // Record Movement
  // =====================================================

  const factory StockMovementsEvent.recordMovement({
    required int storeId,
    required int productId,
    int? productUnitId,
    required String movementNumber,
    required String movementType,
    String? referenceType,
    int? referenceId,
    required double enteredQuantity,
    double? conversionFactor,
    String? unitName,
    double? unitCost,
    String? note,
    int? createdBy,
    DateTime? movementDate,
    bool? adjustmentIsIncoming,
  }) = RecordStockMovementEvent;

  // =====================================================
  // Transfer Stock
  // =====================================================

  const factory StockMovementsEvent.transferStock({
    required int fromStoreId,
    required int toStoreId,
    required int productId,
    int? productUnitId,
    required double enteredQuantity,
    double? conversionFactor,
    String? unitName,
    required String movementNumber,
    double? unitCost,
    int? createdBy,
    String? note,
    DateTime? movementDate,
  }) = TransferStockEvent;

  // =====================================================
  // Statistics
  // =====================================================

  const factory StockMovementsEvent.loadStatistics() =
      LoadMovementStatisticsEvent;

  const factory StockMovementsEvent.loadCountByStore(
    int storeId,
  ) = LoadMovementCountByStoreEvent;

  const factory StockMovementsEvent.loadCountByProduct(
    int productId,
  ) = LoadMovementCountByProductEvent;

  const factory StockMovementsEvent.loadCountByType(
    String type,
  ) = LoadMovementCountByTypeEvent;

  // =====================================================
  // Stock Balance
  // =====================================================

  const factory StockMovementsEvent.loadCurrentStock({
    required int storeId,
    required int productId,
  }) = LoadCurrentStockEvent;

  const factory StockMovementsEvent.loadAvailableStock({
    required int storeId,
    required int productId,
  }) = LoadAvailableStockEvent;

  const factory StockMovementsEvent.loadAverageCost({
    required int storeId,
    required int productId,
  }) = LoadAverageCostEvent;

  // =====================================================
  // UI
  // =====================================================

  const factory StockMovementsEvent.clearSelection() =
      ClearMovementSelectionEvent;

  const factory StockMovementsEvent.clearError() =
      ClearMovementErrorEvent;

  const factory StockMovementsEvent.reset() =
      ResetStockMovementsEvent;
}
