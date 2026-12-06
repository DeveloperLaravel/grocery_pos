
import '../../../../core/database/app_database.dart';
import '../../domain/entities/return_entity.dart';
import '../models/return_model.dart';

extension ReturnDbMapper on ReturnDb {
  ReturnModel toModel() {
    return ReturnModel(
      id: id,
      returnNumber: returnNumber,
      saleId: saleId,
      customerId: customerId,
      returnType: returnType,
      status: status,
      refundMethod: refundMethod,
      refundStatus: refundStatus,
      subtotal: subtotal,
      discountAmount: discountAmount,
      taxAmount: taxAmount,
      totalAmount: totalAmount,
      refundedAmount: refundedAmount,
      remainingRefundAmount: remainingRefundAmount,
      reason: reason,
      notes: notes,
      createdBy: createdBy,
      confirmedBy: confirmedBy,
      cancelledBy: cancelledBy,
      confirmedAt: confirmedAt,
      cancelledAt: cancelledAt,
      refundedAt: refundedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension ReturnModelMapper on ReturnModel {
  ReturnEntity toEntity() {
    return ReturnEntity(
      id: id,
      returnNumber: returnNumber,
      saleId: saleId,
      customerId: customerId,
      returnType: returnType,
      status: status,
      refundMethod: refundMethod,
      refundStatus: refundStatus,
      subtotal: subtotal,
      discountAmount: discountAmount,
      taxAmount: taxAmount,
      totalAmount: totalAmount,
      refundedAmount: refundedAmount,
      remainingRefundAmount: remainingRefundAmount,
      reason: reason,
      notes: notes,
      createdBy: createdBy,
      confirmedBy: confirmedBy,
      cancelledBy: cancelledBy,
      confirmedAt: confirmedAt,
      cancelledAt: cancelledAt,
      refundedAt: refundedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
