
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';

import '../../tables/inventory/stock_counts_table.dart';
import '../../tables/inventory/stock_count_items_table.dart';

part 'stock_counts_dao.g.dart';

@DriftAccessor(
  tables: [
    StockCounts,
    StockCountItems,
  ],
)
@lazySingleton
class StockCountsDao extends DatabaseAccessor<AppDatabase>
    with _$StockCountsDaoMixin {
  StockCountsDao(super.db);

  // =====================================================
  // Stock Counts - Create
  // =====================================================

  Future<int> insertCount(StockCountsCompanion entry) {
    return into(stockCounts).insert(entry);
  }

  // =====================================================
  // Stock Counts - Update
  // =====================================================

  Future<bool> updateCount(StockCountsCompanion entry) {
    return update(stockCounts).replace(entry);
  }

  Future<int> updateCountById(
    int id,
    StockCountsCompanion entry,
  ) {
    return (update(stockCounts)
          ..where((t) => t.id.equals(id)))
        .write(
      entry.copyWith(
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  // =====================================================
  // Stock Counts - Delete
  // =====================================================

  Future<int> deleteCount(int id) {
    return (delete(stockCounts)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  // =====================================================
  // Stock Counts - Queries
  // =====================================================

  Future<StockCountDb?> getCountById(int id) {
    return (select(stockCounts)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<StockCountDb?> getCountByNumber(String countNumber) {
    return (select(stockCounts)
          ..where((t) => t.countNumber.equals(countNumber)))
        .getSingleOrNull();
  }

  Future<List<StockCountDb>> getAllCounts() {
    return (select(stockCounts)
          ..orderBy([
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  Future<List<StockCountDb>> getCountsByStore(int storeId) {
    return (select(stockCounts)
          ..where((t) => t.storeId.equals(storeId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.countDate),
          ]))
        .get();
  }

  Future<List<StockCountDb>> getCountsByStatus(String status) {
    return (select(stockCounts)
          ..where((t) => t.status.equals(status))
          ..orderBy([
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  Future<List<StockCountDb>> getCountsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return (select(stockCounts)
          ..where(
            (t) =>
                t.countDate.isBiggerOrEqualValue(startDate) &
                t.countDate.isSmallerOrEqualValue(endDate),
          )
          ..orderBy([
            (t) => OrderingTerm.desc(t.countDate),
          ]))
        .get();
  }

  // =====================================================
  // Stock Counts - Watch
  // =====================================================

  Stream<List<StockCountDb>> watchAllCounts() {
    return (select(stockCounts)
          ..orderBy([
            (t) => OrderingTerm.desc(t.id),
          ]))
        .watch();
  }

  Stream<StockCountDb?> watchCountById(int id) {
    return (select(stockCounts)
          ..where((t) => t.id.equals(id)))
        .watchSingleOrNull();
  }

  Stream<List<StockCountDb>> watchCountsByStore(int storeId) {
    return (select(stockCounts)
          ..where((t) => t.storeId.equals(storeId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.countDate),
          ]))
        .watch();
  }

  Stream<List<StockCountDb>> watchCountsByStatus(String status) {
    return (select(stockCounts)
          ..where((t) => t.status.equals(status))
          ..orderBy([
            (t) => OrderingTerm.desc(t.id),
          ]))
        .watch();
  }

  // =====================================================
  // Stock Count Items - Create
  // =====================================================

  Future<int> insertCountItem(StockCountItemsCompanion entry) {
    return into(stockCountItems).insert(entry);
  }

  Future<void> insertCountItems(
    List<StockCountItemsCompanion> entries,
  ) async {
    await batch((batch) {
      batch.insertAll(stockCountItems, entries);
    });
  }

  // =====================================================
  // Stock Count Items - Update
  // =====================================================

  Future<bool> updateCountItem(StockCountItemsCompanion entry) {
    return update(stockCountItems).replace(entry);
  }

  Future<int> updateCountItemById(
    int id,
    StockCountItemsCompanion entry,
  ) {
    return (update(stockCountItems)
          ..where((t) => t.id.equals(id)))
        .write(
      entry.copyWith(
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  // =====================================================
  // Stock Count Items - Delete
  // =====================================================

  Future<int> deleteCountItem(int id) {
    return (delete(stockCountItems)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  Future<int> deleteCountItems(int countId) {
    return (delete(stockCountItems)
          ..where((t) => t.countId.equals(countId)))
        .go();
  }

  // =====================================================
  // Stock Count Items - Queries
  // =====================================================

  Future<StockCountItemDb?> getCountItemById(int id) {
    return (select(stockCountItems)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<StockCountItemDb?> getCountItemByProduct({
    required int countId,
    required int productId,
  }) {
    return (select(stockCountItems)
          ..where(
            (t) =>
                t.countId.equals(countId) &
                t.productId.equals(productId),
          ))
        .getSingleOrNull();
  }

  Future<List<StockCountItemDb>> getCountItems(int countId) {
    return (select(stockCountItems)
          ..where((t) => t.countId.equals(countId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.id),
          ]))
        .get();
  }

  Future<List<StockCountItemDb>> getAllCountItems() {
    return (select(stockCountItems)
          ..orderBy([
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  // =====================================================
  // Stock Count Items - Watch
  // =====================================================

  Stream<List<StockCountItemDb>> watchCountItems(int countId) {
    return (select(stockCountItems)
          ..where((t) => t.countId.equals(countId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.id),
          ]))
        .watch();
  }

  Stream<StockCountItemDb?> watchCountItemById(int id) {
    return (select(stockCountItems)
          ..where((t) => t.id.equals(id)))
        .watchSingleOrNull();
  }

  // =====================================================
  // Stock Count - Statistics
  // =====================================================

  Future<int> getCountItemsCount(int countId) async {
    final count = countAll();

    final query = selectOnly(stockCountItems)
      ..addColumns([count])
      ..where(stockCountItems.countId.equals(countId));

    final result = await query.getSingle();

    return result.read(count) ?? 0;
  }

  Future<int> getCountedItemsCount(int countId) async {
    final count = countAll();

    final query = selectOnly(stockCountItems)
      ..addColumns([count])
      ..where(
        stockCountItems.countId.equals(countId) &
        stockCountItems.countedQuantity.isNotNull(),
      );

    final result = await query.getSingle();

    return result.read(count) ?? 0;
  }

  Future<int> getPendingItemsCount(int countId) async {
    final count = countAll();

    final query = selectOnly(stockCountItems)
      ..addColumns([count])
      ..where(
        stockCountItems.countId.equals(countId) &
        stockCountItems.countedQuantity.isNull(),
      );

    final result = await query.getSingle();

    return result.read(count) ?? 0;
  }

  // =====================================================
  // Transactions
  // =====================================================

  Future<int> createCountWithItems({
    required StockCountsCompanion count,
    required List<StockCountItemsCompanion> items,
  }) {
    return transaction(() async {
      final countId = await into(stockCounts).insert(count);

      if (items.isNotEmpty) {
        final countItems = items.map(
          (item) => item.copyWith(
            countId: Value(countId),
          ),
        ).toList();

        await batch((batch) {
          batch.insertAll(stockCountItems, countItems);
        });
      }

      return countId;
    });
  }

  Future<void> replaceCountItems({
    required int countId,
    required List<StockCountItemsCompanion> items,
  }) {
    return transaction(() async {
      await deleteCountItems(countId);

      if (items.isNotEmpty) {
        final countItems = items.map(
          (item) => item.copyWith(
            countId: Value(countId),
          ),
        ).toList();

        await batch((batch) {
          batch.insertAll(stockCountItems, countItems);
        });
      }
    });
  }

  // =====================================================
  // Status Management
  // =====================================================

  Future<int> updateCountStatus({
    required int countId,
    required String status,
  }) {
    return (update(stockCounts)
          ..where((t) => t.id.equals(countId)))
        .write(
      StockCountsCompanion(
        status: Value(status),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
}
