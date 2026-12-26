import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';
import '../../tables/purchases/purchase_payments_table.dart';

part 'purchase_payments_dao.g.dart';

@DriftAccessor(
  tables: [
    PurchasePayments,
  ],
)
@lazySingleton
class PurchasePaymentsDao extends DatabaseAccessor<AppDatabase>
    with _$PurchasePaymentsDaoMixin {
  PurchasePaymentsDao(super.db);

  // INSERT
  Future<int> insertPayment(
    PurchasePaymentsCompanion payment,
  ) {
    return attachedDatabase.purchaseTransactionsDao
        .insertPaymentAndRefreshOrder(
      payment: payment,
      orderId: payment.purchaseOrderId.value,
    );
  }

  // UPDATE
  Future<bool> updatePayment(
    int id,
    PurchasePaymentsCompanion payment,
  ) async {
    return transaction(() async {
      final old = await getPaymentById(id);
      if (old == null) return false;
      if ((payment.purchaseOrderId.present &&
              payment.purchaseOrderId.value != old.purchaseOrderId) ||
          (payment.amount.present && payment.amount.value != old.amount) ||
          (payment.paymentMethod.present &&
              payment.paymentMethod.value != old.paymentMethod) ||
          (payment.paymentNumber.present &&
              payment.paymentNumber.value != old.paymentNumber)) {
        throw StateError('الدفعة مسجلة. يمكن تعديل الملاحظات والمرجع فقط');
      }
      return await (update(purchasePayments)..where((t) => t.id.equals(id)))
              .write(PurchasePaymentsCompanion(
                  notes: payment.notes,
                  referenceNumber: payment.referenceNumber,
                  updatedAt: Value(DateTime.now()))) ==
          1;
    });
  }

  Future<int> deletePayment(int id) async {
    if (await getPaymentById(id) == null) return 0;
    throw StateError('لا يمكن حذف دفعة مرحّلة من سجل المشتريات');
  }

  // GET BY ID
  Future<PurchasePaymentDb?> getPaymentById(int id) {
    return (select(purchasePayments)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  // GET ALL
  Future<List<PurchasePaymentDb>> getAllPayments() {
    return (select(purchasePayments)
          ..orderBy([
            (t) => OrderingTerm.desc(t.paymentDate),
          ]))
        .get();
  }

  // WATCH ALL
  Stream<List<PurchasePaymentDb>> watchAllPayments() {
    return (select(purchasePayments)
          ..orderBy([
            (t) => OrderingTerm.desc(t.paymentDate),
          ]))
        .watch();
  }

  // GET PAYMENTS BY ORDER
  Future<List<PurchasePaymentDb>> getPaymentsByOrder(
    int orderId,
  ) {
    return (select(purchasePayments)
          ..where((t) => t.purchaseOrderId.equals(orderId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.paymentDate),
          ]))
        .get();
  }

  // WATCH PAYMENTS BY ORDER
  Stream<List<PurchasePaymentDb>> watchPaymentsByOrder(
    int orderId,
  ) {
    return (select(purchasePayments)
          ..where((t) => t.purchaseOrderId.equals(orderId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.paymentDate),
          ]))
        .watch();
  }

  // TOTAL PAID FOR ORDER
  Future<double> getTotalPaid(int orderId) async {
    final expression = purchasePayments.amount.sum();

    final query = selectOnly(purchasePayments)
      ..addColumns([expression])
      ..where(
        purchasePayments.purchaseOrderId.equals(orderId),
      );

    final result = await query.getSingle();

    return result.read(expression) ?? 0.0;
  }

  // PAYMENT COUNT
  Future<int> getPaymentCount(int orderId) async {
    final countExpression = purchasePayments.id.count();

    final query = selectOnly(purchasePayments)
      ..addColumns([countExpression])
      ..where(
        purchasePayments.purchaseOrderId.equals(orderId),
      );

    final result = await query.getSingle();

    return result.read(countExpression) ?? 0;
  }
}
