import '../../../utils/return_plan.dart';
import '../../../utils/sale_posting.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';
import '../../tables/returns/return_items_table.dart';
import '../../tables/returns/returns_table.dart';

part 'returns_dao.g.dart';

@DriftAccessor(tables: [Returns, ReturnItems])
@lazySingleton
class ReturnsDao extends DatabaseAccessor<AppDatabase> with _$ReturnsDaoMixin {
  ReturnsDao(super.db);

  // =====================================================
  // 1. Create Return
  // =====================================================

  Future<int> createReturn({
    required String returnNumber,
    required int saleId,
    int? customerId,
    String returnType = 'partial',
    String refundStatus = 'pending',
    String? reason,
    String? notes,
    int? createdBy,
  }) async {
    return into(returns).insert(
      ReturnsCompanion.insert(
        returnNumber: returnNumber,
        saleId: saleId,
        customerId: Value(customerId),
        returnType: Value(returnType),
        status: const Value('draft'),
        refundStatus: Value(refundStatus),
        reason: Value(reason),
        notes: Value(notes),
        createdBy: Value(createdBy),
      ),
    );
  }

  // =====================================================
  // 2. Get All Returns
  // =====================================================

  Future<List<ReturnDb>> getAllReturns() {
    return (select(
      returns,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
  }

  // =====================================================
  // 3. Watch All Returns
  // =====================================================

  Stream<List<ReturnDb>> watchAllReturns() {
    return (select(
      returns,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
  }

  // =====================================================
  // 4. Get Return By ID
  // =====================================================

  Future<ReturnDb?> getReturnById(int id) {
    return (select(returns)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  // =====================================================
  // 5. Watch Return By ID
  // =====================================================

  Stream<ReturnDb?> watchReturnById(int id) {
    return (select(returns)..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  // =====================================================
  // 6. Get Returns By Sale ID
  // =====================================================

  Future<List<ReturnDb>> getReturnsBySaleId(int saleId) {
    return (select(returns)
          ..where((t) => t.saleId.equals(saleId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  // =====================================================
  // 7. Watch Returns By Sale ID
  // =====================================================

  Stream<List<ReturnDb>> watchReturnsBySaleId(int saleId) {
    return (select(returns)
          ..where((t) => t.saleId.equals(saleId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  // =====================================================
  // 8. Get Returns By Status
  // =====================================================

  Future<List<ReturnDb>> getReturnsByStatus(String status) {
    return (select(returns)
          ..where((t) => t.status.equals(status))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  // =====================================================
  // 9. Get Return Items
  // =====================================================

  Future<List<ReturnItemDb>> getReturnItems(int returnId) {
    return (select(
      returnItems,
    )..where((t) => t.returnId.equals(returnId))).get();
  }

  // =====================================================
  // 10. Calculate Return Totals
  // =====================================================

  Future<void> recalculateReturn(int returnId) async {
    await transaction(() async {
      final returnData = await getReturnById(returnId);

      if (returnData == null) {
        throw StateError('Return not found.');
      }

      if (returnData.status != 'draft') {
        throw StateError('Only draft returns can be recalculated.');
      }

      final items = await getReturnItems(returnId);

      final subtotal = items.fold<double>(
        0,
        (sum, item) => sum + item.subtotal,
      );

      final discount = items.fold<double>(
        0,
        (sum, item) => sum + item.discountAmount,
      );

      final tax = items.fold<double>(0, (sum, item) => sum + item.taxAmount);

      final total = items.fold<double>(
        0,
        (sum, item) => sum + item.totalAmount,
      );

      await (update(returns)..where((t) => t.id.equals(returnId))).write(
        ReturnsCompanion(
          subtotal: Value(subtotal),
          discountAmount: Value(discount),
          taxAmount: Value(tax),
          totalAmount: Value(total),
          remainingRefundAmount: Value(total),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  // =====================================================
  // 11. Confirm Return
  // =====================================================

  Future<void> confirmReturn({
    required int returnId,
    required int confirmedBy,
  }) async {
    await transaction(() async {
      final returnData = await getReturnById(returnId);

      if (returnData == null) {
        throw StateError('Return not found.');
      }

      if (returnData.status != 'draft') {
        throw StateError('Only draft returns can be confirmed.');
      }

      final items = await getReturnItems(returnId);

      if (items.isEmpty) {
        throw StateError('Cannot confirm an empty return.');
      }

      if (confirmedBy < 1) throw StateError('حدد معرّف الموظف');
      final db = attachedDatabase;
      final sale = await db.salesDao.getSaleById(returnData.saleId);
      if (sale == null ||
          !{'completed', 'partially_returned'}.contains(sale.status) ||
          (returnData.customerId != null &&
              returnData.customerId != sale.customerId)) {
        throw StateError('الفاتورة أو العميل غير صالح للإرجاع');
      }
      final sold = await db.saleItemsDao.getItemsBySaleId(sale.id);
      final limits = db.salesDao.allocatedLines(sale, sold);
      final byId = {for (final line in sold) line.id: line};
      final quantities = <int, double>{};
      final amounts = <int, int>{};
      final taxes = <int, int>{};
      final previous =
          await (select(returnItems).join([
                innerJoin(returns, returns.id.equalsExp(returnItems.returnId)),
              ])..where(
                returns.saleId.equals(sale.id) &
                    returns.status.equals('confirmed'),
              ))
              .get();
      for (final row in previous) {
        final item = row.readTable(returnItems);
        final id = item.saleItemId;
        quantities[id] = (quantities[id] ?? 0.0) + item.baseQuantity;
        amounts[id] = (amounts[id] ?? 0) + millimes(item.totalAmount);
        taxes[id] = (taxes[id] ?? 0) + millimes(item.taxAmount);
      }
      var subtotalUnits = 0;
      var discountUnits = 0;
      var taxUnits = 0;
      var totalUnits = 0;
      for (final item in items) {
        final line = byId[item.saleItemId];
        if (line == null ||
            line.productId != item.productId ||
            line.productUnitId != item.productUnitId ||
            (line.conversionFactor - item.conversionFactor).abs() > 0.000001 ||
            !item.quantity.isFinite ||
            item.quantity <= 0 ||
            !item.baseQuantity.isFinite ||
            item.baseQuantity <= 0 ||
            (item.quantity * line.conversionFactor - item.baseQuantity).abs() >
                0.000001 ||
            item.addedToStock) {
          throw StateError('راجع المنتج والكمية والوحدة في الفاتورة الأصلية');
        }
        final id = line.id;
        final qty = (quantities[id] ?? 0.0) + item.baseQuantity;
        final value = millimes(item.totalAmount);
        final amount = (amounts[id] ?? 0) + value;
        final soldBase = line.quantity * line.conversionFactor;
        final limit = limits[id]!;
        final taxToDate = (taxes[id] ?? 0) + millimes(item.taxAmount);
        if (qty - soldBase > 0.000001 ||
            amount > allocatedMillimes(limit.total, qty, soldBase) ||
            taxToDate > allocatedMillimes(limit.tax, qty, soldBase)) {
          throw StateError('تجاوزت الكمية أو القيمة المتاح إرجاعه من البند');
        }
        quantities[id] = qty;
        amounts[id] = amount;
        taxes[id] = taxToDate;
        final base = millimes(item.subtotal);
        final discount = millimes(item.discountAmount);
        final tax = millimes(item.taxAmount);
        if (base - discount + tax != value ||
            discount > base ||
            millimes(item.unitPrice * item.quantity) != base ||
            item.unitPrice > line.unitPrice + 0.000001) {
          throw StateError('راجع مبالغ بند الإرجاع');
        }
        subtotalUnits += base;
        discountUnits += discount;
        taxUnits += tax;
        totalUnits += value;
      }
      if (amounts.values.fold<int>(0, (sum, amount) => sum + amount) >
          millimes(sale.total)) {
        throw StateError('مجموع المرتجعات يتجاوز الفاتورة');
      }
      final full = sold.every(
        (line) =>
            ((quantities[line.id] ?? 0.0) -
                    line.quantity * line.conversionFactor)
                .abs() <=
            0.000001,
      );
      if (returnData.returnType == 'full' && !full) {
        throw StateError('الكميات لا تغطي كامل الفاتورة');
      }
      final subtotal = subtotalUnits / 1000;
      final discount = discountUnits / 1000;
      final tax = taxUnits / 1000;
      final total = totalUnits / 1000;

      if (total <= 0 && returnData.refundStatus != 'not_applicable') {
        throw StateError('Invalid return total.');
      }

      final restoredQuantities = Map<int, double>.of(quantities);
      var restoredCost = 0;
      for (final item in items) {
        if (item.inventoryDisposition != 'restock') continue;
        final line = byId[item.saleItemId]!;
        final original = await db.stockMovementsDao.getMovementByNumber(
          'SALE-${sale.id}-${line.id}',
        );
        if (original != null &&
            (original.productId != line.productId ||
                original.storeId != sale.storeId ||
                original.movementType != 'sale')) {
          throw StateError('حركة البيع لا تطابق بند المرتجع');
        }
        final unitCost = original == null
            ? line.costPrice
            : original.unitCost * line.conversionFactor;
        final soldCost = inventoryMillimes(
          original?.totalCost ?? unitCost * line.quantity,
        );
        final after = restoredQuantities[line.id]!;
        final before = after - item.baseQuantity;
        final soldBase = line.quantity * line.conversionFactor;
        restoredCost +=
            allocatedMillimes(soldCost, after, soldBase) -
            allocatedMillimes(
              soldCost,
              before.abs() < 0.0000001 ? 0 : before,
              soldBase,
            );
        restoredQuantities[line.id] = before;
        await db.stockMovementsDao.recordMovementInTransaction(
          storeId: sale.storeId,
          productId: line.productId,
          productUnitId: line.productUnitId,
          movementType: 'return',
          movementNumber: 'RETURN-$returnId-${item.id}',
          unitCost: unitCost,
          referenceType: 'return',
          referenceId: returnId,
          enteredQuantity: item.quantity,
          conversionFactor: line.conversionFactor,
          unitName: line.unitName,
          createdBy: confirmedBy,
        );
        await (update(
          returnItems,
        )..where((row) => row.id.equals(item.id))).write(
          ReturnItemsCompanion(
            addedToStock: const Value(true),
            updatedAt: Value(DateTime.now().toUtc()),
          ),
        );
      }
      final due = millimes(sale.remainingAmount);
      final offset = due < totalUnits ? due : totalUnits;
      final refund = totalUnits - offset;
      final now = DateTime.now().toUtc();
      if (returnData.refundStatus == 'not_applicable' && refund > 0) {
        throw StateError('حدد طريقة معالجة المبلغ المستحق للعميل');
      }
      final entry = await db.journalEntriesDao.postTrade(
        number: 'RETURN-$returnId',
        source: 'return',
        sourceId: returnId,
        description: returnData.returnNumber,
        date: now,
        amounts: {
          TradeAccount.sales: totalUnits - taxUnits,
          TradeAccount.tax: taxUnits,
          TradeAccount.customers: -offset,
          TradeAccount.refunds: -refund,
          TradeAccount.inventory: restoredCost,
          TradeAccount.cost: -restoredCost,
        },
      );
      if (offset > 0) {
        final customerId = sale.customerId;
        if (customerId == null) throw StateError('الفاتورة الآجلة بلا عميل');
        await db.customerTransactionsDao.insertTransaction(
          CustomerTransactionsCompanion.insert(
            transactionNumber: 'RETURN-$returnId',
            customerId: customerId,
            transactionType: 'sales_return',
            sourceType: const Value('return'),
            sourceId: Value(returnId),
            creditAmount: Value(offset),
            journalEntryId: Value(entry),
            transactionDate: now,
          ),
        );
        final customer = await (db.select(
          db.customers,
        )..where((c) => c.id.equals(customerId))).getSingle();
        final balance = (customer.currentBalance * 1000).round() - offset;
        await (db.update(db.customers)..where((c) => c.id.equals(customerId)))
            .write(CustomersCompanion(currentBalance: Value(balance / 1000)));
        await (db.update(db.sales)..where((s) => s.id.equals(sale.id))).write(
          SalesCompanion(remainingAmount: Value((due - offset) / 1000)),
        );
      }
      final changed = await db.salesDao.updateSaleStatus(
        saleId: sale.id,
        status: full ? 'returned' : 'partially_returned',
      );
      if (!changed) throw StateError('تعذر تغيير حالة الفاتورة');
      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              action: 'return.confirmed',
              entityType: 'return',
              entityId: Value('$returnId'),
              entityDisplayName: Value(returnData.returnNumber),
              userId: Value('$confirmedBy'),
            ),
          );
      await (update(returns)..where((t) => t.id.equals(returnId))).write(
        ReturnsCompanion(
          subtotal: Value(subtotal),
          discountAmount: Value(discount),
          taxAmount: Value(tax),
          totalAmount: Value(total),
          remainingRefundAmount: Value(refund / 1000),
          refundStatus: Value(refund == 0 ? 'not_applicable' : 'pending'),
          status: const Value('confirmed'),
          confirmedBy: Value(confirmedBy),
          confirmedAt: Value(DateTime.now()),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  // =====================================================
  // 12. Cancel Draft Return
  // =====================================================

  Future<void> cancelReturn({
    required int returnId,
    required int cancelledBy,
  }) async {
    await transaction(() async {
      final returnData = await getReturnById(returnId);

      if (returnData == null) {
        throw StateError('Return not found.');
      }

      if (returnData.status != 'draft') {
        throw StateError(
          'Only draft returns can be cancelled. '
          'Confirmed returns require a reversal operation.',
        );
      }

      await (update(returns)..where((t) => t.id.equals(returnId))).write(
        ReturnsCompanion(
          status: const Value('cancelled'),
          cancelledBy: Value(cancelledBy),
          cancelledAt: Value(DateTime.now()),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  // =====================================================
  // 13. Delete Draft Return
  // =====================================================

  Future<int> deleteDraftReturn(int returnId) async {
    return transaction(() async {
      final returnData = await getReturnById(returnId);

      if (returnData == null) {
        return 0;
      }

      if (returnData.status != 'draft') {
        throw StateError('Only draft returns can be deleted.');
      }

      // ReturnItems are deleted by cascade.
      return (delete(returns)..where((t) => t.id.equals(returnId))).go();
    });
  }

  // =====================================================
  // 14. Update Return Notes
  // =====================================================

  Future<bool> updateReturnNotes({
    required int returnId,
    String? reason,
    String? notes,
  }) async {
    final returnData = await getReturnById(returnId);

    if (returnData == null || returnData.status != 'draft') {
      return false;
    }

    await (update(returns)..where((t) => t.id.equals(returnId))).write(
      ReturnsCompanion(
        reason: Value(reason),
        notes: Value(notes),
        updatedAt: Value(DateTime.now()),
      ),
    );

    return true;
  }

  // =====================================================
  // 15. Refund Amount
  // =====================================================

  Future<void> recordRefund({
    required int returnId,
    required double amount,
    required String operationKey,
    required String method,
    required int? shiftId,
    required int expectedRefundedMillimes,
  }) => transaction(() async {
    final db = attachedDatabase;
    final key = operationKey.trim();
    final units = millimes(amount);
    if (units <= 0 ||
        key.isEmpty ||
        key.length > 100 ||
        !{'cash', 'card', 'bank_transfer'}.contains(method) ||
        (method == 'cash') != (shiftId != null)) {
      throw StateError('راجع مبلغ الاسترداد والطريقة والمرجع والوردية');
    }
    final prior = await (db.select(
      db.refundRecords,
    )..where((t) => t.operationKey.equals(key))).getSingleOrNull();
    if (prior != null) {
      if (prior.returnId == returnId &&
          prior.amountMillimes == units &&
          prior.method == method &&
          prior.shiftId == shiftId) {
        return;
      }
      throw StateError('المرجع مرتبط باسترداد آخر');
    }
    final data = await getReturnById(returnId);
    if (data == null ||
        data.status != 'confirmed' ||
        !{'pending', 'partially_refunded'}.contains(data.refundStatus)) {
      throw StateError('المرتجع غير متاح للاسترداد');
    }
    final previous = millimes(data.refundedAmount);
    final remaining = millimes(data.remainingRefundAmount) - units;
    if (previous != expectedRefundedMillimes || remaining < 0) {
      throw StateError('تغير الرصيد أو تجاوز المبلغ المتبقي. حدّث الصفحة');
    }
    final sale = await db.salesDao.getSaleById(data.saleId);
    if (sale == null) throw StateError('تعذر العثور على الفاتورة');
    final related = await getReturnsBySaleId(sale.id);
    final paidBack = related.fold<int>(
      0,
      (sum, row) => sum + millimes(row.refundedAmount),
    );
    if (paidBack + units > millimes(sale.paidAmount)) {
      throw StateError('الاسترداد يتجاوز المدفوع. راجع ذمة العميل');
    }
    final id = await db
        .into(db.refundRecords)
        .insert(
          RefundRecordsCompanion.insert(
            returnId: returnId,
            operationKey: key,
            amountMillimes: units,
            method: method,
            shiftId: Value(shiftId),
          ),
        );
    if (shiftId != null) {
      final shift =
          await (db.select(db.cashierShifts)
                ..where((s) => s.id.equals(shiftId) & s.status.equals('open')))
              .getSingleOrNull();
      if (shift == null) throw StateError('الوردية غير مفتوحة');
      final register =
          await (db.select(db.cashRegisters)..where(
                (t) =>
                    t.id.equals(shift.registerId) &
                    t.storeId.equals(sale.storeId) &
                    t.isActive.equals(true),
              ))
              .getSingleOrNull();
      if (register == null) throw StateError('الصندوق لا يتبع مخزن البيع');
      await db.cashMovementsDao.insertMovement(
        CashMovementsCompanion.insert(
          shiftId: shiftId,
          registerId: register.id,
          movementNumber: 'REFUND-$id',
          movementType: 'refund',
          amount: units / 1000,
          reason: data.returnNumber,
          referenceType: const Value('refund'),
          referenceId: Value(id),
        ),
      );
    }
    final now = DateTime.now().toUtc();
    await db.journalEntriesDao.postTrade(
      number: 'REFUND-$id',
      source: 'return',
      sourceId: returnId,
      description: data.returnNumber,
      date: now,
      amounts: {
        TradeAccount.refunds: units,
        TradeAccount.payment(method): -units,
      },
    );
    await (update(returns)..where((t) => t.id.equals(returnId))).write(
      ReturnsCompanion(
        refundedAmount: Value((previous + units) / 1000),
        remainingRefundAmount: Value(remaining / 1000),
        refundMethod: Value(
          data.refundMethod == null || data.refundMethod == method
              ? method
              : 'other',
        ),
        refundStatus: Value(remaining == 0 ? 'refunded' : 'partially_refunded'),
        refundedAt: Value(remaining == 0 ? now : data.refundedAt),
        updatedAt: Value(now),
      ),
    );
    await db.auditLogsDao.logAction(
      action: 'refund.recorded',
      entityType: 'return',
      entityId: '$returnId',
      metadata: {'record': id, 'millimes': units, 'method': method},
    );
  });

  Future<int> getReturnsCount() async {
    final count = countAll();

    final query = selectOnly(returns)..addColumns([count]);

    return await query.map((row) => row.read(count)).getSingle() ?? 0;
  }

  Future<double> getTotalReturnedAmount() async {
    final result = await (select(
      returns,
    )..where((t) => t.status.equals('confirmed'))).get();

    return result.fold<double>(0, (sum, item) => sum + item.totalAmount);
  }

  // =====================================================
  // 17. Search By Return Number
  // =====================================================

  Future<ReturnDb?> getByReturnNumber(String number) {
    return (select(
      returns,
    )..where((t) => t.returnNumber.equals(number))).getSingleOrNull();
  }

  Future<List<InvoiceOption>> recentInvoices() async {
    final db = attachedDatabase;
    final rows =
        await (db.select(db.sales)
              ..where((s) => s.status.isIn(['completed', 'partially_returned']))
              ..orderBy([(s) => OrderingTerm.desc(s.id)])
              ..limit(20))
            .get();
    return [
      for (final s in rows) (number: s.invoiceNumber, total: millimes(s.total)),
    ];
  }

  Future<ReturnPlan> previewInvoice(String invoice) =>
      transaction(() async => (await _snapshot(invoice)).plan);

  Future<({SaleDb sale, List<SaleItemDb> items, ReturnPlan plan})> _snapshot(
    String invoice,
  ) async {
    final db = attachedDatabase;
    final sale = await db.salesDao.getSaleByInvoiceNumber(invoice.trim());
    if (sale == null ||
        !{'completed', 'partially_returned'}.contains(sale.status)) {
      throw StateError(
        'راجع رقم الفاتورة. يلزم بيع مكتمل له بنود متاحة للإرجاع',
      );
    }
    final earlier = await getReturnsBySaleId(sale.id);
    if (earlier.any((r) => r.status == 'draft')) {
      throw StateError('توجد مسودة لهذه الفاتورة، راجعها في تبويب مسودة');
    }
    final base = <int, double>{};
    final paid = <int, int>{};
    final tax = <int, int>{};
    for (final row in earlier.where((r) => r.status == 'confirmed')) {
      for (final item in await getReturnItems(row.id)) {
        final id = item.saleItemId;
        base[id] = (base[id] ?? 0.0) + item.baseQuantity;
        paid[id] = (paid[id] ?? 0) + millimes(item.totalAmount);
        tax[id] = (tax[id] ?? 0) + millimes(item.taxAmount);
      }
    }
    final items = await db.saleItemsDao.getItemsBySaleId(sale.id);
    final amounts = db.salesDao.allocatedLines(sale, items);
    final plans = <ReturnLinePlan>[];
    for (final line in items) {
      final product = await (db.select(
        db.products,
      )..where((p) => p.id.equals(line.productId))).getSingle();
      final id = line.id;
      final plan = ReturnLinePlan(
        id: id,
        name: line.productName,
        unit: line.unitName,
        factor: line.conversionFactor,
        sold: line.quantity,
        previousBase: base[id] ?? 0.0,
        price: line.unitPrice,
        net: amounts[id]!.total,
        tax: amounts[id]!.tax,
        previousNet: paid[id] ?? 0,
        previousTax: tax[id] ?? 0,
        pieces: product.productType == 'piece',
      );
      if (plan.available > 0) plans.add(plan);
    }
    if (plans.isEmpty) throw StateError('لا توجد كمية متبقية للإرجاع');
    return (
      sale: sale,
      items: items,
      plan: ReturnPlan(
        sale.invoiceNumber,
        millimes(sale.remainingAmount),
        plans,
      ),
    );
  }

  Future<int> draftFromInvoice(
    String invoice,
    String number,
    String disposition,
  ) => _writeDraft(invoice, number, disposition, null, null, null, null);

  Future<int> saveSelection(
    String invoice,
    Map<int, ReturnChoice> choices,
    String reason,
    int expectedTotal,
    int expectedOffset,
  ) => _writeDraft(
    invoice,
    '',
    'inspection',
    choices,
    reason,
    expectedTotal,
    expectedOffset,
  );

  Future<int> _writeDraft(
    String invoice,
    String number,
    String disposition,
    Map<int, ReturnChoice>? selected,
    String? reason,
    int? expectedTotal,
    int? expectedOffset,
  ) => transaction(() async {
    final db = attachedDatabase;
    final snapshot = await _snapshot(invoice);
    final sale = snapshot.sale;
    final plan = snapshot.plan;
    final picks =
        selected ??
        {
          for (final l in plan.lines)
            l.id: (quantity: l.available, disposition: disposition),
        };
    final totals = plan.summary(picks);
    if (totals.total <= 0) throw StateError('اختر بنوداً بقيمة موجبة');
    if (selected != null &&
        (totals.total != expectedTotal || totals.offset != expectedOffset)) {
      throw StateError('تغيّرت الفاتورة، أعد تحميلها قبل الحفظ');
    }
    final code = selected == null
        ? number.trim()
        : 'RET-${sale.id}-${DateTime.now().microsecondsSinceEpoch}';
    if (code.isEmpty ||
        code.length > 50 ||
        await getByReturnNumber(code) != null) {
      throw StateError('راجع رقم المرتجع، قد يكون مستخدماً');
    }
    final full = plan.lines.every((l) => picks[l.id]?.quantity == l.available);
    final id = await createReturn(
      returnNumber: code,
      saleId: sale.id,
      customerId: sale.customerId,
      returnType: full ? 'full' : 'partial',
      reason: reason == null || reason.trim().isEmpty ? null : reason.trim(),
    );
    final byId = {for (final l in snapshot.items) l.id: l};
    for (final l in plan.lines) {
      final pick = picks[l.id];
      if (pick == null) continue;
      final line = byId[l.id]!;
      final values = l.quote(pick.quantity);
      final product = await (db.select(
        db.products,
      )..where((p) => p.id.equals(line.productId))).getSingle();
      await into(returnItems).insert(
        ReturnItemsCompanion.insert(
          returnId: id,
          saleItemId: l.id,
          productId: line.productId,
          productUnitId: Value(line.productUnitId),
          productName: l.name,
          unitName: l.unit,
          quantity: pick.quantity,
          baseQuantity: pick.quantity * l.factor,
          conversionFactor: Value(l.factor),
          baseUnit: product.baseUnit,
          originalQuantity: l.sold,
          originalBaseQuantity: l.sold * l.factor,
          unitPrice: l.price,
          subtotal: values.subtotal / 1000,
          totalAmount: values.total / 1000,
          discountAmount: Value(values.discount / 1000),
          taxAmount: Value(values.tax / 1000),
          discountPercentage: Value(line.discountPercentage),
          taxPercentage: Value(line.taxPercentage),
          inventoryDisposition: Value(pick.disposition),
          itemCondition: Value(switch (pick.disposition) {
            'restock' => 'good',
            'damaged' => 'damaged',
            _ => 'other',
          }),
        ),
      );
    }
    await recalculateReturn(id);
    await db.auditLogsDao.logAction(
      action: 'return.draft',
      entityType: 'return',
      entityId: '$id',
      metadata: {'saleId': sale.id},
    );
    return id;
  });
}
