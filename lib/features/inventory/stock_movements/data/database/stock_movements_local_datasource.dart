
import '../models/stock_movement_model.dart';

abstract class StockMovementsLocalDataSource {
  Future<int> recordMovement({
    required int storeId,
    required int productId,
    int? productUnitId,
    required String movementNumber,
    required String movementType,
    String? referenceType,
    int? referenceId,
    required double enteredQuantity,
    double? conversionFactor,
    String? unitName,
    double? unitCost,
    String? note,
    int? createdBy,
    DateTime? movementDate,
    bool? adjustmentIsIncoming,
  });

  Future<bool> transferStock({
    required int fromStoreId,
    required int toStoreId,
    required int productId,
    int? productUnitId,
    required double enteredQuantity,
    double? conversionFactor,
    String? unitName,
    required String movementNumber,
    double? unitCost,
    int? createdBy,
    String? note,
    DateTime? movementDate,
  });

  Future<List<StockMovementModel>> getAllMovements({
    int? limit,
    int? offset,
  });

  Future<StockMovementModel?> getMovementById(int id);

  Future<StockMovementModel?> getMovementByNumber(String number);

  Future<List<StockMovementModel>> getMovementsByProduct(
    int productId, {
    int? limit,
    int? offset,
  });

  Future<List<StockMovementModel>> getMovementsByStore(
    int storeId, {
    int? limit,
    int? offset,
  });

  Future<List<StockMovementModel>> getMovementsByType(String type);

  Future<List<StockMovementModel>> getMovementsByReference({
    required String referenceType,
    required int referenceId,
  });

  Future<List<StockMovementModel>> getMovementsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
    int? storeId,
    int? productId,
  });

  Stream<List<StockMovementModel>> watchAllMovements();

  Stream<List<StockMovementModel>> watchMovementsByProduct(int productId);

  Stream<List<StockMovementModel>> watchMovementsByStore(int storeId);

  Future<int> countMovements();

  Future<int> countMovementsByStore(int storeId);

  Future<int> countMovementsByProduct(int productId);

  Future<int> countMovementsByType(String type);

  Future<double> getCurrentStock({
    required int storeId,
    required int productId,
  });

  Future<double> getAvailableStock({
    required int storeId,
    required int productId,
  });

  Future<double> getAverageCost({
    required int storeId,
    required int productId,
  });
}
