import '../../../utils/sale_posting.dart';
import '../../../utils/quantity_utils.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';
import '../../tables/purchases/purchase_items_table.dart';
import '../../tables/purchases/purchase_orders_table.dart';
import '../../tables/purchases/purchase_payments_table.dart';

part 'purchase_transactions_dao.g.dart';

@DriftAccessor(tables: [PurchaseOrders, PurchaseItems, PurchasePayments])
@lazySingleton
class PurchaseTransactionsDao extends DatabaseAccessor<AppDatabase>
    with _$PurchaseTransactionsDaoMixin {
  PurchaseTransactionsDao(super.db);

  Future<void> postSupplierMovement({
    required int supplierId,
    required int documentId,
    required String reference,
    required DateTime date,
    required int units,
    String? paymentMethod,
  }) => transaction(() async {
    if (units == 0) return;
    if (units < 0) throw ArgumentError('مبلغ غير صالح');
    final db = attachedDatabase;
    final supplier = await (db.select(
      db.suppliers,
    )..where((s) => s.id.equals(supplierId))).getSingle();
    final receipt = paymentMethod == null;
    final number = receipt ? 'RECEIPT-$documentId' : 'SUPPAY-$documentId';
    final entry = await db.journalEntriesDao.postTrade(
      number: number,
      source: receipt ? 'purchase' : 'payment',
      sourceId: documentId,
      description: reference,
      date: date,
      amounts: receipt
          ? {TradeAccount.inventory: units, TradeAccount.suppliers: -units}
          : {
              TradeAccount.suppliers: units,
              TradeAccount.payment(paymentMethod): -units,
            },
    );
    await db.supplierTransactionsDao.insertTransaction(
      SupplierTransactionsCompanion.insert(
        transactionNumber: number,
        supplierId: supplierId,
        transactionDate: date,
        transactionType: receipt ? 'purchase_invoice' : 'supplier_payment',
        sourceType: Value(receipt ? 'purchase_receipt' : 'purchase_payment'),
        sourceId: Value(documentId),
        journalEntryId: Value(entry),
        referenceNumber: Value(reference),
        creditAmount: Value(receipt ? units : 0),
        debitAmount: Value(receipt ? 0 : units),
      ),
    );
    final next =
        (supplier.currentBalance * 1000).round() + (receipt ? units : -units);
    await (db.update(
      db.suppliers,
    )..where((s) => s.id.equals(supplierId))).write(
      SuppliersCompanion(
        currentBalance: Value(next / 1000),
        updatedAt: Value(DateTime.now()),
      ),
    );
  });

  // =====================================================
  // GENERIC TRANSACTION
  // =====================================================

  Future<T> runInTransaction<T>(Future<T> Function() action) {
    return transaction(action);
  }

  // =====================================================
  // INSERT ORDER WITH ITEMS
  // =====================================================

  Future<int> insertOrderWithItems({
    int? draftId,
    required PurchaseOrdersCompanion order,
    required List<PurchaseItemsCompanion> items,
  }) {
    return transaction(() async {
      if (order.status.present &&
          !{'draft', 'confirmed'}.contains(order.status.value)) {
        throw StateError('يجب تسجيل الاستلام من سند مستقل');
      }
      if (items.isEmpty) throw ArgumentError('أضف بنود أمر الشراء');
      var sum = 0;
      for (final item in items) {
        final factor = item.conversionFactor.present
            ? item.conversionFactor.value
            : 1.0;
        QuantityUtils.checkBase(
          item.quantity.value,
          factor,
          item.baseQuantity.value,
        );
        final line = millimes(item.total.value);
        if (line != millimes(item.quantity.value * item.unitPrice.value) ||
            !item.baseUnitCost.value.isFinite ||
            item.baseUnitCost.value < 0) {
          throw ArgumentError('راجع تكلفة بند الشراء');
        }
        sum += line;
      }
      double amount(Value<double> v) => v.present ? v.value : 0.0;
      final total =
          sum -
          millimes(amount(order.discount)) +
          millimes(amount(order.tax)) +
          millimes(amount(order.shippingCost)) +
          millimes(amount(order.additionalCost));
      if (total < 0 ||
          millimes(amount(order.paidAmount)) != 0 ||
          (order.subtotal.present && millimes(order.subtotal.value) != sum) ||
          (order.total.present && millimes(order.total.value) != total)) {
        throw ArgumentError('راجع إجمالي الأمر وسجّل الدفعات بشكل منفصل');
      }
      final db = attachedDatabase;
      final supplier =
          await (db.select(db.suppliers)..where(
                (r) =>
                    r.id.equals(order.supplierId.value) &
                    r.isActive.equals(true),
              ))
              .getSingleOrNull();
      if (supplier == null) throw StateError('اختر مورداً نشطاً');
      final header = order.copyWith(
        subtotal: Value(sum / 1000),
        total: Value(total / 1000),
        remainingAmount: Value(total / 1000),
        paymentStatus: const Value('unpaid'),
      );
      final int orderId;
      if (draftId == null) {
        orderId = await into(purchaseOrders).insert(header);
      } else {
        orderId = draftId;
        final receipt =
            await (db.select(db.purchaseReceipts)
                  ..where((r) => r.purchaseOrderId.equals(orderId))
                  ..limit(1))
                .getSingleOrNull();
        if (receipt != null) {
          throw StateError('يوجد سند استلام مرتبط بالطلب، راجعه أولاً');
        }
        final changed = await db.purchaseOrdersDao.updateOrder(orderId, header);
        if (!changed) {
          throw StateError('تغيّر الأمر أو تم اعتماده. حدّث القائمة');
        }
        final ids = await (select(
          purchaseItems,
        )..where((r) => r.purchaseOrderId.equals(orderId))).get();
        final retained = items
            .where((i) => i.id.present)
            .map((i) => i.id.value)
            .toSet();
        if (retained.length != items.where((i) => i.id.present).length ||
            !ids.map((r) => r.id).toSet().containsAll(retained)) {
          throw StateError('راجع أصناف الطلب');
        }
        for (final old in ids.where((r) => !retained.contains(r.id))) {
          await (delete(purchaseItems)..where((r) => r.id.equals(old.id))).go();
        }
      }
      for (final line in items) {
        final row = line.copyWith(purchaseOrderId: Value(orderId));
        if (draftId != null && line.id.present) {
          await (update(purchaseItems)..where(
                (r) =>
                    r.id.equals(line.id.value) &
                    r.purchaseOrderId.equals(orderId),
              ))
              .write(row);
        } else {
          await into(
            purchaseItems,
          ).insert(row.copyWith(id: const Value.absent()));
        }
      }
      await attachedDatabase.auditLogsDao.logAction(
        action: draftId == null
            ? 'purchase.created'
            : header.status.value == 'confirmed'
            ? 'purchase.confirmed'
            : 'purchase.updated',
        entityType: 'purchase_order',
        entityId: '$orderId',
        metadata: {'millimes': total},
      );
      return orderId;
    });
  }

  // =====================================================
  // INSERT PAYMENT AND REFRESH ORDER SUMMARY
  // =====================================================

  Future<int> insertPaymentAndRefreshOrder({
    required PurchasePaymentsCompanion payment,
    required int orderId,
  }) {
    return transaction(() async {
      // Ensure order exists and is not cancelled
      final order = await (select(
        purchaseOrders,
      )..where((t) => t.id.equals(orderId))).getSingleOrNull();

      if (order == null) {
        throw StateError('فاتورة الشراء غير موجودة.');
      }

      if (order.status == 'draft') {
        throw StateError('اعتمد أمر الشراء قبل تسجيل دفعة');
      }
      if (order.status == 'cancelled') {
        throw StateError('لا يمكن الدفع لفاتورة ملغاة.');
      }

      if (payment.purchaseOrderId.value != orderId ||
          payment.paymentNumber.value.trim().isEmpty ||
          millimes(payment.amount.value) == 0) {
        throw ArgumentError('بيانات الدفعة غير صالحة');
      }
      final payments = await (select(
        purchasePayments,
      )..where((t) => t.purchaseOrderId.equals(orderId))).get();
      final existing = payments.fold<int>(
        0,
        (sum, p) => sum + millimes(p.amount),
      );
      if (millimes(order.paidAmount) != existing) {
        throw StateError('راجع رصيد الدفعات السابقة قبل الإضافة');
      }
      final paid = existing + millimes(payment.amount.value);
      final total = millimes(order.total);
      if (paid > total) throw StateError('الدفعة تتجاوز المتبقي');
      final paymentId = await into(purchasePayments).insert(
        payment.copyWith(
          paymentNumber: Value(payment.paymentNumber.value.trim()),
        ),
      );
      final saved = await (select(
        purchasePayments,
      )..where((p) => p.id.equals(paymentId))).getSingle();
      await postSupplierMovement(
        supplierId: order.supplierId,
        documentId: paymentId,
        reference: saved.paymentNumber,
        date: saved.paymentDate,
        units: paid - existing,
        paymentMethod: saved.paymentMethod,
      );
      final paidAmount = paid / 1000;
      final remainingAmount = (total - paid) / 1000;
      final paymentStatus = paid == total ? 'paid' : 'partially_paid';
      await attachedDatabase.auditLogsDao.logAction(
        action: 'purchase.payment',
        entityType: 'purchase_order',
        entityId: '$orderId',
        metadata: {'paymentId': paymentId, 'millimes': paid - existing},
      );

      // Update order
      await (update(purchaseOrders)..where((t) => t.id.equals(orderId))).write(
        PurchaseOrdersCompanion(
          paidAmount: Value(paidAmount),
          remainingAmount: Value(remainingAmount),
          paymentStatus: Value(paymentStatus),
          updatedAt: Value(DateTime.now()),
        ),
      );

      return paymentId;
    });
  }
}
