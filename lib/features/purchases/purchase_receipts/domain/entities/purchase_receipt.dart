
import 'package:freezed_annotation/freezed_annotation.dart';

import 'purchase_receipt_item.dart';

part 'purchase_receipt.freezed.dart';

@freezed
abstract class PurchaseReceipt with _$PurchaseReceipt {
  const PurchaseReceipt._();

  const factory PurchaseReceipt({
    required int id,
    required int purchaseOrderId,
    required String receiptNumber,
    required DateTime receivedAt,
    @Default('draft') String status,
    String? notes,
    String? internalNotes,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default([]) List<PurchaseReceiptItem> items,
  }) = _PurchaseReceipt;

  double get totalReceivedQuantity => items.fold(
        0.0,
        (sum, item) => sum + item.quantity,
      );

  double get totalRejectedQuantity => items.fold(
        0.0,
        (sum, item) => sum + item.rejectedQuantity,
      );

  double get totalAcceptedQuantity =>
      totalReceivedQuantity - totalRejectedQuantity;

  int get itemsCount => items.length;

  bool get isDraft => status == 'draft';

  bool get isConfirmed => status == 'confirmed';

  bool get isCancelled => status == 'cancelled';

  bool get canEdit => isDraft;

  bool get hasRejectedItems =>
      items.any((item) => item.hasRejectedQuantity);
}
