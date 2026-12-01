
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/inventory/stock_counts_dao.dart';
import '../mappers/stock_count_mapper.dart';
import '../models/stock_count_item_model.dart';
import '../models/stock_count_model.dart';
import 'stock_counts_local_data_source.dart';

@LazySingleton(as: StockCountsLocalDataSource)
class StockCountsLocalDataSourceImpl
    implements StockCountsLocalDataSource {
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
  }) {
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
  }

  @override
  Future<int> deleteCount(int id) {
    return _dao.deleteCount(id);
  }

  // =====================================================
  // Queries
  // =====================================================

  @override
  Future<StockCountModel?> getCountById(int id) async {
    final result = await _dao.getCountById(id);

    return result == null
        ? null
        : StockCountMapper.fromDb(result);
  }

  @override
  Future<StockCountModel?> getCountByNumber(String number) async {
    final result = await _dao.getCountByNumber(number);

    return result == null
        ? null
        : StockCountMapper.fromDb(result);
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

  @override
  Future<List<StockCountModel>> getAllCounts() async {
    return StockCountMapper.fromDbList(
      await _dao.getAllCounts(),
    );
  }

  @override
  Future<List<StockCountModel>> getCountsByStore(
    int storeId,
  ) async {
    return StockCountMapper.fromDbList(
      await _dao.getCountsByStore(storeId),
    );
  }

  @override
  Future<List<StockCountModel>> getCountsByStatus(
    String status,
  ) async {
    return StockCountMapper.fromDbList(
      await _dao.getCountsByStatus(status),
    );
  }

  @override
  Future<List<StockCountModel>> getCountsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return StockCountMapper.fromDbList(
      await _dao.getCountsByDateRange(
        startDate: startDate,
        endDate: endDate,
      ),
    );
  }

  // =====================================================
  // Watch
  // =====================================================

  @override
  Stream<List<StockCountModel>> watchAllCounts() {
    return _dao.watchAllCounts().map(
      StockCountMapper.fromDbList,
    );
  }

  @override
  Stream<StockCountModel?> watchCountById(int id) {
    return _dao.watchCountById(id).map(
      (row) => row == null
          ? null
          : StockCountMapper.fromDb(row),
    );
  }

  @override
  Stream<List<StockCountModel>> watchCountsByStore(int storeId) {
    return _dao.watchCountsByStore(storeId).map(
      StockCountMapper.fromDbList,
    );
  }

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
  }

  @override
  Future<int> deleteCountItem(int id) {
    return _dao.deleteCountItem(id);
  }

  @override
  Future<int> deleteCountItems(int countId) {
    return _dao.deleteCountItems(countId);
  }

  @override
  Future<StockCountItemModel?> getCountItemById(int id) async {
    final result = await _dao.getCountItemById(id);

    return result == null
        ? null
        : StockCountMapper.itemFromDb(result);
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

  @override
  Future<int> startCount({
    required int countId,
    required String countedBy,
  }) {
    final now = DateTime.now();

    return _dao.updateCountById(
      countId,
      StockCountsCompanion(
        status: const Value('in_progress'),
        startedAt: Value(now),
        countedBy: Value(countedBy),
        updatedAt: Value(now),
      ),
    );
  }

  @override
  Future<int> completeCount(int countId) {
    final now = DateTime.now();

    return _dao.updateCountById(
      countId,
      StockCountsCompanion(
        status: const Value('completed'),
        completedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  @override
  Future<int> approveCount({
    required int countId,
    required String approvedBy,
  }) {
    final now = DateTime.now();

    return _dao.updateCountById(
      countId,
      StockCountsCompanion(
        status: const Value('approved'),
        approvedAt: Value(now),
        approvedBy: Value(approvedBy),
        updatedAt: Value(now),
      ),
    );
  }

  @override
  Future<int> cancelCount(int countId) {
    return _dao.updateCountStatus(
      countId: countId,
      status: 'cancelled',
    );
  }

  @override
  Future<int> applyCount({
    required int countId,
    required String appliedBy,
  }) {
    final now = DateTime.now();

    return _dao.updateCountById(
      countId,
      StockCountsCompanion(
        status: const Value('applied'),
        appliedAt: Value(now),
        appliedBy: Value(appliedBy),
        updatedAt: Value(now),
      ),
    );
  }

  // =====================================================
  // Statistics
  // =====================================================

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
}
