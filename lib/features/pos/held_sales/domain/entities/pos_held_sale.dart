
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pos_held_sale.freezed.dart';

@freezed
abstract class PosHeldSale with _$PosHeldSale {
  const factory PosHeldSale({
    required int id,
    required int terminalId,
    required int registerId,
    int? shiftId,
    int? customerId,
    required int cashierId,
    required String heldNumber,
    String? title,
    required double subtotal,
    required double discountAmount,
    required double taxAmount,
    required double total,
    String? customerName,
    String? customerPhone,
    required String status,
    required DateTime heldAt,
    DateTime? resumedAt,
    DateTime? cancelledAt,
    String? notes,
    String? cancellationReason,
    int? createdBy,
    int? updatedBy,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _PosHeldSale;
}
