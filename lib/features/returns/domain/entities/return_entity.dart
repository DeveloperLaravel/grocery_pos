import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_entity.freezed.dart';

@freezed
abstract class ReturnEntity with _$ReturnEntity {
  const factory ReturnEntity({
    required int id,
    required String returnNumber,
    required int saleId,
    int? customerId,
    required String returnType,
    required String status,
    String? refundMethod,
    required String refundStatus,
    required double subtotal,
    required double discountAmount,
    required double taxAmount,
    required double totalAmount,
    required double refundedAmount,
    required double remainingRefundAmount,
    String? reason,
    String? notes,
    int? createdBy,
    int? confirmedBy,
    int? cancelledBy,
    DateTime? confirmedAt,
    DateTime? cancelledAt,
    DateTime? refundedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ReturnEntity;
}

extension ReturnSettlement on ReturnEntity {
  double get debtOffset =>
      ((totalAmount * 1000).round() -
          (refundedAmount * 1000).round() -
          (remainingRefundAmount * 1000).round()) /
      1000;
}

extension ReturnStatus on ReturnEntity {
  bool get isDraft => status == 'draft';
  bool get isConfirmed => status == 'confirmed';
  bool get isCancelled => status == 'cancelled';
  bool get canRefund => isConfirmed && remainingRefundAmount > 0;
  int get refundedMillimes => (refundedAmount * 1000).round();
}
