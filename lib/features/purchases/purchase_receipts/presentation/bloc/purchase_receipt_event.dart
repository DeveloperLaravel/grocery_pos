
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/purchase_receipt.dart';
import '../../domain/entities/purchase_receipt_item.dart';


part 'purchase_receipt_event.freezed.dart';

@freezed
sealed class PurchaseReceiptEvent with _$PurchaseReceiptEvent {
  const factory PurchaseReceiptEvent.loadAll() = LoadAllReceipts;

  const factory PurchaseReceiptEvent.watchAll() = WatchAllReceipts;

  const factory PurchaseReceiptEvent.loadById({
    required int id,
  }) = LoadReceiptById;

  const factory PurchaseReceiptEvent.create({
    required PurchaseReceipt receipt,
    required List<PurchaseReceiptItem> items,
  }) = CreateReceipt;

  const factory PurchaseReceiptEvent.receiveItems({
    required int receiptId,
    required List<PurchaseReceiptItem> items,
  }) = ReceiveReceiptItems;

  const factory PurchaseReceiptEvent.confirm({
    required int receiptId,
  }) = ConfirmReceipt;

  const factory PurchaseReceiptEvent.loadByPurchaseOrder({
    required int purchaseOrderId,
  }) = LoadReceiptsByPurchaseOrder;

  const factory PurchaseReceiptEvent.watchByPurchaseOrder({
    required int purchaseOrderId,
  }) = WatchReceiptsByPurchaseOrder;

  const factory PurchaseReceiptEvent.clearSelected() = ClearSelectedReceipt;

  const factory PurchaseReceiptEvent.clearMessages() = ClearReceiptMessages;

  const factory PurchaseReceiptEvent.receiptsUpdated({
    required List<PurchaseReceipt> receipts,
  }) = PurchaseReceiptsUpdated;

  const factory PurchaseReceiptEvent.streamError({
    required String message,
  }) = PurchaseReceiptStreamError;
}
