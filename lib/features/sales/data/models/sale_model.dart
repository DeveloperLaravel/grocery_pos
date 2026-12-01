
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/sale.dart';

part 'sale_model.freezed.dart';

@freezed
abstract class SaleModel with _$SaleModel {
  const SaleModel._();

  const factory SaleModel({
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

    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _SaleModel;

  factory SaleModel.fromEntity(Sale entity) {
    return SaleModel(
      id: entity.id,
      invoiceNumber: entity.invoiceNumber,
      customerId: entity.customerId,
      storeId: entity.storeId,
      saleDate: entity.saleDate,
      subtotal: entity.subtotal,
      discountAmount: entity.discountAmount,
      taxAmount: entity.taxAmount,
      total: entity.total,
      paidAmount: entity.paidAmount,
      remainingAmount: entity.remainingAmount,
      paymentStatus: entity.paymentStatus,
      paymentMethod: entity.paymentMethod,
      status: entity.status,
      cancellationReason: entity.cancellationReason,
      note: entity.note,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Sale toEntity() {
    return Sale(
      id: id,
      invoiceNumber: invoiceNumber,
      customerId: customerId,
      storeId: storeId,
      saleDate: saleDate,
      subtotal: subtotal,
      discountAmount: discountAmount,
      taxAmount: taxAmount,
      total: total,
      paidAmount: paidAmount,
      remainingAmount: remainingAmount,
      paymentStatus: paymentStatus,
      paymentMethod: paymentMethod,
      status: status,
      cancellationReason: cancellationReason,
      note: note,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
