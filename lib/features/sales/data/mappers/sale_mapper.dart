
import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/sale.dart';
import '../models/sale_model.dart';

class SaleMapper {
  const SaleMapper._();

  static SaleModel fromDb(SaleDb db) {
    return SaleModel(
      id: db.id,
      invoiceNumber: db.invoiceNumber,
      customerId: db.customerId,
      storeId: db.storeId,
      saleDate: db.saleDate,
      subtotal: db.subtotal,
      discountAmount: db.discountAmount,
      taxAmount: db.taxAmount,
      total: db.total,
      paidAmount: db.paidAmount,
      remainingAmount: db.remainingAmount,
      paymentStatus: db.paymentStatus,
      paymentMethod: db.paymentMethod,
      status: db.status,
      cancellationReason: db.cancellationReason,
      note: db.note,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static Sale toEntity(SaleDb db) {
    return fromDb(db).toEntity();
  }

  static SalesCompanion toCompanion(Sale entity) {
    return SalesCompanion(
      invoiceNumber: Value(entity.invoiceNumber),
      customerId: Value(entity.customerId),
      storeId: Value(entity.storeId),
      saleDate: Value(entity.saleDate),
      subtotal: Value(entity.subtotal),
      discountAmount: Value(entity.discountAmount),
      taxAmount: Value(entity.taxAmount),
      total: Value(entity.total),
      paidAmount: Value(entity.paidAmount),
      remainingAmount: Value(entity.remainingAmount),
      paymentStatus: Value(entity.paymentStatus),
      paymentMethod: Value(entity.paymentMethod),
      status: Value(entity.status),
      cancellationReason: Value(entity.cancellationReason),
      note: Value(entity.note),
      createdAt: Value(entity.createdAt),
      updatedAt: Value(entity.updatedAt),
    );
  }

  static SalesCompanion toUpdateCompanion(Sale entity) {
    return toCompanion(entity).copyWith(
      updatedAt: Value(DateTime.now()),
    );
  }
}
