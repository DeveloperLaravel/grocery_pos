
import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_receipt_item.freezed.dart';

@freezed
abstract class PurchaseReceiptItem with _$PurchaseReceiptItem {
  const PurchaseReceiptItem._();

  const factory PurchaseReceiptItem({
    required int id,
    required int purchaseReceiptId,
    required int purchaseItemId,
    required double quantity,
    @Default(0.0) double rejectedQuantity,
    String? notes,
  }) = _PurchaseReceiptItem;

  double get acceptedQuantity => quantity - rejectedQuantity;

  bool get isFullyRejected => acceptedQuantity <= 0;

  bool get hasRejectedQuantity => rejectedQuantity > 0;
}
