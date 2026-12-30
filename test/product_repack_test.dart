import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/core/staff/access.dart';
import 'package:grocery_pos/features/master_data/products/data/datasources/catalog_dao.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/repack.dart';

void main() {
  late AppDatabase db;
  late CatalogDao dao;
  late StaffSession staff;
  late int id, store;
  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    dao = CatalogDao(db);
    staff = StaffSession()..set(7, 1, true, []);
    getIt.registerSingleton<StaffSession>(staff);
    store = await db
        .into(db.stores)
        .insert(StoresCompanion.insert(name: 'Main'));
    id = await db
        .into(db.products)
        .insert(
          ProductsCompanion.insert(
            name: 'Water',
            baseUnit: const Value('Pack'),
            costPrice: const Value(0.75),
            salePrice: const Value(1.0),
          ),
        );
    final unit = await db
        .into(db.productUnits)
        .insert(
          ProductUnitsCompanion.insert(
            productId: id,
            unitName: 'Pack',
            isBaseUnit: const Value(true),
            isDefault: const Value(true),
            costPrice: const Value(0.75),
            salePrice: const Value(1.0),
          ),
        );
    await db
        .into(db.productBarcodes)
        .insert(
          ProductBarcodesCompanion.insert(
            productId: id,
            productUnitId: Value(unit),
            barcode: '100024',
          ),
        );
    await db.transaction(() async {
      await db.stockMovementsDao.recordMovementInTransaction(
        storeId: store,
        productId: id,
        enteredQuantity: 67,
        movementNumber: 'TEST-1',
        movementType: 'in',
        unitCost: 0.75,
        createdBy: 7,
      );
    });
  });
  tearDown(() async {
    await db.close();
    await getIt.reset();
  });
  Future<Repack> plan() async =>
      Repack(id, 7, 1, await dao.options(id), 'Bottle', 6, 0.2);
  test('67 packs become 402 bottles with the old pack barcode', () async {
    final request = await plan();
    expect(request.after[store], 402);
    final next = await dao.convert(request);
    final o = await dao.options(next);
    expect(o.balances[store], 402);
    expect(o.units.singleWhere((x) => x.code == '100024').factor, 6);
    expect((await dao.options(id)).balances[store], 0);
    expect((await db.productsDao.getProductById(id))!.isActive, false);
    final rows = await db.select(db.productStocks).get();
    expect(
      rows.singleWhere((s) => s.productId == next).totalCost,
      closeTo(50.25, 1e-6),
    );
    final moves = await db.select(db.stockMovements).get();
    expect(moves.length, 3);
    expect(
      moves.singleWhere((m) => m.movementNumber == 'TEST-1').newQuantity,
      67,
    );
    await expectLater(dao.convert(request), throwsStateError);
  });
  test('permission revoked before commit', () async {
    final r = await plan();
    staff.clear();
    await expectLater(dao.convert(r), throwsStateError);
    expect((await dao.options(id)).balances[store], 67);
  });
  test('reject duplicate name and invalid ratio', () async {
    final o = await dao.options(id);
    expect(() => Repack(id, 7, 1, o, 'Pack', 6, 1), throwsFormatException);
    expect(() => Repack(id, 7, 1, o, 'Bottle', 0, 1), throwsFormatException);
  });
  test('stock changes invalidate preview', () async {
    final r = await plan();
    await db.transaction(() async {
      await db.stockMovementsDao.recordMovementInTransaction(
        storeId: store,
        productId: id,
        enteredQuantity: 1,
        movementNumber: 'TEST-2',
        movementType: 'out',
        createdBy: 7,
      );
    });
    await expectLater(dao.convert(r), throwsStateError);
    expect((await dao.options(id)).balances[store], 66);
  });
  test('inbound failure rolls back outbound and barcode transfer', () async {
    final r = await plan();
    await db.customStatement(
      "CREATE TRIGGER stop_move BEFORE INSERT ON stock_movements WHEN NEW.reference_type='unit_conversion' AND NEW.movement_type='in' BEGIN SELECT RAISE(ABORT,'stop'); END",
    );
    await expectLater(dao.convert(r), throwsA(anything));
    expect((await db.select(db.products).get()).length, 1);
    expect((await dao.options(id)).balances[store], 67);
    expect((await db.productsDao.getBarcode('100024'))!.productId, id);
  });
}
