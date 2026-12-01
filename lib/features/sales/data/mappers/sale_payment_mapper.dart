
import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/sale_payment.dart';
import '../models/sale_payment_model.dart';

class SalePaymentMapper {
  const SalePaymentMapper._();

  static SalePaymentModel fromDb(SalePaymentDb db) {
    return SalePaymentModel(
      id: db.id,
      saleId: db.saleId,
      amount: db.amount,
      paymentMethod: db.paymentMethod,
      transactionReference: db.referenceNumber ?? db.transactionId,
      note: db.note,
      paidAt: db.paidAt,
      status: db.status,
    );
  }

  static SalePayment toEntity(SalePaymentDb db) {
    return fromDb(db).toEntity();
  }

  static SalePaymentsCompanion toCompanion(
    SalePayment entity, {
    int? saleId,
  }) {
    return SalePaymentsCompanion(
      saleId: Value(saleId ?? entity.saleId),
      amount: Value(entity.amount),
      paymentMethod: Value(entity.paymentMethod),
      referenceNumber: Value(entity.transactionReference),
      note: Value(entity.note),
      paidAt: Value(entity.paidAt),
      status: Value(entity.status),
    );
  }
}
