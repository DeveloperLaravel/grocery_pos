import 'package:grocery_pos/core/utils/sale_posting.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';
import '../../tables/sales/sale_items_table.dart';
import '../../tables/sales/sales_table.dart';

part 'sales_dao.g.dart';

@DriftAccessor(tables: [Sales, SaleItems])
@lazySingleton
class SalesDao extends DatabaseAccessor<AppDatabase> with _$SalesDaoMixin {
  SalesDao(super.db);

  Future<void> _requireLicense() async {
    if (!await attachedDatabase.authorizeSale()) {
      throw StateError('تعذر اعتماد البيع. تحقق من الترخيص وساعة الجهاز.');
    }
  }

  /// Preserve explicit line totals when they already reconcile. Otherwise
  /// split invoice-level adjustments in stable item order, in millimes.
  Map<int, ({int total, int tax, int discount})> allocatedLines(
    SaleDb invoice,
    List<SaleItemDb> rows,
  ) {
    final gross = rows.fold<int>(0, (s, r) => s + millimes(r.subtotal));
    final net = rows.fold<int>(0, (s, r) => s + millimes(r.total));
    final lineTax = rows.fold<int>(0, (s, r) => s + millimes(r.taxAmount));
    final tax =
        millimes(invoice.taxAmount) +
        (net == millimes(invoice.subtotal) &&
                (gross != net || millimes(invoice.taxAmount) == 0)
            ? lineTax
            : 0);
    final total = millimes(invoice.total);
    if (tax > total || total - tax > gross) {
      throw StateError('راجع الضريبة وخصم الفاتورة');
    }
    if (net == total && tax == lineTax) {
      return {
        for (final r in rows)
          r.id: (
            total: millimes(r.total),
            tax: millimes(r.taxAmount),
            discount: millimes(r.discountAmount),
          ),
      };
    }
    final result = <int, ({int total, int tax, int discount})>{};
    var cumulative = 0;
    var allocatedBase = 0;
    var allocatedTax = 0;
    for (final r in (rows.toList()..sort((a, b) => a.id.compareTo(b.id)))) {
      final price = millimes(r.subtotal);
      cumulative += price;
      final nextBase = proportionalUnits(total - tax, cumulative, gross);
      final nextTax = proportionalUnits(tax, cumulative, gross);
      final base = nextBase - allocatedBase;
      final partTax = nextTax - allocatedTax;
      result[r.id] = (
        total: base + partTax,
        tax: partTax,
        discount: price - base,
      );
      allocatedBase = nextBase;
      allocatedTax = nextTax;
    }
    return result;
  }

  // =========================================
  // 1. Insert Sale
  // =========================================

  Future<int> insertSale(SalesCompanion sale) async {
    await _requireLicense();
    if (!sale.status.present || sale.status.value != 'draft') {
      throw StateError('استخدم createSaleWithItems لترحيل الفاتورة');
    }
    return into(sales).insert(sale);
  }

  // =========================================
  // 2. Create Sale With Items
  // =========================================

  Future<int> createSaleWithItems({
    required SalesCompanion sale,
    required List<SaleItemsCompanion> items,
    int? shiftId,
    int appliedBalance = 0,
    List<PostingLine> journal = const [],
  }) async {
    if (items.isEmpty) {
      throw ArgumentError('لا يمكن إنشاء فاتورة بدون منتجات');
    }

    return transaction(() async {
      await _requireLicense();
      final saleId = await into(sales).insert(sale);

      for (final item in items) {
        await into(saleItems).insert(item.copyWith(saleId: Value(saleId)));
      }

      final db = attachedDatabase;
      final invoice = (await getSaleById(saleId))!;
      final completed = invoice.status == 'completed';
      if (!completed && invoice.status != 'draft') {
        throw ArgumentError('حالة فاتورة جديدة غير صحيحة');
      }
      // Recheck inside the posting transaction, including credit and card sales.
      CashierShiftDb? shift;
      if (completed && shiftId != null) {
        final current =
            await (db.select(
                  db.cashierShifts,
                )..where((s) => s.status.equals('open') & s.id.equals(shiftId)))
                .getSingleOrNull();
        if (current == null) throw StateError('حدد وردية مفتوحة');
        final register =
            await (db.select(db.cashRegisters)..where(
                  (r) =>
                      r.id.equals(current.registerId) &
                      r.terminalId.equals(current.terminalId) &
                      r.storeId.equals(invoice.storeId) &
                      r.isActive.equals(true),
                ))
                .getSingleOrNull();
        final terminal =
            await (db.select(db.posTerminals)..where(
                  (t) =>
                      t.id.equals(current.terminalId) &
                      t.storeId.equals(invoice.storeId) &
                      t.isActive.equals(true),
                ))
                .getSingleOrNull();
        final store =
            await (db.select(db.stores)..where(
                  (t) => t.id.equals(invoice.storeId) & t.isActive.equals(true),
                ))
                .getSingleOrNull();
        if (register == null || terminal == null || store == null) {
          throw StateError('راجع مخزن الوردية والجهاز والصندوق');
        }
        shift = current;
      }
      final total = millimes(invoice.total);
      final paid = millimes(invoice.paidAmount);
      final due = millimes(invoice.remainingAmount);
      if (invoice.invoiceNumber.trim().isEmpty ||
          millimes(invoice.discountAmount) > millimes(invoice.subtotal) ||
          millimes(invoice.subtotal) -
                  millimes(invoice.discountAmount) +
                  millimes(invoice.taxAmount) !=
              total ||
          (completed &&
              (paid + due != total ||
                  (due > 0 && invoice.customerId == null)))) {
        throw ArgumentError('راجع إجمالي الفاتورة والدفعات والعميل');
      }
      if (appliedBalance < 0 ||
          appliedBalance > paid ||
          (appliedBalance > 0 &&
              (!completed ||
                  invoice.customerId == null ||
                  journal.isNotEmpty))) {
        throw StateError('رصيد مستخدم غير صالح');
      }
      final received = paid - appliedBalance;
      final debit = due + appliedBalance;
      if (completed && invoice.customerId != null) {
        final customer = await (db.select(
          db.customers,
        )..where((c) => c.id.equals(invoice.customerId!))).getSingle();
        if (!customer.isActive) throw StateError('حساب العميل غير نشط');
        final before = (customer.currentBalance * 1000).round();
        if (appliedBalance > 0 && appliedBalance > -before) {
          throw StateError('تغيّر رصيد العميل. راجع الحساب');
        }
        if (due > 0 &&
            before + debit > 0 &&
            (!customer.allowCredit ||
                before + debit > millimes(customer.creditLimit))) {
          throw StateError('البيع الآجل غير مسموح أو تم تجاوز سقف الدين');
        }
      }
      final rows = await (select(
        saleItems,
      )..where((t) => t.saleId.equals(saleId))).get();
      final gross = rows.fold<int>(
        0,
        (sum, row) => sum + millimes(row.subtotal),
      );
      final net = rows.fold<int>(0, (sum, row) => sum + millimes(row.total));
      if (completed &&
          gross != millimes(invoice.subtotal) &&
          net != millimes(invoice.subtotal)) {
        throw ArgumentError('مجموع البنود لا يطابق الفاتورة');
      }
      var cost = 0;
      for (final row in rows) {
        if (!row.quantity.isFinite ||
            row.quantity <= 0 ||
            !row.conversionFactor.isFinite ||
            row.conversionFactor <= 0 ||
            !row.unitPrice.isFinite ||
            row.unitPrice < 0 ||
            (millimes(row.unitPrice) * row.quantity).round() !=
                millimes(row.subtotal) ||
            !row.costPrice.isFinite ||
            row.costPrice < 0 ||
            millimes(row.discountAmount) > millimes(row.subtotal) ||
            millimes(row.subtotal) -
                    millimes(row.discountAmount) +
                    millimes(row.taxAmount) !=
                millimes(row.total)) {
          throw ArgumentError('قيمة أو كمية بند غير صحيحة');
        }
        if (completed) {
          final movementId = await db.stockMovementsDao
              .recordMovementInTransaction(
                storeId: invoice.storeId,
                productId: row.productId,
                productUnitId: row.productUnitId,
                movementNumber: 'SALE-$saleId-${row.id}',
                movementType: 'sale',
                referenceType: 'sale',
                referenceId: saleId,
                enteredQuantity: row.quantity,
                conversionFactor: row.conversionFactor,
                unitName: row.unitName,
                movementDate: invoice.saleDate,
              );
          final movement = (await db.stockMovementsDao.getMovementById(
            movementId,
          ))!;
          cost += inventoryMillimes(movement.totalCost);
          await (update(saleItems)..where((i) => i.id.equals(row.id))).write(
            SaleItemsCompanion(
              baseQuantity: Value(movement.quantity),
              costPrice: Value(movement.unitCost * row.conversionFactor),
            ),
          );
        }
      }
      // Insert the balance portion before recalculating the combined payment.
      if (appliedBalance > 0) {
        await db
            .into(db.salePayments)
            .insert(
              SalePaymentsCompanion.insert(
                saleId: saleId,
                paymentMethod: 'customer_balance',
                amount: Value(appliedBalance / 1000),
                transactionId: Value('BALANCE-$saleId'),
                paidAt: Value(invoice.saleDate),
                status: const Value('completed'),
              ),
            );
      }
      if (completed && received > 0) {
        await db.salePaymentsDao.insertPayment(
          SalePaymentsCompanion.insert(
            saleId: saleId,
            paymentMethod: invoice.paymentMethod,
            amount: Value(received / 1000),
            transactionId: Value('SALE-$saleId'),
            paidAt: Value(invoice.saleDate),
          ),
        );
        if (invoice.paymentMethod == 'cash') {
          if (shift == null) throw StateError('حدد وردية مفتوحة');
          await db.cashMovementsDao.insertMovement(
            CashMovementsCompanion.insert(
              shiftId: shift.id,
              registerId: shift.registerId,
              movementNumber: 'SALE-$saleId',
              movementType: 'sale',
              amount: received / 1000,
              reason: invoice.invoiceNumber,
              referenceType: const Value('sale'),
              referenceId: Value(saleId),
              movementDate: Value(invoice.saleDate),
            ),
          );
        }
      }
      int? entryId;
      if (completed && journal.isEmpty) {
        final tax = allocatedLines(
          invoice,
          rows,
        ).values.fold<int>(0, (sum, line) => sum + line.tax);
        entryId = await db.journalEntriesDao.postTrade(
          number: 'SALE-$saleId',
          source: 'sale',
          sourceId: saleId,
          description: invoice.invoiceNumber,
          date: invoice.saleDate,
          amounts: {
            if (received > 0)
              TradeAccount.payment(invoice.paymentMethod): received,
            TradeAccount.customers: debit,
            TradeAccount.sales: -(total - tax),
            TradeAccount.tax: -tax,
            TradeAccount.cost: cost,
            TradeAccount.inventory: -cost,
          },
        );
      }
      if (completed && journal.isNotEmpty) {
        final sum = checkJournal(journal);
        entryId = await db
            .into(db.journalEntries)
            .insert(
              JournalEntriesCompanion.insert(
                entryNumber: 'SALE-$saleId',
                entryDate: invoice.saleDate,
                description: invoice.invoiceNumber,
                sourceType: const Value('sale'),
                sourceId: Value(saleId),
                status: const Value('posted'),
                totalDebit: Value(sum),
                totalCredit: Value(sum),
                postedAt: Value(DateTime.now().toUtc()),
              ),
            );
        var number = 0;
        for (final line in journal) {
          final account =
              await (db.select(db.accounts)..where(
                    (a) =>
                        a.id.equals(line.accountId) &
                        a.isActive.equals(true) &
                        a.allowPosting.equals(true) &
                        a.isGroup.equals(false),
                  ))
                  .getSingleOrNull();
          if (account == null) throw StateError('الحساب غير متاح للترحيل');
          await db
              .into(db.journalEntryLines)
              .insert(
                JournalEntryLinesCompanion.insert(
                  journalEntryId: entryId,
                  accountId: line.accountId,
                  lineNumber: Value(++number),
                  debitAmount: Value(line.debit),
                  creditAmount: Value(line.credit),
                ),
              );
        }
      }
      if (completed && debit > 0) {
        final customerId = invoice.customerId!;
        await db.customerTransactionsDao.insertTransaction(
          CustomerTransactionsCompanion.insert(
            transactionNumber: 'SALE-$saleId',
            customerId: customerId,
            transactionType: 'sale_invoice',
            sourceType: const Value('sale'),
            sourceId: Value(saleId),
            debitAmount: Value(debit),
            journalEntryId: Value(entryId),
            transactionDate: invoice.saleDate,
          ),
        );
        final customer = await (db.select(
          db.customers,
        )..where((c) => c.id.equals(customerId))).getSingle();
        final balance = (customer.currentBalance * 1000).round() + debit;
        await (db.update(db.customers)..where((c) => c.id.equals(customerId)))
            .write(CustomersCompanion(currentBalance: Value(balance / 1000)));
      }
      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              action: completed ? 'sale.completed' : 'sale.draft',
              entityType: 'sale',
              entityId: Value('$saleId'),
              entityDisplayName: Value(invoice.invoiceNumber),
            ),
          );
      await _requireLicense();
      return saleId;
    });
  }

  // =========================================
  // 3. Update Sale
  // =========================================

  Future<bool> updateSale(int saleId, SalesCompanion sale) async {
    if ((sale.status.present && sale.status.value != 'draft') ||
        (sale.id.present && sale.id.value != saleId)) {
      throw StateError('لا يمكن تغيير حالة المسودة أو معرّفها مباشرة');
    }
    final rows =
        await (update(sales)..where(
              (tbl) => tbl.id.equals(saleId) & tbl.status.equals('draft'),
            ))
            .write(sale.copyWith(updatedAt: Value(DateTime.now())));

    return rows > 0;
  }

  // =========================================
  // 4. Get Sale By ID
  // =========================================

  Future<SaleDb?> getSaleById(int saleId) {
    return (select(
      sales,
    )..where((tbl) => tbl.id.equals(saleId))).getSingleOrNull();
  }

  // =========================================
  // 5. Get Sale By Invoice Number
  // =========================================

  Future<SaleDb?> getSaleByInvoiceNumber(String invoiceNumber) {
    return (select(sales)
          ..where((tbl) => tbl.invoiceNumber.equals(invoiceNumber)))
        .getSingleOrNull();
  }

  // =========================================
  // 6. Get All Sales
  // =========================================

  Future<List<SaleDb>> getAllSales({int? limit, int? offset}) {
    final query = select(sales)
      ..orderBy([
        (tbl) => OrderingTerm.desc(tbl.saleDate),
        (tbl) => OrderingTerm.desc(tbl.id),
      ]);

    if (limit != null) {
      query.limit(limit, offset: offset ?? 0);
    }

    return query.get();
  }

  // =========================================
  // 7. Watch All Sales
  // =========================================

  Stream<List<SaleDb>> watchAllSales({int? limit}) {
    final query = select(sales)
      ..orderBy([
        (t) => OrderingTerm.desc(t.saleDate),
        (t) => OrderingTerm.desc(t.id),
      ]);
    if (limit != null) query.limit(limit);
    return query.watch();
  }

  // =========================================
  // 8. Get Sales By Customer
  // =========================================

  Future<List<SaleDb>> getSalesByCustomer(int customerId) {
    return (select(sales)
          ..where((tbl) => tbl.customerId.equals(customerId))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.saleDate)]))
        .get();
  }

  // =========================================
  // 9. Watch Sales By Customer
  // =========================================

  Stream<List<SaleDb>> watchSalesByCustomer(int customerId) {
    return (select(sales)
          ..where((tbl) => tbl.customerId.equals(customerId))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.saleDate)]))
        .watch();
  }

  // =========================================
  // 10. Get Sales By Store
  // =========================================

  Future<List<SaleDb>> getSalesByStore(int storeId) {
    return (select(sales)
          ..where((tbl) => tbl.storeId.equals(storeId))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.saleDate)]))
        .get();
  }

  // =========================================
  // 11. Search Sales
  // =========================================

  Future<List<SaleDb>> searchSales(String keyword) {
    final value = keyword.trim();

    if (value.isEmpty) {
      return getAllSales();
    }

    return (select(sales)
          ..where((tbl) => tbl.invoiceNumber.contains(value))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.saleDate)]))
        .get();
  }

  // =========================================
  // 12. Get Sales Between Dates
  // =========================================

  Future<List<SaleDb>> getSalesBetweenDates({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return (select(sales)
          ..where(
            (tbl) =>
                tbl.saleDate.isBiggerOrEqualValue(startDate) &
                tbl.saleDate.isSmallerOrEqualValue(endDate),
          )
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.saleDate)]))
        .get();
  }

  // =========================================
  // 13. Update Sale Status
  // =========================================

  Future<bool> updateSaleStatus({
    required int saleId,
    required String status,
  }) async {
    if (status == 'cancelled') {
      return cancelSale(saleId: saleId, reason: 'إلغاء المسودة');
    }
    if (status != 'returned' && status != 'partially_returned') {
      throw StateError('تغيير الحالة يتطلب عملية ترحيل');
    }
    final rows =
        await (update(sales)..where(
              (tbl) =>
                  tbl.id.equals(saleId) &
                  tbl.status.isIn(['completed', 'partially_returned']),
            ))
            .write(
              SalesCompanion(
                status: Value(status),
                updatedAt: Value(DateTime.now()),
              ),
            );

    return rows > 0;
  }

  // =========================================
  // 14. Cancel Sale
  // =========================================

  Future<bool> cancelSale({required int saleId, required String reason}) async {
    return transaction(() async {
      final sale = await getSaleById(saleId);

      if (sale == null) return false;

      if (sale.status == 'cancelled') return false;
      if (sale.status == 'completed') {
        throw StateError('استخدم مرتجعاً لعكس الفاتورة المرحلة');
      }

      if (sale.status == 'returned' || sale.status == 'partially_returned') {
        throw StateError('لا يمكن إلغاء فاتورة مسترجعة');
      }

      final rows = await (update(sales)..where((tbl) => tbl.id.equals(saleId)))
          .write(
            SalesCompanion(
              status: const Value('cancelled'),
              cancellationReason: Value(reason),
              updatedAt: Value(DateTime.now()),
            ),
          );

      return rows > 0;
    });
  }

  // =========================================
  // 15. Delete Sale
  // =========================================
  // Use only for draft invoices.
  // Do not delete completed sales.

  Future<bool> deleteDraftSale(int saleId) async {
    return transaction(() async {
      final sale = await getSaleById(saleId);

      if (sale == null || sale.status != 'draft') {
        return false;
      }

      final rows = await (delete(
        sales,
      )..where((tbl) => tbl.id.equals(saleId))).go();

      return rows > 0;
    });
  }

  // =========================================
  // 16. Count Sales
  // =========================================

  Future<int> getSalesCount() async {
    final count = sales.id.count();

    final query = selectOnly(sales)..addColumns([count]);

    final row = await query.getSingle();

    return row.read(count) ?? 0;
  }
}
