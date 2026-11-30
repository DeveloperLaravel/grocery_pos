
import 'package:fpdart/fpdart.dart';

import '../entities/stock_movement.dart';

abstract class StockMovementsRepository {
  // =====================================================
  // Record Movement
  // =====================================================

  Future<Either<Exception, int>> recordMovement({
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

  // =====================================================
  // Transfer Stock
  // =====================================================

  Future<Either<Exception, bool>> transferStock({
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

  // =====================================================
  // Read
  // =====================================================

  Future<Either<Exception, List<StockMovement>>> getAllMovements({
    int? limit,
    int? offset,
  });

  Future<Either<Exception, StockMovement?>> getMovementById(int id);

  Future<Either<Exception, StockMovement?>> getMovementByNumber(
    String number,
  );

  Future<Either<Exception, List<StockMovement>>> getMovementsByProduct(
    int productId, {
    int? limit,
    int? offset,
  });

  Future<Either<Exception, List<StockMovement>>> getMovementsByStore(
    int storeId, {
    int? limit,
    int? offset,
  });

  Future<Either<Exception, List<StockMovement>>> getMovementsByType(
    String type,
  );

  Future<Either<Exception, List<StockMovement>>> getMovementsByReference({
    required String referenceType,
    required int referenceId,
  });

  Future<Either<Exception, List<StockMovement>>> getMovementsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
    int? storeId,
    int? productId,
  });

  // =====================================================
  // Watch
  // =====================================================

  Stream<Either<Exception, List<StockMovement>>> watchAllMovements();

  Stream<Either<Exception, List<StockMovement>>> watchMovementsByProduct(
    int productId,
  );

  Stream<Either<Exception, List<StockMovement>>> watchMovementsByStore(
    int storeId,
  );

  // =====================================================
  // Statistics
  // =====================================================

  Future<Either<Exception, int>> countMovements();

  Future<Either<Exception, int>> countMovementsByStore(int storeId);

  Future<Either<Exception, int>> countMovementsByProduct(int productId);

  Future<Either<Exception, int>> countMovementsByType(String type);

  // =====================================================
  // Stock Balance
  // =====================================================

  Future<Either<Exception, double>> getCurrentStock({
    required int storeId,
    required int productId,
  });

  Future<Either<Exception, double>> getAvailableStock({
    required int storeId,
    required int productId,
  });

  Future<Either<Exception, double>> getAverageCost({
    required int storeId,
    required int productId,
  });
}
