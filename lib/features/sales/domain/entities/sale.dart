
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sale.freezed.dart';

@freezed
abstract class Sale with _$Sale {
  const factory Sale({
    required int id,
    required String invoiceNumber,
    int? customerId,
    required int storeId,
    required DateTime saleDate,

    @Default(0.0) double subtotal,
    @Default(0.0) double discountAmount,
    @Default(0.0) double taxAmount,
    @Default(0.0) double total,

    @Default(0.0) double paidAmount,
    @Default(0.0) double remainingAmount,

    @Default('unpaid') String paymentStatus,
    @Default('credit') String paymentMethod,
    @Default('completed') String status,

    String? cancellationReason,
    String? note,
    int? createdBy,

    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Sale;
}
