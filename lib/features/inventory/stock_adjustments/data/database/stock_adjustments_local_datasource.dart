
import '../..//domain/entities/stock_adjustment.dart';
import '../..//domain/entities/stock_adjustment_item.dart';

abstract class StockAdjustmentsLocalDataSource {
  // Adjustment CRUD

  Future<int> createAdjustment(StockAdjustment adjustment);

  Future<bool> updateAdjustment(StockAdjustment adjustment);

  Future<int> deleteAdjustment(int id);

  Future<StockAdjustment?> getAdjustmentById(int id);

  Future<StockAdjustment?> getAdjustmentByNumber(String number);

  Future<List<StockAdjustment>> getAllAdjustments();

  Future<List<StockAdjustment>> getAdjustmentsByStore(int storeId);

  Future<List<StockAdjustment>> getAdjustmentsByStatus(String status);

  Stream<List<StockAdjustment>> watchAllAdjustments();

  Stream<List<StockAdjustment>> watchAdjustmentsByStore(int storeId);

  // Adjustment Items

  Future<List<StockAdjustmentItem>> getAdjustmentItems(
    int adjustmentId,
  );

  Stream<List<StockAdjustmentItem>> watchAdjustmentItems(
    int adjustmentId,
  );

  Future<int> addAdjustmentItem(StockAdjustmentItem item);

  Future<bool> updateAdjustmentItem(StockAdjustmentItem item);

  Future<int> deleteAdjustmentItem(int itemId);

  Future<void> replaceAdjustmentItems({
    required int adjustmentId,
    required List<StockAdjustmentItem> items,
  });

  // Workflow

  Future<bool> approveAdjustment({
    required int id,
    String? approvedBy,
  });

  Future<bool> applyAdjustment({
    required int id,
    String? appliedBy,
  });

  Future<bool> cancelAdjustment(int id);
}