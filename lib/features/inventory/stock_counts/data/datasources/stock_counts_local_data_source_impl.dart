import '../../domain/entities/count_store.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/inventory/stock_counts_dao.dart';
import '../mappers/stock_count_mapper.dart';
import '../models/stock_count_item_model.dart';
import '../models/stock_count_model.dart';
import 'stock_counts_local_data_source.dart';

@LazySingleton(as: StockCountsLocalDataSource)
class StockCountsLocalDataSourceImpl implements StockCountsLocalDataSource {
  final StockCountsDao _dao;

  StockCountsLocalDataSourceImpl(this._dao);

  // =====================================================
  // Counts CRUD
  // =====================================================

  @override
  Future<int> createCount({
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
    String? createdBy,
  }) async {
    return _db.transaction(() async {
      final store = await (_db.select(_db.stores)..where((t) =>
          t.id.equals(storeId) & t.isActive.equals(true))).getSingleOrNull();
      if (store == null) throw Exception('المخزن المحدد لم يعد متاحًا. حدّث قائمة المخازن.');
      return _dao.insertCount(
        StockCountsCompanion.insert(
          countNumber: countNumber,
          storeId: storeId,
          countDate: Value(countDate),
          isBlindCount: Value(isBlindCount),
          freezeStock: Value(freezeStock),
          note: Value(note),
          createdBy: Value(createdBy),
        ),
      );
    });
  }

  @override
  Future<bool> updateCount({
    required int id,
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
  }) async {
    return _db.transaction(() async {
      await _require(id, {'draft'});
      final result = await _dao.updateCountById(
        id,
        StockCountsCompanion(
          countNumber: Value(countNumber),
          storeId: Value(storeId),
          countDate: Value(countDate),
          isBlindCount: Value(isBlindCount),
          freezeStock: Value(freezeStock),
          note: Value(note),
        ),
      );

      return result > 0;
    });
  }

  @override
  Future<int> deleteCount(int id) {
    return _db.transaction(() async {
      await _require(id, {'draft'});
      return _dao.deleteCount(id);
    });
  }

  // =====================================================
  // Queries
  // =====================================================

  @override
  Future<StockCountModel?> getCountById(int id) async {
    final result = await _dao.getCountById(id);

    return result == null ? null : StockCountMapper.fromDb(result);
  }

  @override
  Future<StockCountModel?> getCountByNumber(String number) async {
    final result = await _dao.getCountByNumber(number);

    return result == null ? null : StockCountMapper.fromDb(result);
  }

  @override
  Future<StockCountModel> getCountDetails(int id) async {
    final count = await _dao.getCountById(id);

    if (count == null) {
      throw Exception('Stock count not found: $id');
    }

    final items = await _dao.getCountItems(id);

    return StockCountMapper.withItems(
      count: count,
      items: items,
    );
  }

  AppDatabase get _db => _dao.attachedDatabase;

  // Watch the headers and lines together, including counts without lines.
  Stream<List<StockCountModel>> _rows({
    int? id, int? storeId, String? status, DateTime? first, DateTime? last,
  }) {
    final counts = _db.stockCounts;
    final lines = _db.stockCountItems;
    final query = _db.select(counts).join([
      leftOuterJoin(lines, lines.countId.equalsExp(counts.id)),
    ]);
    if (id != null) query.where(counts.id.equals(id));
    if (storeId != null) query.where(counts.storeId.equals(storeId));
    if (status != null) query.where(counts.status.equals(status));
    if (first != null) query.where(counts.countDate.isBiggerOrEqualValue(first));
    if (last != null) query.where(counts.countDate.isSmallerOrEqualValue(last));
    query.orderBy([
      if (storeId != null || first != null) OrderingTerm.desc(counts.countDate),
      OrderingTerm.desc(counts.id),
      OrderingTerm.asc(lines.id),
    ]);
    return query.watch().map((rows) {
      final heads = <int, StockCountDb>{};
      final items = <int, List<StockCountItemDb>>{};
      for (final row in rows) {
        final count = row.readTable(counts);
        heads[count.id] = count;
        final line = row.readTableOrNull(lines);
        if (line != null) (items[count.id] ??= []).add(line);
      }
      return [
        for (final head in heads.values)
          StockCountMapper.withItems(count: head, items: items[head.id] ?? const []),
      ];
    });
  }

  @override
  Future<List<StockCountModel>> getAllCounts() => _rows().first;

  @override
  Future<List<StockCountModel>> getCountsByStore(int storeId) =>
      _rows(storeId: storeId).first;

  @override
  Future<List<StockCountModel>> getCountsByStatus(String status) =>
      _rows(status: status).first;

  @override
  Future<List<StockCountModel>> getCountsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) => _rows(first: startDate, last: endDate).first;

  @override
  Stream<List<StockCountModel>> watchAllCounts() => _rows();

  @override
  Stream<StockCountModel?> watchCountById(int id) =>
      _rows(id: id).map((rows) => rows.isEmpty ? null : rows.first);

  @override
  Stream<List<StockCountModel>> watchCountsByStore(int storeId) =>
      _rows(storeId: storeId);

  // =====================================================
  // Items
  // =====================================================

  @override
  Future<int> addCountItem({
    required int countId,
    required int productId,
    int? productUnitId,
    required String unitName,
    required double conversionFactor,
    required double systemQuantity,
    double? countedEnteredQuantity,
    double? countedQuantity,
    double? difference,
    double unitCost = 0,
    String? note,
  }) {
    return _db.transaction(() async {
      await _require(countId, {'draft', 'in_progress'});
      return _dao.insertCountItem(
        StockCountItemsCompanion.insert(
          countId: countId,
          productId: productId,
          productUnitId: Value(productUnitId),
          unitName: unitName,
          conversionFactor: Value(conversionFactor),
          systemQuantity: systemQuantity,
          countedEnteredQuantity: Value(countedEnteredQuantity),
          countedQuantity: Value(countedQuantity),
          difference: Value(difference),
          unitCost: Value(unitCost),
          note: Value(note),
        ),
      );
    });
  }

  @override
  Future<int> updateCountItem({
    required int id,
    int? productUnitId,
    required String unitName,
    required double conversionFactor,
    required double systemQuantity,
    double? countedEnteredQuantity,
    double? countedQuantity,
    double? difference,
    required double unitCost,
    String? note,
    DateTime? countedAt,
    String? countedBy,
  }) {
    return _db.transaction(() async {
      final old = await _dao.getCountItemById(id);
      if (old == null) throw Exception('الصنف غير موجود');
      await _require(old.countId, {'draft', 'in_progress'});
      if (old.systemQuantity != systemQuantity) throw Exception('تغيّر رصيد الجرد');
      return _dao.updateCountItemById(
        id,
        StockCountItemsCompanion(
          productUnitId: Value(productUnitId),
          unitName: Value(unitName),
          conversionFactor: Value(conversionFactor),
          systemQuantity: Value(systemQuantity),
          countedEnteredQuantity: Value(countedEnteredQuantity),
          countedQuantity: Value(countedQuantity),
          difference: Value(difference),
          unitCost: Value(unitCost),
          note: Value(note),
          countedAt: Value(countedAt),
          countedBy: Value(countedBy),
        ),
      );
    });
  }

  @override
  Future<int> deleteCountItem(int id) {
    return _db.transaction(() async {
      final old = await _dao.getCountItemById(id);
      if (old == null) return 0;
      await _require(old.countId, {'draft', 'in_progress'});
      return _dao.deleteCountItem(id);
    });
  }

  @override
  Future<int> deleteCountItems(int countId) {
    return _db.transaction(() async {
      await _require(countId, {'draft', 'in_progress'});
      return _dao.deleteCountItems(countId);
    });
  }

  @override
  Future<StockCountItemModel?> getCountItemById(int id) async {
    final result = await _dao.getCountItemById(id);

    return result == null ? null : StockCountMapper.itemFromDb(result);
  }

  @override
  Future<List<StockCountItemModel>> getCountItems(
    int countId,
  ) async {
    return StockCountMapper.itemsFromDbList(
      await _dao.getCountItems(countId),
    );
  }

  @override
  Stream<List<StockCountItemModel>> watchCountItems(int countId) {
    return _dao.watchCountItems(countId).map(
          StockCountMapper.itemsFromDbList,
        );
  }

  // =====================================================
  // Workflow
  // =====================================================

  Future<StockCountDb> _require(int id, Set<String> allowed) async {
    final row = await _dao.getCountById(id);
    if (row == null || !allowed.contains(row.status)) {
      throw Exception('تغيرت حالة الجرد. حدّث الصفحة وحاول مجددًا.');
    }
    return row;
  }

  Future<List<StockCountItemDb>> _checkedLines(int id) async {
    final rows = await _dao.getCountItems(id);
    if (rows.isEmpty || rows.any((r) => r.countedQuantity == null)) {
      throw Exception('أكمل عدّ جميع الأصناف أولًا. أدخل صفرًا للصنف غير الموجود.');
    }
    return rows;
  }

  @override
  Future<int> startCount({required int countId, required String countedBy}) =>
      _db.transaction(() async {
        final count = await _require(countId, {'draft'});
        if ((await _dao.getCountItems(countId)).isEmpty) {
          final stock = _db.productStocks;
          final products = _db.products;
          final rows = await (_db.select(stock).join([
            innerJoin(products, products.id.equalsExp(stock.productId)),
          ])..where(stock.storeId.equals(count.storeId) &
              stock.isActive.equals(true) & products.isActive.equals(true))).get();
          if (rows.isEmpty) throw Exception('لا توجد أصناف نشطة في هذا المخزن.');
          await _dao.insertCountItems([
            for (final row in rows)
              StockCountItemsCompanion.insert(
                countId: countId,
                productId: row.readTable(stock).productId,
                unitName: row.readTable(products).baseUnit,
                systemQuantity: row.readTable(stock).quantity,
                unitCost: Value(row.readTable(stock).averageCost),
              ),
          ]);
        }
        return _dao.updateCountById(countId, StockCountsCompanion(
          status: const Value('in_progress'),
          startedAt: Value(DateTime.now()),
          countedBy: Value(countedBy),
        ));
      });

  @override
  Future<int> completeCount(int countId) => _db.transaction(() async {
    await _require(countId, {'in_progress'});
    await _checkedLines(countId);
    return _dao.updateCountById(countId, StockCountsCompanion(
      status: const Value('completed'), completedAt: Value(DateTime.now()),
    ));
  });

  @override
  Future<int> approveCount({required int countId, required String approvedBy}) =>
      _db.transaction(() async {
        await _require(countId, {'completed'});
        await _checkedLines(countId);
        return _dao.updateCountById(countId, StockCountsCompanion(
          status: const Value('approved'),
          approvedAt: Value(DateTime.now()),
          approvedBy: Value(approvedBy),
        ));
      });

  @override
  Future<int> cancelCount(int countId) => _db.transaction(() async {
    await _require(countId, {'in_progress', 'completed', 'approved'});
    return _dao.updateCountStatus(countId: countId, status: 'cancelled');
  });

  @override
  Future<int> applyCount({required int countId, required String appliedBy}) =>
      _db.transaction(() async {
        final count = await _require(countId, {'approved'});
        final items = await _checkedLines(countId);
        for (final line in items) {
          final stock = await (_db.select(_db.productStocks)..where((s) =>
              s.storeId.equals(count.storeId) & s.productId.equals(line.productId)))
              .getSingleOrNull();
          if (stock == null || !stock.isActive ||
              (stock.quantity - line.systemQuantity).abs() > 1e-8) {
            throw Exception('تغير رصيد الصنف ${line.productId}. ألغِ الجرد وأعد العد.');
          }
          final delta = line.countedQuantity! - line.systemQuantity;
          if (!delta.isFinite || line.countedQuantity! < 0) {
            throw Exception('كمية غير صالحة للصنف ${line.productId}');
          }
          if (delta.abs() <= 1e-8) continue;
          await _db.stockMovementsDao.recordMovementInTransaction(
            storeId: count.storeId,
            productId: line.productId,
            movementNumber: 'CNT-$countId-${line.id}',
            movementType: 'adjustment',
            referenceType: 'stock_count',
            referenceId: countId,
            enteredQuantity: delta.abs(),
            adjustmentIsIncoming: delta > 0,
            unitCost: line.unitCost,
            note: 'جرد ${count.countNumber} • $appliedBy',
          );
        }
        final changed = await _dao.updateCountById(countId, StockCountsCompanion(
          status: const Value('applied'),
          appliedAt: Value(DateTime.now()),
          appliedBy: Value(appliedBy),
        ));
        if (changed != 1) throw Exception('تعذّر حفظ حالة الجرد');
        return changed;
      });

  @override
  Future<int> getCountItemsCount(int countId) {
    return _dao.getCountItemsCount(countId);
  }

  @override
  Future<int> getCountedItemsCount(int countId) {
    return _dao.getCountedItemsCount(countId);
  }

  @override
  Future<int> getPendingItemsCount(int countId) {
    return _dao.getPendingItemsCount(countId);
  }

  @override
  Future<Map<int, String>> productNames(int countId) async {
    final products = _db.products;
    final lines = _db.stockCountItems;
    final rows = await (_db.select(products).join([
      innerJoin(lines, lines.productId.equalsExp(products.id)),
    ])..where(lines.countId.equals(countId))).get();
    return {for (final row in rows) row.readTable(products).id: row.readTable(products).name};
  }

  @override
  Future<List<CountStore>> activeStores() async {
    final rows = await (_db.select(_db.stores)
          ..where((s) => s.isActive.equals(true))
          ..orderBy([(s) => OrderingTerm.desc(s.isMain), (s) => OrderingTerm.asc(s.name)]))
        .get();
    return [
      for (final row in rows)
        CountStore(id: row.id, name: row.name, code: row.storeCode, isMain: row.isMain),
    ];
  }
}
