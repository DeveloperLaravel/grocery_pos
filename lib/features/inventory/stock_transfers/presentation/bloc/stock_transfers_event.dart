import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_transfer.dart';
import '../../domain/entities/stock_transfer_item.dart';

part 'stock_transfers_event.freezed.dart';

@freezed
sealed class StockTransfersEvent with _$StockTransfersEvent {
  // =====================================================
  // Queries
  // =====================================================

  const factory StockTransfersEvent.loadAll() = LoadAllTransfersEvent;

  const factory StockTransfersEvent.loadById(int id) = LoadTransferByIdEvent;

  const factory StockTransfersEvent.loadByNumber(String number) =
      LoadTransferByNumberEvent;

  const factory StockTransfersEvent.loadItems(int transferId) =
      LoadTransferItemsEvent;

  const factory StockTransfersEvent.loadByStatus(String status) =
      LoadTransfersByStatusEvent;

  const factory StockTransfersEvent.loadByStore(int storeId) =
      LoadTransfersByStoreEvent;

  // =====================================================
  // CRUD
  // =====================================================

  const factory StockTransfersEvent.create({
    required String transferNumber,
    required int fromStoreId,
    required int toStoreId,
    required DateTime transferDate,
    DateTime? expectedArrivalDate,
    String? note,
    int? createdBy,
  }) = CreateTransferEvent;

  const factory StockTransfersEvent.addItem({
    required int transferId,
    required int productId,
    int? productUnitId,
    required String unitName,
    required double enteredQuantity,
    @Default(1.0) double conversionFactor,
    @Default(0.0) double unitCost,
    String? note,
  }) = AddTransferItemEvent;

  const factory StockTransfersEvent.updateItem({
    required int itemId,
    required double enteredQuantity,
    required double unitCost,
    String? note,
  }) = UpdateTransferItemEvent;

  const factory StockTransfersEvent.removeItem(int itemId) =
      RemoveTransferItemEvent;

  const factory StockTransfersEvent.deleteDraft(int transferId) =
      DeleteDraftTransferEvent;

  // =====================================================
  // Workflow
  // =====================================================

  const factory StockTransfersEvent.approve({
    required int transferId,
    int? approvedBy,
  }) = ApproveTransferEvent;

  const factory StockTransfersEvent.ship({
    required int transferId,
    int? shippedBy,
    DateTime? shippedAt,
  }) = ShipTransferEvent;

  const factory StockTransfersEvent.receiveItem({
    required int itemId,
    required double receivedEnteredQuantity,
    int? receivedBy,
    DateTime? receivedAt,
    String? note,
  }) = ReceiveTransferItemEvent;

  const factory StockTransfersEvent.cancel(int transferId) =
      CancelTransferEvent;

  // =====================================================
  // Watch
  // =====================================================

  const factory StockTransfersEvent.watchAll() = WatchAllTransfersEvent;

  const factory StockTransfersEvent.watchByStatus(String status) =
      WatchTransfersByStatusEvent;

  const factory StockTransfersEvent.watchItems(int transferId) =
      WatchTransferItemsEvent;

  const factory StockTransfersEvent.stopWatching() = StopWatchingTransfersEvent;

  // =====================================================
  // Statistics
  // =====================================================

  const factory StockTransfersEvent.countAll() = CountTransfersEvent;

  const factory StockTransfersEvent.countByStatus(String status) =
      CountTransfersByStatusEvent;

  // =====================================================
  // Internal Stream Events
  // =====================================================

  const factory StockTransfersEvent.transfersUpdated(
    List<StockTransfer> transfers,
  ) = TransfersUpdatedEvent;

  const factory StockTransfersEvent.itemsUpdated(
    List<StockTransferItem> items,
  ) = TransferItemsUpdatedEvent;

  const factory StockTransfersEvent.streamError(String message) =
      TransferStreamErrorEvent;

  // =====================================================
  // UI
  // =====================================================

  const factory StockTransfersEvent.clearMessages() =
      ClearTransferMessagesEvent;
}
