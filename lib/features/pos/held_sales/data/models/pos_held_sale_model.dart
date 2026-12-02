
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pos_held_sale.dart';

part 'pos_held_sale_model.freezed.dart';
part 'pos_held_sale_model.g.dart';

@freezed
abstract class PosHeldSaleModel with _$PosHeldSaleModel {
  const PosHeldSaleModel._();

  const factory PosHeldSaleModel({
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
  }) = _PosHeldSaleModel;

  factory PosHeldSaleModel.fromJson(Map<String, dynamic> json) =>
      _$PosHeldSaleModelFromJson(json);

  factory PosHeldSaleModel.fromEntity(PosHeldSale entity) {
    return PosHeldSaleModel(
      id: entity.id,
      terminalId: entity.terminalId,
      registerId: entity.registerId,
      shiftId: entity.shiftId,
      customerId: entity.customerId,
      cashierId: entity.cashierId,
      heldNumber: entity.heldNumber,
      title: entity.title,
      subtotal: entity.subtotal,
      discountAmount: entity.discountAmount,
      taxAmount: entity.taxAmount,
      total: entity.total,
      customerName: entity.customerName,
      customerPhone: entity.customerPhone,
      status: entity.status,
      heldAt: entity.heldAt,
      resumedAt: entity.resumedAt,
      cancelledAt: entity.cancelledAt,
      notes: entity.notes,
      cancellationReason: entity.cancellationReason,
      createdBy: entity.createdBy,
      updatedBy: entity.updatedBy,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  PosHeldSale toEntity() {
    return PosHeldSale(
      id: id,
      terminalId: terminalId,
      registerId: registerId,
      shiftId: shiftId,
      customerId: customerId,
      cashierId: cashierId,
      heldNumber: heldNumber,
      title: title,
      subtotal: subtotal,
      discountAmount: discountAmount,
      taxAmount: taxAmount,
      total: total,
      customerName: customerName,
      customerPhone: customerPhone,
      status: status,
      heldAt: heldAt,
      resumedAt: resumedAt,
      cancelledAt: cancelledAt,
      notes: notes,
      cancellationReason: cancellationReason,
      createdBy: createdBy,
      updatedBy: updatedBy,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
