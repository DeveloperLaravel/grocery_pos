
import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_model.freezed.dart';

@freezed
abstract class ReturnModel with _$ReturnModel {
  const factory ReturnModel({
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
  }) = _ReturnModel;
}
