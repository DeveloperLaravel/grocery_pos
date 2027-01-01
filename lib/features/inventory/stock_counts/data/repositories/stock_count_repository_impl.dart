import '../../domain/entities/count_store.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/stock_count.dart';
import '../../domain/entities/stock_count_item.dart';
import '../../domain/repositories/stock_counts_repository.dart';

import '../datasources/stock_counts_local_data_source.dart';
import '../mappers/stock_count_mapper.dart';
import '../models/stock_count_item_model.dart';
import '../models/stock_count_model.dart';

@LazySingleton(as: StockCountsRepository)
class StockCountsRepositoryImpl implements StockCountsRepository {
  final StockCountsLocalDataSource _local;

  StockCountsRepositoryImpl(this._local);

  // =====================================================
  // Error Handler
  // =====================================================

  Future<Either<Exception, T>> _guard<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } catch (e) {
      return Left(
        e is Exception ? e : Exception(e.toString()),
      );
    }
  }

  // =====================================================
  // CRUD
  // =====================================================

  @override
  Future<Either<Exception, int>> createCount({
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
    String? createdBy,
  }) {
    return _guard(() => _local.createCount(
          countNumber: countNumber,
          storeId: storeId,
          countDate: countDate,
          isBlindCount: isBlindCount,
          freezeStock: freezeStock,
          note: note,
          createdBy: createdBy,
        ));
  }

  @override
  Future<Either<Exception, bool>> updateCount({
    required int id,
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
  }) {
    return _guard(() => _local.updateCount(
          id: id,
          countNumber: countNumber,
          storeId: storeId,
          countDate: countDate,
          isBlindCount: isBlindCount,
          freezeStock: freezeStock,
          note: note,
        ));
  }

  @override
  Future<Either<Exception, bool>> deleteCount(int id) async {
    return _guard(() async {
      return await _local.deleteCount(id) > 0;
    });
  }

  // =====================================================
  // Queries
  // =====================================================

  @override
  Future<Either<Exception, StockCount?>> getCountById(
    int id,
  ) {
    return _guard(() async {
      final result = await _local.getCountById(id);

      return result?.toEntity();
    });
  }

  @override
  Future<Either<Exception, StockCount?>> getCountByNumber(
    String countNumber,
  ) {
    return _guard(() async {
      final result = await _local.getCountByNumber(countNumber);

      return result?.toEntity();
    });
  }

  @override
  Future<Either<Exception, StockCount>> getCountDetails(
    int id,
  ) {
    return _guard(() async {
      final result = await _local.getCountDetails(id);

      return result.toEntity();
    });
  }

  @override
  Future<Either<Exception, List<StockCount>>> getAllCounts() {
    return _guard(() async {
      final result = await _local.getAllCounts();

      return StockCountMapper.toEntityList(result);
    });
  }

  @override
  Future<Either<Exception, List<StockCount>>> getCountsByStore(
    int storeId,
  ) {
    return _guard(() async {
      final result = await _local.getCountsByStore(storeId);

      return StockCountMapper.toEntityList(result);
    });
  }

  @override
  Future<Either<Exception, List<StockCount>>> getCountsByStatus(
    StockCountStatus status,
  ) {
    return _guard(() async {
      final result = await _local.getCountsByStatus(status.storageKey);

      return StockCountMapper.toEntityList(result);
    });
  }

  @override
  Future<Either<Exception, List<StockCount>>> getCountsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _guard(() async {
      final result = await _local.getCountsByDateRange(
        startDate: startDate,
        endDate: endDate,
      );

      return StockCountMapper.toEntityList(result);
    });
  }

  // =====================================================
  // Watch
  // =====================================================

  @override
  Stream<List<StockCount>> watchAllCounts() {
    return _local.watchAllCounts().map(
          StockCountMapper.toEntityList,
        );
  }

  @override
  Stream<StockCount?> watchCountById(int id) {
    return _local.watchCountById(id).map(
          (model) => model?.toEntity(),
        );
  }

  @override
  Stream<List<StockCount>> watchCountsByStore(int storeId) {
    return _local.watchCountsByStore(storeId).map(
          StockCountMapper.toEntityList,
        );
  }

  // =====================================================
  // Count Items
  // =====================================================

  @override
  Future<Either<Exception, int>> addCountItem({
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
    return _guard(() => _local.addCountItem(
          countId: countId,
          productId: productId,
          productUnitId: productUnitId,
          unitName: unitName,
          conversionFactor: conversionFactor,
          systemQuantity: systemQuantity,
          countedEnteredQuantity: countedEnteredQuantity,
          countedQuantity: countedQuantity,
          difference: difference,
          unitCost: unitCost,
          note: note,
        ));
  }

  @override
  Future<Either<Exception, bool>> updateCountItem({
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
    return _guard(() async {
      final result = await _local.updateCountItem(
        id: id,
        productUnitId: productUnitId,
        unitName: unitName,
        conversionFactor: conversionFactor,
        systemQuantity: systemQuantity,
        countedEnteredQuantity: countedEnteredQuantity,
        countedQuantity: countedQuantity,
        difference: difference,
        unitCost: unitCost,
        note: note,
        countedAt: countedAt,
        countedBy: countedBy,
      );

      return result > 0;
    });
  }

  @override
  Future<Either<Exception, bool>> deleteCountItem(int id) {
    return _guard(() async {
      return await _local.deleteCountItem(id) > 0;
    });
  }

  @override
  Future<Either<Exception, bool>> deleteCountItems(int countId) {
    return _guard(() async {
      await _local.deleteCountItems(countId);
      return true;
    });
  }

  @override
  Future<Either<Exception, StockCountItem?>> getCountItemById(
    int id,
  ) {
    return _guard(() async {
      final result = await _local.getCountItemById(id);

      return result?.toEntity();
    });
  }

  @override
  Future<Either<Exception, List<StockCountItem>>> getCountItems(
    int countId,
  ) {
    return _guard(() async {
      final result = await _local.getCountItems(countId);

      return StockCountMapper.itemsToEntityList(result);
    });
  }

  @override
  Stream<List<StockCountItem>> watchCountItems(int countId) {
    return _local.watchCountItems(countId).map(
          StockCountMapper.itemsToEntityList,
        );
  }

  // =====================================================
  // Workflow
  // =====================================================

  @override
  Future<Either<Exception, bool>> startCount({
    required int countId,
    required String countedBy,
  }) {
    return _guard(() async {
      return await _local.startCount(
            countId: countId,
            countedBy: countedBy,
          ) >
          0;
    });
  }

  @override
  Future<Either<Exception, bool>> completeCount({
    required int countId,
  }) {
    return _guard(() async {
      return await _local.completeCount(countId) > 0;
    });
  }

  @override
  Future<Either<Exception, bool>> approveCount({
    required int countId,
    required String approvedBy,
  }) {
    return _guard(() async {
      return await _local.approveCount(
            countId: countId,
            approvedBy: approvedBy,
          ) >
          0;
    });
  }

  @override
  Future<Either<Exception, bool>> cancelCount({
    required int countId,
  }) {
    return _guard(() async {
      return await _local.cancelCount(countId) > 0;
    });
  }

  @override
  Future<Either<Exception, bool>> applyCount({
    required int countId,
    required String appliedBy,
  }) {
    return _guard(() async {
      return await _local.applyCount(
            countId: countId,
            appliedBy: appliedBy,
          ) >
          0;
    });
  }

  // =====================================================
  // Statistics
  // =====================================================

  @override
  Future<Either<Exception, int>> getCountItemsCount(int countId) {
    return _guard(
      () => _local.getCountItemsCount(countId),
    );
  }

  @override
  Future<Either<Exception, int>> getCountedItemsCount(int countId) {
    return _guard(
      () => _local.getCountedItemsCount(countId),
    );
  }

  @override
  Future<Either<Exception, int>> getPendingItemsCount(int countId) {
    return _guard(
      () => _local.getPendingItemsCount(countId),
    );
  }

  @override
  Future<Map<int, String>> productNames(int countId) => _local.productNames(countId);

  @override
  Future<List<CountStore>> activeStores() => _local.activeStores();
}
