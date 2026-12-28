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
  Future<({CheckoutSession session, bool confirm, bool barcode})> _session(
    int shiftId,
  ) async {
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
    final products = <int, CounterItem>{};
    final packs = <int, SalePack>{};
    final byProduct = <int, List<ProductUnitDb>>{};
    final unitKeys = <int, int>{}, defaults = <int, int>{};
    for (final u in await db.select(db.productUnits).get()) {
      (byProduct[u.productId] ??= []).add(u);
    }
    for (final p in await db.select(db.products).get()) {
      if (!p.isActive || !stocks.containsKey(p.id)) continue;
      final units = byProduct[p.id] ?? [];
      final sellable = units.where(
        (u) => u.isActive && u.salePrice > 0 && u.conversionFactor > 0,
      );
      if (units.isEmpty && p.salePrice > 0) {
        products[p.id] = _item(p);
        defaults[p.id] = p.id;
        packs[p.id] = (
          product: p.id,
          unit: null,
          factor: 1.0,
          decimal: p.allowDecimalQuantity,
          preferred: true,
        );
      }
      final preferred =
          sellable.where((u) => u.isDefault).firstOrNull ??
          sellable.where((u) => u.isBaseUnit).firstOrNull ??
          sellable.firstOrNull;
      for (final u in sellable) {
        // Product keys are positive. Alternate units use a separate key space.
        final key = u == preferred ? p.id : -u.id;
        if (u == preferred) defaults[p.id] = key;
        unitKeys[u.id] = key;
        products[key] = (
          id: key,
          name: p.name,
          baseUnit: u.unitName,
          salePrice: u.salePrice,
        );
        packs[key] = (
          product: p.id,
          unit: u.id,
          factor: u.conversionFactor,
          decimal: p.allowDecimalQuantity,
          preferred: u == preferred,
        );
      }
    }
    final codes = <String, int>{};
    for (final b in await db.select(db.productBarcodes).get()) {
      final key = b.productUnitId == null
          ? defaults[b.productId]
          : unitKeys[b.productUnitId];
      if (b.isActive && key != null && packs[key]?.product == b.productId) {
        codes[b.barcode] = key;
      }
    }
    return Checkout(
      packs: packs,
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
    if (policy.session != shift ||
        policy.confirm != draft.confirmBeforeSale ||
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
    final live = await load(shift.id);
    for (final entry in basket.entries) {
      final p = products[entry.key]!;
      final pack = draft.packs[p.id];
      final product = draft.productOf(p.id);
      if (live.products[p.id] != p || live.packs[p.id] != pack) {
        throw StateError('تغيّرت بيانات ${p.name}. أعد فتح البيع');
      }
      if (draft.requiredBase(product) > (live.stocks[product] ?? 0) + 1e-9) {
        throw StateError('الكمية المطلوبة تتجاوز المخزون');
      }
      final sum = draft.lineTotal(p.id) / 1000;
      lines.add(
        SaleItemsCompanion.insert(
          saleId: 0,
          productId: product,
          productUnitId: Value(pack?.unit),
          productName: p.name,
          unitName: p.baseUnit,
          quantity: Value(entry.value.toDouble()),
          conversionFactor: Value(draft.factor(p.id)),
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
