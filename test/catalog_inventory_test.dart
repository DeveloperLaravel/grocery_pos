import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/features/master_data/products/data/datasources/catalog_dao.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/catalog.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/pack_editor.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/stock_entry.dart';
import 'package:grocery_pos/features/sales/data/repositories/drift_checkout_repository.dart';

void main() {
  late AppDatabase db;
  late CatalogDao dao;
  late int store;
  const packs = [
    PackDraft(name: 'حبة', base: true, cost: 3, sale: 5, code: '101'),
    PackDraft(
      name: 'استيكة',
      factor: 12,
      cost: 36,
      sale: 55,
      preferred: true,
      code: '112',
    ),
  ];
  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    db.authorizeSale = () async => true;
    dao = CatalogDao(db);
    store = await db
        .into(db.stores)
        .insert(
          StoresCompanion.insert(name: 'المتجر', isMain: const Value(true)),
        );
  });
  tearDown(() async => db.close());
  StockEntry entry({
    String token = 'original',
    double qty = 10,
    StockAction action = StockAction.opening,
    int? target,
  }) => StockEntry(
    store: store,
    actor: 7,
    unit: 'استيكة',
    quantity: qty,
    cost: 36,
    factor: 12,
    date: DateTime(2026, 1, 1),
    token: token,
    action: action,
    target: target,
  );
  Future<int> create({StockEntry? stock, List<PackDraft> units = packs}) =>
      dao.save(
        () => db.productsDao.createProductWithBaseUnit(
          product: ProductsCompanion.insert(name: 'حليب'),
          unitName: 'حبة',
        ),
        CatalogChanges(units: units, opening: stock, minimum: 4, store: store),
      );
  Future<double> balance(int id) async =>
      (await dao.options(id)).balances[store]!;
  test(
    'minimum is not quantity, opening once and edit without movement',
    () async {
      final id = await create();
      expect(await balance(id), 0);
      expect((await dao.options(id)).untouched, isTrue);
      await dao.applyEdits([
        (product: id, units: null, stock: entry(), active: null),
      ]);
      final row = await db.select(db.productStocks).getSingle();
      expect(row.quantity, 120);
      expect(row.averageCost, 3);
      expect(row.totalCost, 360);
      final movement = await db.select(db.stockMovements).getSingle();
      expect(movement.createdBy, '7');
      expect(movement.referenceType, 'opening_balance');
      await expectLater(
        dao.applyEdits([
          (
            product: id,
            units: null,
            stock: entry(token: 'another'),
            active: null,
          ),
        ]),
        throwsStateError,
      );
      await dao.save(() async => id, CatalogChanges(minimum: 18, store: store));
      expect(await balance(id), 120);
      expect(await db.select(db.stockMovements).get(), hasLength(1));
    },
  );
  test(
    'duplicate codes, invalid packs and late stock failure roll back',
    () async {
      await expectLater(
        create(
          units: [
            packs.first,
            const PackDraft(name: 'حبة', preferred: true),
          ],
        ),
        throwsStateError,
      );
      await expectLater(
        create(
          units: [
            packs.first,
            const PackDraft(name: 'صندوق', preferred: true, code: '101'),
          ],
        ),
        throwsStateError,
      );
      await expectLater(create(stock: entry(qty: 0.5)), throwsStateError);
      expect(await db.select(db.products).get(), isEmpty);
      expect(await db.select(db.productUnits).get(), isEmpty);
      expect(await db.select(db.productBarcodes).get(), isEmpty);
      await create(stock: entry());
      await expectLater(create(), throwsStateError);
      expect(await db.select(db.products).get(), hasLength(1));
    },
  );
  test(
    'POS snapshots packs, groups mixed units and restores original factor',
    () async {
      final id = await create(stock: entry());
      final terminal = await db
          .into(db.posTerminals)
          .insert(
            PosTerminalsCompanion.insert(
              storeId: store,
              terminalCode: 'A',
              deviceId: const Value('local'),
              name: 'T',
            ),
          );
      final register = await db
          .into(db.cashRegisters)
          .insert(
            CashRegistersCompanion.insert(
              storeId: store,
              terminalId: terminal,
              registerCode: 'R',
              name: 'R',
            ),
          );
      final shift = await db.cashierShiftsDao.openShift(
        registerId: register,
        terminalId: terminal,
        cashierId: 1,
        shiftNumber: 'S',
        openingCash: 0,
        installationId: 'local',
      );
      final pos = DriftCheckoutRepository(db);
      final start = await pos.load(shift);
      final box = start.codes['112']!, piece = start.codes['101']!;
      expect(box, id);
      expect(start.products[box]!.salePrice, 55);
      expect(() => start.change(box, 10).change(piece, 1), throwsStateError);
      expect(start.change(box, 1).change(piece, 2).requiredBase(id), 14);
      final first = await pos.post(start.change(box, 1).copyWith(tender: '55'));
      expect(await balance(id), 108);
      final invoice = await (db.select(
        db.sales,
      )..where((s) => s.id.equals(first))).getSingle();
      final line = await db.select(db.saleItems).getSingle();
      expect(line.conversionFactor, 12);
      expect(line.unitPrice, 55);
      expect(line.baseQuantity, 12);
      await pos.post(
        (await pos.load(shift)).change(piece, 2).copyWith(tender: '10'),
      );
      expect(await balance(id), 106);
      final ret = await db.returnsDao.draftFromInvoice(
        invoice.invoiceNumber,
        'RET1',
        'restock',
      );
      await db.returnsDao.confirmReturn(returnId: ret, confirmedBy: 7);
      expect(await balance(id), 118);
      final mixed = (await pos.load(shift)).change(box, 1).change(piece, 2);
      await pos.post(mixed.copyWith(tender: '65'));
      expect(await balance(id), 104);
    },
  );
  test('purchase, transfer, count and batch rollback', () async {
    final id = await create(stock: entry());
    final box = (await dao.options(
      id,
    )).units.singleWhere((u) => u.factor == 12);
    await db.stockMovementsDao.recordMovement(
      storeId: store,
      productId: id,
      productUnitId: box.id,
      movementNumber: 'P1',
      movementType: 'purchase',
      enteredQuantity: 1,
      unitCost: 36,
    );
    expect(await balance(id), 132);
    final other = await db
        .into(db.stores)
        .insert(StoresCompanion.insert(name: 'فرع'));
    Future<void> post(StockEntry e) =>
        dao.applyEdits([(product: id, units: null, stock: e, active: null)]);
    await post(
      entry(
        action: StockAction.transfer,
        target: other,
        token: 'transfer',
        qty: 1,
      ),
    );
    expect(await balance(id), 120);
    expect((await dao.options(id)).balances[other], 12);
    await post(entry(action: StockAction.count, token: 'count', qty: 9));
    expect(await balance(id), 108);
    await expectLater(
      dao.applyEdits([
        (
          product: id,
          units: null,
          stock: entry(action: StockAction.add, token: 'add', qty: 1),
          active: null,
        ),
        (product: id, units: null, stock: entry(token: 'second'), active: null),
      ]),
      throwsStateError,
    );
    expect(await balance(id), 108);
  });
  test('decimal stock and protected units after activity', () async {
    final id = await dao.save(
      () => db.productsDao.createProductWithBaseUnit(
        product: ProductsCompanion.insert(
          name: 'دقيق',
          productType: const Value('weight'),
          allowDecimalQuantity: const Value(true),
        ),
        unitName: 'كيلو',
      ),
      CatalogChanges(
        units: const [
          PackDraft(
            name: 'كيلو',
            cost: 3,
            sale: 5,
            base: true,
            preferred: true,
          ),
        ],
        opening: StockEntry(
          store: store,
          actor: 9,
          unit: 'كيلو',
          quantity: 1.25,
          cost: 3,
          factor: 1,
          date: DateTime(2026),
          token: 'decimal',
        ),
      ),
    );
    expect(await balance(id), 1.25);
    final unit = (await dao.options(id)).units.single;
    await expectLater(
      db.productUnitsDao.deleteProductUnit(unit.id),
      throwsStateError,
    );
    await expectLater(
      db.productUnitsDao.toggleProductUnit(id: unit.id, isActive: false),
      throwsStateError,
    );
    await expectLater(
      db.productUnitsDao.updateProductUnit(
        unit.id,
        const ProductUnitsCompanion(conversionFactor: Value(2.0)),
      ),
      throwsStateError,
    );
    expect(profitText(3, 0), isNot(contains('Infinity')));
  });
  for (final dark in [true, false]) {
    testWidgets('RTL stock and units $dark', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = dark
          ? const Size(360, 800)
          : const Size(1280, 900);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final options = await tester.runAsync(() => dao.options(null));
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: const [Locale('ar')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          theme: dark ? ThemeData.dark() : ThemeData.light(),
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    PackEditor(
                      packs: packs,
                      type: 'piece',
                      decimal: false,
                      changed: (_) {},
                    ),
                    StockFields(
                      options: options!,
                      packs: packs,
                      decimal: false,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('إضافة وحدة مخصصة'));
      await tester.tap(find.text('إضافة وحدة مخصصة'));
      await tester.pumpAndSettle();
      expect(find.text('اعتماد الوحدة'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
