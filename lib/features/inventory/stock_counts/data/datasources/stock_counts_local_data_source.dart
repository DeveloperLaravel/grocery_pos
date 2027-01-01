import '../../domain/entities/count_store.dart';
import '../models/stock_count_item_model.dart';
import '../models/stock_count_model.dart';

abstract class StockCountsLocalDataSource {
  // Counts CRUD

  Future<int> createCount({
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
    String? createdBy,
  });

  Future<bool> updateCount({
    required int id,
    required String countNumber,
    required int storeId,
    required DateTime countDate,
    required bool isBlindCount,
    required bool freezeStock,
    String? note,
  });

  Future<int> deleteCount(int id);

  // Queries

  Future<StockCountModel?> getCountById(int id);

  Future<StockCountModel?> getCountByNumber(String number);

  Future<StockCountModel> getCountDetails(int id);

  Future<List<StockCountModel>> getAllCounts();

  Future<List<StockCountModel>> getCountsByStore(int storeId);

  Future<List<StockCountModel>> getCountsByStatus(String status);

  Future<List<StockCountModel>> getCountsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  // Watch

  Stream<List<StockCountModel>> watchAllCounts();

  Stream<StockCountModel?> watchCountById(int id);

  Stream<List<StockCountModel>> watchCountsByStore(int storeId);

  // Items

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
    double unitCost,
    String? note,
  });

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
  });

  Future<int> deleteCountItem(int id);

  Future<int> deleteCountItems(int countId);

  Future<StockCountItemModel?> getCountItemById(int id);

  Future<List<StockCountItemModel>> getCountItems(int countId);

  Stream<List<StockCountItemModel>> watchCountItems(int countId);

  // Workflow

  Future<int> startCount({
    required int countId,
    required String countedBy,
  });

  Future<int> completeCount(int countId);

  Future<int> approveCount({
    required int countId,
    required String approvedBy,
  });

  Future<int> cancelCount(int countId);

  Future<int> applyCount({
    required int countId,
    required String appliedBy,
  });

  // Statistics

  Future<int> getCountItemsCount(int countId);

  Future<int> getCountedItemsCount(int countId);

  Future<int> getPendingItemsCount(int countId);

  Future<Map<int, String>> productNames(int countId);

  Future<List<CountStore>> activeStores();
}
