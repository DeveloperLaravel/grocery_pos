import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/features/purchases/purchase_receipts/data/datasources/purchase_receipts_local_datasource.dart';

void main() {
  late AppDatabase db;
  late Future<bool> Function() authorize;
  late int store, product, customer;
  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    authorize = () async => true;
    db.authorizeSale = () => authorize();
    store = await db.into(db.stores).insert(
        StoresCompanion.insert(name: 'المتجر', isMain: const Value(true)));
    product = await db
        .into(db.products)
        .insert(ProductsCompanion.insert(name: 'أرز'));
    customer = await db
        .into(db.customers)
        .insert(CustomersCompanion.insert(
            name: 'عميل',
            allowCredit: const Value(true),
            creditLimit: const Value(100.0)));
  });
  tearDown(() => db.close());
  test('closing a shift freezes its cash movements at millime precision',
      () async {
    final terminal = await db.into(db.posTerminals).insert(
        PosTerminalsCompanion.insert(
            storeId: store,
            terminalCode: 'TEST',
            deviceId: const Value('local'),
            name: 'جهاز'));
    final register = await db.into(db.cashRegisters).insert(
        CashRegistersCompanion.insert(
            storeId: store,
            terminalId: terminal,
            registerCode: 'DESK',
            name: 'صندوق'));
    final shift = await db.cashierShiftsDao.openShift(
        registerId: register,
        terminalId: terminal,
        cashierId: 1,
        shiftNumber: 'SHIFT-1',
        openingCash: .1,
        installationId: 'local');
    Future<int> insert(String number, double amount) =>
        db.cashMovementsDao.insertMovement(CashMovementsCompanion.insert(
            shiftId: shift,
            registerId: register,
            movementNumber: number,
            movementType: 'cash_in',
            amount: amount,
            reason: 'إيداع'));
    await expectLater(insert('BAD', .0001), throwsArgumentError);
    final movement = await insert('IN', .2);
    final closed =
        await db.cashierShiftsDao.closeShift(shiftId: shift, countedCash: .3);
    expect(closed.expectedCash, .3);
    expect(closed.cashDifference, 0);
    await expectLater(
        db.cashMovementsDao
            .cancelMovement(movementId: movement, reason: 'تصحيح'),
        throwsStateError);
    await expectLater(insert('LATE', .001), throwsStateError);
  });
  Future<int> receive(String number, double quantity, double cost) =>
      db.stockMovementsDao.recordMovement(
          storeId: store,
          productId: product,
          movementNumber: number,
          movementType: 'purchase',
          enteredQuantity: quantity,
          unitCost: cost);
  Future<int> sell() => db.salesDao.createSaleWithItems(
          sale: SalesCompanion.insert(
              invoiceNumber: 'INV1',
              storeId: store,
              customerId: Value(customer),
              subtotal: const Value(10),
              total: const Value(10.125),
              taxAmount: const Value(.125),
              paidAmount: const Value(6.125),
              remainingAmount: const Value(4),
              paymentMethod: const Value('card')),
          items: [
            SaleItemsCompanion.insert(
                saleId: 0,
                productId: product,
                productName: 'أرز',
                unitName: 'piece',
                quantity: const Value(2),
                unitPrice: const Value(5),
                subtotal: const Value(10),
                taxAmount: const Value(.125),
                total: const Value(10.125))
          ]);
  test('denied at entry or commit leaves no sale or financial effects', () async {
    await receive('INITIAL', 3, 2.111);
    authorize = () async => false;
    await expectLater(db.salesDao.insertSale(SalesCompanion.insert(
        invoiceNumber: 'D', storeId: store, status: const Value('draft'))),
        throwsStateError);
    await expectLater(sell(), throwsStateError);
    var calls = 0;
    authorize = () async => ++calls == 1;
    await expectLater(sell(), throwsStateError);
    expect(calls, 2);
    expect(await db.select(db.sales).get(), isEmpty);
    expect(await db.select(db.saleItems).get(), isEmpty);
    expect(await db.select(db.salePayments).get(), isEmpty);
    expect(await db.select(db.journalEntries).get(), isEmpty);
    expect((await db.select(db.productStocks).getSingle()).quantity, 3);
    expect((await db.select(db.customers).getSingle()).currentBalance, 0);
  });

  Future<void> balanced() async {
    for (final entry in await db.select(db.journalEntries).get()) {
      final rows = await db.journalEntryLinesDao.getLinesByEntry(entry.id);
      expect(rows.fold<int>(0, (s, l) => s + l.debitAmount), entry.totalDebit);
      expect(
          rows.fold<int>(0, (s, l) => s + l.creditAmount), entry.totalCredit);
      expect(entry.totalDebit, entry.totalCredit);
      expect(entry.totalDebit, greaterThan(0));
    }
  }

  test('sale, cost change, return, debt offset and idempotent refund',
      () async {
    await receive('INITIAL', 3, 2.111);
    final sale = await sell();
    expect((await db.select(db.productStocks).getSingle()).quantity, 1);
    expect((await db.select(db.customers).getSingle()).currentBalance, 4);
    expect((await db.select(db.journalEntries).getSingle()).totalDebit, 14347);
    await receive('NEW', 1, 6.111);
    final id = await db.returnsDao.draftFromInvoice('INV1', 'R1', 'restock');
    await db.returnsDao.confirmReturn(returnId: id, confirmedBy: 1);
    await expectLater(db.returnsDao.confirmReturn(returnId: id, confirmedBy: 1),
        throwsStateError);
    final stock = await db.select(db.productStocks).getSingle();
    expect(stock.quantity, 4);
    expect(stock.totalCost, closeTo(12.444, 0.000001));
    expect((await db.salesDao.getSaleById(sale))!.remainingAmount, 0);
    expect((await db.select(db.customers).getSingle()).currentBalance, 0);
    expect(
        (await db.returnsDao.getReturnById(id))!.remainingRefundAmount, 6.125);
    Future<void> refund(String key, double amount, int previous) =>
        db.returnsDao.recordRefund(
            returnId: id,
            amount: amount,
            operationKey: key,
            method: 'card',
            shiftId: null,
            expectedRefundedMillimes: previous);
    await refund('payment1', 1.125, 0);
    await refund('payment1', 1.125, 0);
    await expectLater(refund('payment2', 5.001, 1125), throwsStateError);
    await refund('payment2', 5, 1125);
    expect((await db.returnsDao.getReturnById(id))!.refundStatus, 'refunded');
    expect(await db.select(db.refundRecords).get(), hasLength(2));
    expect(await db.select(db.journalEntries).get(), hasLength(4));
    await balanced();
    final lines = await db.select(db.journalEntryLines).get();
    for (final account in await db.select(db.accounts).get()) {
      expect(
          lines
              .where((l) => l.accountId == account.id)
              .fold<int>(0, (s, l) => s + l.debitAmount - l.creditAmount),
          0,
          reason: account.code);
    }
  });
  test('failed posting rolls back payment, sale, stock and ledger', () async {
    await receive('START', 3, 2);
    await db.into(db.accounts).insert(AccountsCompanion.insert(
        code: 'POS-SALES', name: 'حساب مغلق', isActive: const Value(false)));
    await expectLater(sell(), throwsStateError);
    expect(await db.select(db.sales).get(), isEmpty);
    expect(await db.select(db.salePayments).get(), isEmpty);
    expect(await db.select(db.journalEntries).get(), isEmpty);
    expect((await db.select(db.productStocks).getSingle()).quantity, 3);
    expect(await db.select(db.stockMovements).get(), hasLength(1));
  });
  test('two receipts allocate one shipping millime and settle supplier',
      () async {
    final supplier = await db
        .into(db.suppliers)
        .insert(SuppliersCompanion.insert(name: 'مورد'));
    final order = await db.purchaseTransactionsDao.insertOrderWithItems(
        order: PurchaseOrdersCompanion.insert(
            supplierId: supplier,
            invoiceNumber: 'BUY',
            shippingCost: const Value(.001),
            status: const Value('confirmed')),
        items: [
          PurchaseItemsCompanion.insert(
              purchaseOrderId: 0,
              productId: product,
              productName: 'أرز',
              quantity: 3,
              baseQuantity: 3,
              unitPrice: 2,
              baseUnitCost: 2,
              total: 6)
        ]);
    final item = await db.select(db.purchaseItems).getSingle();
    final source = PurchaseReceiptsLocalDataSourceImpl(
        db, db.purchaseReceiptsDao, db.purchaseReceiptItemsDao);
    for (final q in [1.0, 2.0]) {
      final receipt = await db.into(db.purchaseReceipts).insert(
          PurchaseReceiptsCompanion.insert(
              purchaseOrderId: order, receiptNumber: 'PR$q'));
      await db.into(db.purchaseReceiptItems).insert(
          PurchaseReceiptItemsCompanion.insert(
              purchaseReceiptId: receipt,
              purchaseItemId: item.id,
              quantity: q));
      await source.confirmPurchaseReceipt(receipt);
      await expectLater(
          source.confirmPurchaseReceipt(receipt), throwsStateError);
    }
    expect((await db.select(db.productStocks).getSingle()).totalCost,
        closeTo(6.001, 0.000001));
    expect((await db.select(db.suppliers).getSingle()).currentBalance, 6.001);
    await db.purchasePaymentsDao.insertPayment(PurchasePaymentsCompanion.insert(
        purchaseOrderId: order,
        paymentNumber: 'PP1',
        amount: 6.001,
        paymentMethod: const Value('bank_transfer')));
    expect((await db.select(db.suppliers).getSingle()).currentBalance, 0);
    expect(await db.select(db.supplierTransactions).get(), hasLength(3));
    expect((await db.select(db.journalEntries).get()).map((e) => e.totalDebit),
        [2000, 4001, 6001]);
    await balanced();
  });

  test('installments reduce the debt once and overpayment rolls back',
      () async {
    await receive('FIRST', 3, 2);
    final id = await sell();
    Future<int> pay(String reference, double amount) =>
        db.salePaymentsDao.insertPayment(SalePaymentsCompanion.insert(
            saleId: id,
            paymentMethod: 'bank_transfer',
            amount: Value(amount),
            transactionId: Value(reference)));
    await pay('A', 1.001);
    await expectLater(pay('A', 1.001), throwsStateError);
    await expectLater(pay('B', 3), throwsStateError);
    expect((await db.select(db.customers).getSingle()).currentBalance, 2.999);
    expect(await db.salePaymentsDao.getRemainingAmount(id), 2.999);
    await pay('B', 2.999);
    expect((await db.select(db.customers).getSingle()).currentBalance, 0);
    expect((await db.salesDao.getSaleById(id))!.paymentStatus, 'paid');
    expect(await db.select(db.journalEntries).get(), hasLength(3));
    await balanced();
  });
  test('full credit return allocates invoice discount and tax exactly',
      () async {
    await receive('FIRST', 3, 2);
    final sale = await db.salesDao.createSaleWithItems(
        sale: SalesCompanion.insert(
            invoiceNumber: 'SALE2',
            storeId: store,
            customerId: Value(customer),
            subtotal: const Value(9),
            discountAmount: const Value(1.001),
            taxAmount: const Value(.123),
            total: const Value(8.122),
            remainingAmount: const Value(8.122),
            paymentMethod: const Value('credit')),
        items: [
          for (final price in [4.0, 5.0])
            SaleItemsCompanion.insert(
                saleId: 0,
                productId: product,
                productName: 'أرز',
                unitName: 'piece',
                quantity: const Value(1),
                unitPrice: Value(price),
                subtotal: Value(price),
                total: Value(price))
        ]);
    final id = await db.returnsDao.draftFromInvoice('SALE2', 'R2', 'restock');
    await db.returnsDao.confirmReturn(returnId: id, confirmedBy: 1);
    final saved = (await db.returnsDao.getReturnById(id))!;
    expect(saved.totalAmount, 8.122);
    expect(saved.taxAmount, .123);
    expect(saved.discountAmount, 1.001);
    expect(saved.refundStatus, 'not_applicable');
    expect(await db.salePaymentsDao.getRemainingAmount(sale), 0);
    expect((await db.select(db.customers).getSingle()).currentBalance, 0);
    await balanced();
  });
}
