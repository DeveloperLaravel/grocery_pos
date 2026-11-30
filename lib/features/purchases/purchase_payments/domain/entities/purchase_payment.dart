
import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_payment.freezed.dart';

@freezed
abstract class PurchasePayment with _$PurchasePayment {
  const factory PurchasePayment({
    required int id,
    required int purchaseOrderId,
    required String paymentNumber,
    required double amount,
    required DateTime paymentDate,

    @Default('cash')
    String paymentMethod,

    String? referenceNumber,
    String? notes,

    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PurchasePayment;
}
