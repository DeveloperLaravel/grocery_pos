import 'package:grocery_pos/features/inventory/stock_counts/data/repositories/stock_count_repository_impl.dart';
import 'package:grocery_pos/features/inventory/stock_counts/domain/usecases/stock_count_crud_usecases.dart';
import 'package:grocery_pos/features/inventory/stock_counts/domain/usecases/stock_count_query_usecases.dart';
import 'package:grocery_pos/features/inventory/stock_counts/presentation/bloc/count_setup_cubit.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/features/inventory/stock_counts/data/datasources/stock_counts_local_data_source_impl.dart';
import 'package:grocery_pos/features/inventory/stock_counts/data/models/stock_count_model.dart';
import 'package:grocery_pos/features/inventory/stock_counts/domain/entities/stock_count.dart';
import 'package:grocery_pos/features/inventory/stock_counts/domain/usecases/stock_count_rules.dart';

void main() {
  test('real store id, inactive, multiple and stale selections', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final source = StockCountsLocalDataSourceImpl(db.stockCountsDao);
    final repo = StockCountsRepositoryImpl(source);
    final setup = CountSetupCubit(StockCountQueryUseCases(repo), StockCountCrudUseCases(repo));
    addTearDown(setup.close);
    await db.update(db.stores).write(const StoresCompanion(isActive: Value(false)));
    await setup.load();
    expect(setup.state.selected, isNull);
    expect(setup.state.stores, isEmpty);
    await db.into(db.stores).insert(StoresCompanion.insert(
      id: const Value(47), name: 'Main store', storeCode: const Value('STR-001'),
    ));
    await setup.load();
    expect(setup.state.selected, 47);
    expect(setup.state.stores.single.label, contains('STR-001'));
    await setup.save('CNT-ONE', DateTime.now(), false, false);
    expect(setup.state.created, isTrue);
    expect((await source.getCountByNumber('CNT-ONE'))?.storeId, 47);
    final next = CountSetupCubit(StockCountQueryUseCases(repo), StockCountCrudUseCases(repo));
    addTearDown(next.close);
    await db.into(db.stores).insert(StoresCompanion.insert(name: 'Second store'));
    await next.load();
    expect(next.state.selected, isNull);
    next.selectStore(47);
    await (db.update(db.stores)..where((s) => s.id.equals(47)))
        .write(const StoresCompanion(isActive: Value(false)));
    await next.save('CNT-TWO', DateTime.now(), false, false);
    expect(next.state.created, isFalse);
    expect(next.state.error, isNotNull);
    expect(await source.getCountByNumber('CNT-TWO'), isNull);
  });

  test('status round trip and Arabic keyboard input', () {
    for (final status in StockCountStatus.values) {
      expect(StockCountStorage.decode(status.storageKey), status);
    }
    expect(StockCountStatus.inProgress.storageKey, 'in_progress');
    expect(StockCountRules.parseQuantity('٠'), 0);
    expect(StockCountRules.parseQuantity('٢٫٥'), 2.5);
    expect(StockCountRules.parseQuantity('-1'), isNull);
    expect(StockCountRules.parseQuantity('NaN'), isNull);
  });

  for (final actual in [0.0, 8.0, 10.0, 12.0]) {
    test('count 10 -> $actual, cannot apply twice', () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final api = StockCountsLocalDataSourceImpl(db.stockCountsDao);
      final store = await db.into(db.stores).insert(StoresCompanion.insert(name: 'Demo'));
      final product = await db.into(db.products).insert(ProductsCompanion.insert(name: 'Milk'));
      await db.into(db.productStocks).insert(ProductStocksCompanion.insert(
        productId: product, storeId: store, quantity: const Value(10.0),
        availableQuantity: const Value(10.0), averageCost: const Value(2.0),
        totalCost: const Value(20.0),
      ));
      final id = await api.createCount(countNumber: 'CNT-TEST', storeId: store,
          countDate: DateTime.now(), isBlindCount: true, freezeStock: false);
      await api.startCount(countId: id, countedBy: 'Test');
      final count = (await api.getAllCounts()).firstWhere((row) => row.id == id).toEntity();
      expect(count.isInProgress, isTrue);
      final line = count.items.single;
      expect(count.pendingItems, 1);
      await expectLater(api.completeCount(id), throwsException);
      await api.updateCountItem(id: line.id, unitName: line.unitName,
          conversionFactor: 1, systemQuantity: 10, countedQuantity: actual,
          countedEnteredQuantity: actual, difference: actual - 10, unitCost: 2);
      await api.completeCount(id);
      await api.approveCount(countId: id, approvedBy: 'Manager');
      await api.applyCount(countId: id, appliedBy: 'Manager');
      await expectLater(api.applyCount(countId: id, appliedBy: 'Manager'), throwsException);
      final stock = await (db.select(db.productStocks)
        ..where((s) => s.productId.equals(product))).getSingle();
      expect(stock.quantity, actual);
      final movements = await (db.select(db.stockMovements)
        ..where((m) => m.referenceType.equals('stock_count'))).get();
      expect(movements.length, actual == 10 ? 0 : 1);
    });
  }
}
