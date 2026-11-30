import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/purchase_payment.dart';
import '../models/purchase_payment_model.dart.dart';

class PurchasePaymentMapper {
  PurchasePaymentMapper._();

  // DB -> DOMAIN
  static PurchasePayment fromDb(PurchasePaymentDb db) {
    return PurchasePayment(
      id: db.id,
      purchaseOrderId: db.purchaseOrderId,
      paymentNumber: db.paymentNumber,
      amount: db.amount,
      paymentDate: db.paymentDate,
      paymentMethod: db.paymentMethod,
      referenceNumber: db.referenceNumber,
      notes: db.notes,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // DOMAIN -> COMPANION
  static PurchasePaymentsCompanion toCompanion(
    PurchasePayment payment,
  ) {
    return PurchasePaymentsCompanion(
      purchaseOrderId: Value(payment.purchaseOrderId),
      paymentNumber: Value(payment.paymentNumber),
      amount: Value(payment.amount),
      paymentDate: Value(payment.paymentDate),
      paymentMethod: Value(payment.paymentMethod),
      referenceNumber: Value(payment.referenceNumber),
      notes: Value(payment.notes),
      updatedAt: Value(DateTime.now()),
    );
  }

  // DB LIST -> DOMAIN LIST
  static List<PurchasePayment> fromDbList(
    List<PurchasePaymentDb> payments,
  ) {
    return payments.map(fromDb).toList();
  }

  // DB -> DATA MODEL
  static PurchasePaymentModel fromDbToModel(PurchasePaymentDb db) {
    return PurchasePaymentModel.fromEntity(fromDb(db));
  }

  static List<PurchasePaymentModel> fromDbToModelList(
    List<PurchasePaymentDb> payments,
  ) {
    return payments.map(fromDbToModel).toList();
  }
}
