import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_adjustment.dart';
import '../../domain/entities/stock_adjustment_item.dart';

part 'stock_adjustments_event.freezed.dart';

@freezed
sealed class StockAdjustmentsEvent with _$StockAdjustmentsEvent {
  // =====================================================
  // Adjustment CRUD
  // =====================================================

  const factory StockAdjustmentsEvent.loadAll() = LoadAll;

  const factory StockAdjustmentsEvent.loadById(
    int id,
  ) = LoadById;

  const factory StockAdjustmentsEvent.loadByNumber(
    String number,
  ) = LoadByNumber;

  const factory StockAdjustmentsEvent.loadByStore(
    int storeId,
  ) = LoadByStore;

  const factory StockAdjustmentsEvent.loadByStatus(
    String status,
  ) = LoadByStatus;

  const factory StockAdjustmentsEvent.create(
    StockAdjustment adjustment,
  ) = CreateAdjustment;

  const factory StockAdjustmentsEvent.update(
    StockAdjustment adjustment,
  ) = UpdateAdjustment;

  const factory StockAdjustmentsEvent.delete(
    int id,
  ) = DeleteAdjustment;

  // =====================================================
  // Watch Adjustments
  // =====================================================

  const factory StockAdjustmentsEvent.watchAll() = WatchAll;

  const factory StockAdjustmentsEvent.watchByStore(
    int storeId,
  ) = WatchByStore;

  // Internal Stream Event
  const factory StockAdjustmentsEvent.adjustmentsChanged(
    List<StockAdjustment> adjustments,
  ) = AdjustmentsChanged;

  // =====================================================
  // Items
  // =====================================================

  const factory StockAdjustmentsEvent.loadItems(
    int adjustmentId,
  ) = LoadItems;

  const factory StockAdjustmentsEvent.watchItems(
    int adjustmentId,
  ) = WatchItems;

  const factory StockAdjustmentsEvent.itemsChanged(
    List<StockAdjustmentItem> items,
  ) = ItemsChanged;

  const factory StockAdjustmentsEvent.addItem(
    StockAdjustmentItem item,
  ) = AddItem;

  const factory StockAdjustmentsEvent.updateItem(
    StockAdjustmentItem item,
  ) = UpdateItem;

  const factory StockAdjustmentsEvent.deleteItem(
    int itemId,
  ) = DeleteItem;

  const factory StockAdjustmentsEvent.replaceItems({
    required int adjustmentId,
    required List<StockAdjustmentItem> items,
  }) = ReplaceItems;

  // =====================================================
  // Workflow
  // =====================================================

  const factory StockAdjustmentsEvent.approve({
    required int id,
    String? approvedBy,
  }) = ApproveAdjustment;

  const factory StockAdjustmentsEvent.apply({
    required int id,
    String? appliedBy,
  }) = ApplyAdjustment;

  const factory StockAdjustmentsEvent.cancel(
    int id,
  ) = CancelAdjustment;

  // =====================================================
  // UI
  // =====================================================

  const factory StockAdjustmentsEvent.clearSelected() = ClearSelected;

  const factory StockAdjustmentsEvent.clearMessages() = ClearMessages;

  const factory StockAdjustmentsEvent.streamError(
    String message,
  ) = StreamError;
}
