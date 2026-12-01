
import 'package:fpdart/fpdart.dart';

import '../entities/stock_adjustment.dart';
import '../entities/stock_adjustment_item.dart';

abstract class StockAdjustmentsRepository {
  // =====================================================
  // Adjustment CRUD
  // =====================================================

  Future<Either<Exception, int>> createAdjustment(
    StockAdjustment adjustment,
  );

  Future<Either<Exception, bool>> updateAdjustment(
    StockAdjustment adjustment,
  );

  Future<Either<Exception, int>> deleteAdjustment(int id);

  Future<Either<Exception, StockAdjustment?>> getAdjustmentById(
    int id,
  );

  Future<Either<Exception, StockAdjustment?>> getAdjustmentByNumber(
    String number,
  );

  Future<Either<Exception, List<StockAdjustment>>> getAllAdjustments();

  Future<Either<Exception, List<StockAdjustment>>> getAdjustmentsByStore(
    int storeId,
  );

  Future<Either<Exception, List<StockAdjustment>>> getAdjustmentsByStatus(
    String status,
  );

  Stream<List<StockAdjustment>> watchAllAdjustments();

  Stream<List<StockAdjustment>> watchAdjustmentsByStore(int storeId);

  // =====================================================
  // Items
  // =====================================================

  Future<Either<Exception, List<StockAdjustmentItem>>> getAdjustmentItems(
    int adjustmentId,
  );

  Stream<List<StockAdjustmentItem>> watchAdjustmentItems(
    int adjustmentId,
  );

  Future<Either<Exception, int>> addAdjustmentItem(
    StockAdjustmentItem item,
  );

  Future<Either<Exception, bool>> updateAdjustmentItem(
    StockAdjustmentItem item,
  );

  Future<Either<Exception, int>> deleteAdjustmentItem(int itemId);

  Future<Either<Exception, Unit>> replaceAdjustmentItems({
    required int adjustmentId,
    required List<StockAdjustmentItem> items,
  });

  // =====================================================
  // Workflow
  // =====================================================

  Future<Either<Exception, bool>> approveAdjustment({
    required int id,
    String? approvedBy,
  });

  Future<Either<Exception, bool>> applyAdjustment({
    required int id,
    String? appliedBy,
  });

  Future<Either<Exception, bool>> cancelAdjustment(int id);
}