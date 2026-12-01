import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_count.dart';
import '../../domain/entities/stock_count_item.dart';

part 'stock_counts_event.freezed.dart';

@freezed
sealed class StockCountsEvent with _$StockCountsEvent {
  // =====================================================
  // Counts CRUD
  // =====================================================

  const factory StockCountsEvent.loadAll() = LoadAllCounts;

  const factory StockCountsEvent.loadById(int id) = LoadCountById;

  const factory StockCountsEvent.loadByNumber(
    String countNumber,
  ) = LoadCountByNumber;

  const factory StockCountsEvent.loadDetails(int id) = LoadCountDetails;

  const factory StockCountsEvent.loadByStore(int storeId) = LoadCountsByStore;

  const factory StockCountsEvent.loadByStatus(
    StockCountStatus status,
  ) = LoadCountsByStatus;

  const factory StockCountsEvent.loadByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) = LoadCountsByDateRange;

  const factory StockCountsEvent.create({
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
    String? createdBy,
  }) = CreateCount;

  const factory StockCountsEvent.update({
    required int id,
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
  }) = UpdateCount;

  const factory StockCountsEvent.delete(int id) = DeleteCount;

  // =====================================================
  // Watch
  // =====================================================

  const factory StockCountsEvent.watchAll() = WatchAllCounts;

  const factory StockCountsEvent.watchById(int id) = WatchCountById;

  const factory StockCountsEvent.watchByStore(int storeId) = WatchCountsByStore;

  const factory StockCountsEvent.stopWatching() = StopWatchingCounts;

  // =====================================================
  // Count Items
  // =====================================================

  const factory StockCountsEvent.loadItems(int countId) = LoadCountItems;

  const factory StockCountsEvent.watchItems(int countId) = WatchCountItems;

  const factory StockCountsEvent.addItem({
    required int countId,
    required int productId,
    int? productUnitId,
    required String unitName,
    required double conversionFactor,
    required double systemQuantity,
    double? countedEnteredQuantity,
    double? countedQuantity,
    double? difference,
    @Default(0.0) double unitCost,
    String? note,
  }) = AddCountItem;

  const factory StockCountsEvent.updateItem({
    required int id,
    int? productUnitId,
    required String unitName,
    required double conversionFactor,
    required double systemQuantity,
    double? countedEnteredQuantity,
    double? countedQuantity,
    double? difference,
    required double unitCost,
    String? note,
    DateTime? countedAt,
    String? countedBy,
  }) = UpdateCountItem;

  const factory StockCountsEvent.deleteItem(int id) = DeleteCountItem;

  const factory StockCountsEvent.deleteAllItems(int countId) =
      DeleteAllCountItems;

  const factory StockCountsEvent.loadItemById(int id) = LoadCountItemById;

  // =====================================================
  // Workflow
  // =====================================================

  const factory StockCountsEvent.start({
    required int countId,
    required String countedBy,
  }) = StartCount;

  const factory StockCountsEvent.complete(int countId) = CompleteCount;

  const factory StockCountsEvent.approve({
    required int countId,
    required String approvedBy,
  }) = ApproveCount;

  const factory StockCountsEvent.cancel(int countId) = CancelCount;

  const factory StockCountsEvent.apply({
    required int countId,
    required String appliedBy,
  }) = ApplyCount;

  // =====================================================
  // Statistics
  // =====================================================

  const factory StockCountsEvent.loadStatistics(int countId) =
      LoadCountStatistics;

  // =====================================================
  // Internal Stream Events
  // =====================================================

  const factory StockCountsEvent.countsUpdated(
    List<StockCount> counts,
  ) = CountsUpdated;

  const factory StockCountsEvent.countUpdated(
    StockCount? count,
  ) = CountUpdated;

  const factory StockCountsEvent.itemsUpdated(
    List<StockCountItem> items,
  ) = CountItemsUpdated;

  const factory StockCountsEvent.streamError(String message) = CountStreamError;
}
