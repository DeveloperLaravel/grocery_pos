import '../entities/count_store.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/stock_count.dart';
import '../entities/stock_count_item.dart';

abstract class StockCountsRepository {
  // =====================================================
  // CRUD
  // =====================================================

  Future<Either<Exception, int>> createCount({
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
    String? createdBy,
  });

  Future<Either<Exception, bool>> updateCount({
    required int id,
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
  });

  Future<Either<Exception, bool>> deleteCount(int id);

  // =====================================================
  // Queries
  // =====================================================

  Future<Either<Exception, StockCount?>> getCountById(int id);

  Future<Either<Exception, StockCount?>> getCountByNumber(
    String countNumber,
  );

  Future<Either<Exception, StockCount>> getCountDetails(int id);

  Future<Either<Exception, List<StockCount>>> getAllCounts();

  Future<Either<Exception, List<StockCount>>> getCountsByStore(
    int storeId,
  );

  Future<Either<Exception, List<StockCount>>> getCountsByStatus(
    StockCountStatus status,
  );

  Future<Either<Exception, List<StockCount>>> getCountsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  // =====================================================
  // Watch
  // =====================================================

  Stream<List<StockCount>> watchAllCounts();

  Stream<StockCount?> watchCountById(int id);

  Stream<List<StockCount>> watchCountsByStore(int storeId);

  // =====================================================
  // Count Items
  // =====================================================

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
    double unitCost,
    String? note,
  });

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
  });

  Future<Either<Exception, bool>> deleteCountItem(int id);

  Future<Either<Exception, bool>> deleteCountItems(int countId);

  Future<Either<Exception, StockCountItem?>> getCountItemById(int id);

  Future<Either<Exception, List<StockCountItem>>> getCountItems(
    int countId,
  );

  Stream<List<StockCountItem>> watchCountItems(int countId);

  // =====================================================
  // Workflow
  // =====================================================

  Future<Either<Exception, bool>> startCount({
    required int countId,
    required String countedBy,
  });

  Future<Either<Exception, bool>> completeCount({
    required int countId,
  });

  Future<Either<Exception, bool>> approveCount({
    required int countId,
    required String approvedBy,
  });

  Future<Either<Exception, bool>> cancelCount({
    required int countId,
  });

  Future<Either<Exception, bool>> applyCount({
    required int countId,
    required String appliedBy,
  });

  // =====================================================
  // Statistics
  // =====================================================

  Future<Either<Exception, int>> getCountItemsCount(int countId);

  Future<Either<Exception, int>> getCountedItemsCount(int countId);

  Future<Either<Exception, int>> getPendingItemsCount(int countId);

  Future<Map<int, String>> productNames(int countId);

  Future<List<CountStore>> activeStores();
}
