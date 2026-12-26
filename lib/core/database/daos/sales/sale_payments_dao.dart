import '../../../utils/sale_posting.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';
import '../../tables/sales/sale_payments_table.dart';
import '../../tables/sales/sales_table.dart';

part 'sale_payments_dao.g.dart';

@DriftAccessor(
  tables: [
    Sales,
    SalePayments,
  ],
)
@lazySingleton
class SalePaymentsDao extends DatabaseAccessor<AppDatabase>
    with _$SalePaymentsDaoMixin {
  SalePaymentsDao(super.db);

  // =========================================
  // 1. Insert Payment
  // =========================================

  Future<int> insertPayment(
    SalePaymentsCompanion payment,
  ) async {
    if (!payment.amount.present) throw ArgumentError('مبلغ الدفعة مطلوب');
    _validatePayment(payment);

    return transaction(() async {
      final saleId = payment.saleId.value;
      final sale = await _getSale(saleId);

      if (sale == null) {
        throw StateError('الفاتورة غير موجودة');
      }

      if (sale.status == 'draft') throw StateError('لا يمكن الدفع لمسودة');
      if (sale.status == 'cancelled') {
        throw StateError('لا يمكن الدفع لفاتورة ملغاة');
      }

      if (sale.status == 'returned') {
        throw StateError('لا يمكن الدفع لفاتورة مسترجعة بالكامل');
      }

      final ref =
          payment.transactionId.present ? payment.transactionId.value : null;
      if (ref != null && ref.trim().isNotEmpty) {
        final prior = await (select(salePayments)
              ..where((p) => p.transactionId.equals(ref))
              ..limit(1))
            .getSingleOrNull();
        if (prior != null) throw StateError('الدفعة مسجلة مسبقاً');
      }
      final paymentId = await into(salePayments).insert(payment);

      await _recalculateSalePayment(saleId, changedPaymentId: paymentId);

      return paymentId;
    });
  }

  // =========================================
  // 2. Get Payment By ID
  // =========================================

  Future<SalePaymentDb?> getPaymentById(int paymentId) {
    return (select(salePayments)..where((tbl) => tbl.id.equals(paymentId)))
        .getSingleOrNull();
  }

  // =========================================
  // 3. Get Payments By Sale
  // =========================================

  Future<List<SalePaymentDb>> getPaymentsBySaleId(
    int saleId,
  ) {
    return (select(salePayments)
          ..where((tbl) => tbl.saleId.equals(saleId))
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.paidAt),
          ]))
        .get();
  }

  // =========================================
  // 4. Watch Payments By Sale
  // =========================================

  Stream<List<SalePaymentDb>> watchPaymentsBySaleId(
    int saleId,
  ) {
    return (select(salePayments)
          ..where((tbl) => tbl.saleId.equals(saleId))
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.paidAt),
          ]))
        .watch();
  }

  // =========================================
  // 5. Get All Payments
  // =========================================

  Future<List<SalePaymentDb>> getAllPayments({
    int? limit,
  }) {
    final query = select(salePayments)
      ..orderBy([
        (tbl) => OrderingTerm.desc(tbl.paidAt),
      ]);

    if (limit != null) {
      query.limit(limit);
    }

    return query.get();
  }

  // =========================================
  // 6. Update Payment
  // =========================================

  Future<bool> updatePayment({
    required int paymentId,
    required SalePaymentsCompanion payment,
  }) async {
    _validatePayment(payment);

    return transaction(() async {
      final oldPayment = await getPaymentById(paymentId);

      if (oldPayment == null) return false;
      if (oldPayment.status == 'refunded' ||
          (payment.status.present &&
              payment.status.value != oldPayment.status) ||
          (payment.transactionId.present &&
              payment.transactionId.value != oldPayment.transactionId)) {
        throw StateError('تغيير حالة الدفع أو مرجعه غير متاح عبر التعديل');
      }
      if (oldPayment.status == 'completed') throw StateError('دفعة معتمدة');

      if (payment.saleId.present && payment.saleId.value != oldPayment.saleId) {
        throw ArgumentError(
          'لا يمكن نقل الدفعة إلى فاتورة أخرى',
        );
      }

      final rows = await (update(salePayments)
            ..where((tbl) => tbl.id.equals(paymentId)))
          .write(
        payment.copyWith(
          saleId: Value(oldPayment.saleId),
        ),
      );

      if (rows > 0) {
        await _recalculateSalePayment(oldPayment.saleId);
      }

      return rows > 0;
    });
  }

  // =========================================
  // 7. Update Payment Status
  // =========================================

  Future<bool> updatePaymentStatus({
    required int paymentId,
    required String status,
  }) async {
    const allowedStatuses = {
      'completed',
      'pending',
      'failed',
      'refunded',
    };

    if (!allowedStatuses.contains(status)) {
      throw ArgumentError('حالة الدفعة غير صحيحة');
    }

    return transaction(() async {
      final payment = await getPaymentById(paymentId);

      if (payment == null || payment.status == status) return false;
      if (payment.status == 'completed' ||
          payment.status == 'refunded' ||
          status == 'refunded') {
        throw StateError('يتطلب الاسترداد عملية مستقلة');
      }
      final parent = await _getSale(payment.saleId);
      if (parent == null || parent.status != 'completed') {
        throw StateError('الفاتورة غير متاحة للدفع');
      }
      if (millimes(payment.amount) <= 0) throw ArgumentError('دفعة غير صالحة');
      final rows = await (update(salePayments)
            ..where((tbl) => tbl.id.equals(paymentId)))
          .write(
        SalePaymentsCompanion(
          status: Value(status),
        ),
      );

      if (rows > 0) {
        await _recalculateSalePayment(payment.saleId,
            changedPaymentId: paymentId);
      }

      return rows > 0;
    });
  }

  // =========================================
  // 8. Delete Payment
  // =========================================

  Future<bool> deletePayment(int paymentId) async {
    return transaction(() async {
      final payment = await getPaymentById(paymentId);

      if (payment == null) return false;

      // Completed payments should normally be reversed
      // through a refund record, not silently deleted.
      if (payment.status == 'completed' || payment.status == 'refunded') {
        throw StateError(
          'لا يمكن حذف دفعة مكتملة. سجل عملية استرداد بدلاً منها.',
        );
      }

      final rows = await (delete(salePayments)
            ..where((tbl) => tbl.id.equals(paymentId)))
          .go();

      if (rows > 0) {
        await _recalculateSalePayment(payment.saleId);
      }

      return rows > 0;
    });
  }

  // =========================================
  // 9. Calculate Total Paid
  // =========================================

  Future<double> getTotalPaid(int saleId) async {
    final completedPayments = await (select(salePayments)
          ..where(
            (tbl) => tbl.saleId.equals(saleId) & tbl.status.equals('completed'),
          ))
        .get();

    return completedPayments.fold<int>(
          0,
          (sum, payment) => sum + millimes(payment.amount),
        ) /
        1000;
  }

  // =========================================
  // 10. Calculate Remaining Amount
  // =========================================

  Future<double> getRemainingAmount(int saleId) async {
    final sale = await _getSale(saleId);

    if (sale == null) {
      throw StateError('الفاتورة غير موجودة');
    }

    final paid = await getTotalPaid(saleId);

    final remaining = await _collectible(sale) - millimes(paid);
    return remaining > 0 ? remaining / 1000 : 0.0;
  }

  // =========================================
  // 11. Watch Total Paid
  // =========================================

  Stream<double> watchTotalPaid(int saleId) {
    return watchPaymentsBySaleId(saleId).map(
      (payments) =>
          payments.where((payment) => payment.status == 'completed').fold<int>(
                0,
                (sum, payment) => sum + millimes(payment.amount),
              ) /
          1000,
    );
  }

  // =========================================
  // 12. Recalculate Sale Payment
  // =========================================

  Future<int> _collectible(SaleDb sale) async {
    final db = attachedDatabase;
    final confirmed = await (db.select(db.returns)
          ..where(
              (r) => r.saleId.equals(sale.id) & r.status.equals('confirmed')))
        .get();
    return millimes(sale.total) -
        confirmed.fold<int>(
            0,
            (s, r) =>
                s +
                millimes(r.totalAmount) -
                millimes(r.remainingRefundAmount) -
                millimes(r.refundedAmount));
  }

  Future<void> _recalculateSalePayment(int saleId,
      {int? changedPaymentId}) async {
    final sale = await _getSale(saleId);

    if (sale == null) {
      throw StateError('الفاتورة غير موجودة');
    }

    final payments = await (select(salePayments)
          ..where(
            (tbl) => tbl.saleId.equals(saleId) & tbl.status.equals('completed'),
          ))
        .get();

    final paid = payments.fold<int>(0, (sum, p) => sum + millimes(p.amount));
    final total = await _collectible(sale);
    if (paid > total) throw StateError('الدفعة تتجاوز قيمة الفاتورة');
    final increase = paid - millimes(sale.paidAmount);
    if (increase < 0) throw StateError('راجع سجل الدفعات السابقة');
    // The checkout payment is already included in the sale's posted total.
    if (increase > 0) {
      final db = attachedDatabase;
      final customerId = sale.customerId;
      final payment =
          payments.where((p) => p.id == changedPaymentId).firstOrNull;
      if (customerId == null ||
          payment == null ||
          millimes(payment.amount) != increase ||
          increase > millimes(sale.remainingAmount)) {
        throw StateError('راجع ذمة العميل ومبلغ التحصيل');
      }
      final entry = await db.journalEntriesDao.postTrade(
          number: 'COLLECT-${payment.id}',
          source: 'payment',
          sourceId: payment.id,
          description: sale.invoiceNumber,
          date: payment.paidAt,
          amounts: {
            TradeAccount.payment(payment.paymentMethod): increase,
            TradeAccount.customers: -increase
          });
      await db.customerTransactionsDao.insertTransaction(
          CustomerTransactionsCompanion.insert(
              transactionNumber: 'COLLECT-${payment.id}',
              customerId: customerId,
              transactionType: 'customer_payment',
              transactionDate: payment.paidAt,
              sourceType: const Value('payment'),
              sourceId: Value(payment.id),
              creditAmount: Value(increase),
              journalEntryId: Value(entry)));
      final customer = await (db.select(db.customers)
            ..where((c) => c.id.equals(customerId)))
          .getSingle();
      await (db.update(db.customers)..where((c) => c.id.equals(customerId)))
          .write(CustomersCompanion(
              currentBalance: Value(
                  ((customer.currentBalance * 1000).round() - increase) /
                      1000)));
    }
    final paidAmount = paid / 1000;
    final remainingAmount = (total - paid) / 1000;

    final paymentStatus = paidAmount <= 0
        ? 'unpaid'
        : remainingAmount <= 0
            ? 'paid'
            : 'partially_paid';

    final methods = payments.map((payment) => payment.paymentMethod).toSet();

    final paymentMethod = methods.isEmpty
        ? 'credit'
        : methods.length > 1
            ? 'mixed'
            : methods.first;

    await (update(sales)..where((tbl) => tbl.id.equals(saleId))).write(
      SalesCompanion(
        paidAmount: Value(paidAmount),
        remainingAmount: Value(remainingAmount),
        paymentStatus: Value(paymentStatus),
        paymentMethod: Value(paymentMethod),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  // =========================================
  // 13. Get Sale
  // =========================================

  Future<SaleDb?> _getSale(int saleId) {
    return (select(sales)..where((tbl) => tbl.id.equals(saleId)))
        .getSingleOrNull();
  }

  // =========================================
  // 14. Validate Payment
  // =========================================

  void _validatePayment(SalePaymentsCompanion payment) {
    if (payment.amount.present && millimes(payment.amount.value) <= 0) {
      throw ArgumentError('مبلغ الدفعة يجب أن يكون أكبر من صفر');
    }

    if (payment.paymentMethod.present) {
      const allowedMethods = {
        'cash',
        'card',
        'bank_transfer',
        'other',
      };

      if (!allowedMethods.contains(payment.paymentMethod.value)) {
        throw ArgumentError('طريقة الدفع غير صحيحة');
      }
    }

    if (payment.status.present) {
      const allowedStatuses = {
        'completed',
        'pending',
        'failed',
        'refunded',
      };

      if (!allowedStatuses.contains(payment.status.value)) {
        throw ArgumentError('حالة الدفعة غير صحيحة');
      }
    }
  }
}
