import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/core/utils/checkout_totals.dart';
import '../../domain/entities/checkout.dart';
import '../../domain/repositories/checkout_repository.dart';

@LazySingleton(as: CheckoutRepository)
class DriftCheckoutRepository implements CheckoutRepository {
  final AppDatabase db;
  DriftCheckoutRepository(this.db);

  CounterItem _item(ProductDb p) =>
      (id: p.id, name: p.name, baseUnit: p.baseUnit, salePrice: p.salePrice);
  Buyer _buyer(CustomerDb c) => (
    id: c.id,
    name: c.name,
    phone: c.phone,
    currentBalance: c.currentBalance,
    allowCredit: c.allowCredit,
    creditLimit: c.creditLimit,
  );

  @override
  Future<Map<int, Buyer>> customers() async => {
    for (final c in await db.select(db.customers).get())
      if (c.isActive) c.id: _buyer(c),
  };
  Future<({CheckoutSession session, bool confirm, bool barcode})>
      _session(int shiftId) async {
    final s = await (db.select(
      db.cashierShifts,
    )..where((r) => r.id.equals(shiftId))).getSingle();
    final register = await (db.select(
      db.cashRegisters,
    )..where((r) => r.id.equals(s.registerId))).getSingle();
    final shop = await (db.select(
      db.stores,
    )..where((r) => r.id.equals(register.storeId))).getSingle();
    if (s.status != 'open' ||
        !register.isActive ||
        !shop.isActive ||
        register.terminalId != s.terminalId) {
      throw StateError('تحقق من الوردية والصندوق والمخزن');
    }
    final config =
        await (db.select(db.posSettings)..where(
              (r) =>
                  r.terminalId.equals(s.terminalId) & r.storeId.equals(shop.id),
            ))
            .getSingleOrNull();
    final CheckoutSession session = (
      id: s.id,
      registerId: s.registerId,
      terminalId: s.terminalId,
      storeId: shop.id,
      name: shop.name,
      settings: config == null
          ? null
          : (
              allowCreditSales: config.allowCreditSales,
              allowDiscount: config.allowDiscount,
              maxDiscountPercent: config.maxDiscountPercent,
              requireCustomer: config.requireCustomer,
              allowMixedPayments: config.allowMixedPayments,
            ),
    );
    return (
      session: session,
      confirm: config?.confirmBeforeSale ?? true,
      barcode: config?.autoSearchBarcode ?? true,
    );
  }

  @override
  Future<Checkout> load(int shiftId) async {
    final policy = await _session(shiftId);
    final session = policy.session;
    final rows = await (db.select(
      db.productStocks,
    )..where((r) => r.storeId.equals(session.storeId))).get();
    final stocks = {
      for (final r in rows)
        if (r.isActive && r.availableQuantity > 0)
          r.productId: r.availableQuantity,
    };
    final products = {
      for (final p in await db.select(db.products).get())
        if (p.isActive && stocks.containsKey(p.id) && p.salePrice > 0)
          p.id: _item(p),
    };
    final base = {
      for (final u in await db.select(db.productUnits).get())
        if (u.isActive && u.isBaseUnit && u.conversionFactor == 1) u.id,
    };
    final codes = {
      for (final b in await db.select(db.productBarcodes).get())
        if (b.isActive &&
            products.containsKey(b.productId) &&
            (b.productUnitId == null || base.contains(b.productUnitId)))
          b.barcode: b.productId,
    };

    return Checkout(
      session: session,
      confirmBeforeSale: policy.confirm,
      autoSearchBarcode: policy.barcode,
      people: await customers(),
      products: products,
      stocks: stocks,
      codes: codes,
    );
  }

  @override
  Future<int> post(Checkout draft) => db.transaction(() async {
    final shift = draft.session;
    final policy = await _session(shift.id);
    if (policy.session != shift || policy.confirm != draft.confirmBeforeSale ||
        policy.barcode != draft.autoSearchBarcode) {
      throw StateError('تغيّرت إعدادات الوردية. أعد فتح البيع');
    }
    final client = draft.client,
        buyer = draft.buyer,
        products = draft.products,
        basket = draft.basket;
    final gross = draft.gross,
        total = draft.total,
        t = draft.calc,
        discount = draft.discount,
        tax = draft.tax;
    if (client != null) {
      final current = await (db.select(
        db.customers,
      )..where((r) => r.id.equals(client))).getSingle();
      if (!current.isActive || _buyer(current) != buyer) {
        throw StateError('تغيّر حساب العميل. أعد فتح البيع لمراجعة الرصيد');
      }
    }
    final lines = <SaleItemsCompanion>[];
    for (final entry in basket.entries) {
      final p = products[entry.key]!;
      final liveProduct = await (db.select(
        db.products,
      )..where((r) => r.id.equals(p.id))).getSingle();
      if (!liveProduct.isActive || p != _item(liveProduct)) {
        throw StateError('تغيّرت بيانات ${p.name}. أعد فتح البيع');
      }
      final stock =
          await (db.select(db.productStocks)..where(
                (r) =>
                    r.productId.equals(p.id) & r.storeId.equals(shift.storeId),
              ))
              .getSingle();
      if (!stock.isActive || stock.availableQuantity < entry.value) {
        throw StateError('لم تعد الكمية متاحة من ${p.name}');
      }
      final sum = draft.lineTotal(p.id) / 1000;
      lines.add(
        SaleItemsCompanion.insert(
          saleId: 0,
          productId: p.id,
          productName: p.name,
          unitName: p.baseUnit,
          quantity: Value(entry.value.toDouble()),
          conversionFactor: const Value(1.0),
          unitPrice: Value(p.salePrice),
          subtotal: Value(sum),
          total: Value(sum),
        ),
      );
    }
    final now = DateTime.now();
    final snapshot = [
      'POS_ACCOUNT',
      'المخزن • ${shift.name}',
      if (buyer != null) 'العميل • ${buyer.name}',
      'قبل الخصم والضريبة ${moneyText(gross)}',
      'الخصم ${moneyText(readMoney(discount)!)}',
      'الضريبة ${moneyText(readMoney(tax)!)}',
      if (buyer != null) 'الحساب السابق • ${balanceText(t.previous)}',
      'المستلم نقدًا ${moneyText(t.tender)}',
      'الباقي للزبون ${moneyText(t.change)}',
      'المستخدم من الرصيد ${moneyText(t.applied)}',
      'المتبقي على الفاتورة عند البيع ${moneyText(t.due)}',
      if (buyer != null) 'الحساب بعد البيع • ${balanceText(t.after)}',
    ].join('\n');
    return db.salesDao.createSaleWithItems(
      shiftId: shift.id,
      appliedBalance: t.applied,
      items: lines,
      sale: SalesCompanion.insert(
        invoiceNumber: 'S-${shift.id}-${now.microsecondsSinceEpoch}',
        customerId: Value(client),
        storeId: shift.storeId,
        subtotal: Value(gross / 1000),
        discountAmount: Value(readMoney(discount)! / 1000),
        taxAmount: Value(readMoney(tax)! / 1000),
        total: Value(total / 1000),
        paidAmount: Value((t.cash + t.applied) / 1000),
        remainingAmount: Value(t.due / 1000),
        status: const Value('completed'),
        paymentStatus: Value(
          t.due == 0
              ? 'paid'
              : t.due == t.total
              ? 'unpaid'
              : 'partially_paid',
        ),
        paymentMethod: Value(
          t.cash > 0
              ? 'cash'
              : t.applied > 0
              ? 'customer_balance'
              : 'credit',
        ),
        saleDate: Value(now),
        note: Value(snapshot),
      ),
    );
  });
}
