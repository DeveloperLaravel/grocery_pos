
import '../models/stock_transfer_item_model.dart';
import '../models/stock_transfer_model.dart';

abstract class StockTransfersLocalDataSource {
  // =====================================================
  // Create
  // =====================================================

  Future<int> createTransfer({
    required String transferNumber,
    required int fromStoreId,
    required int toStoreId,
    required DateTime transferDate,
    DateTime? expectedArrivalDate,
    String? note,
    int? createdBy,
  });

  // =====================================================
  // Items CRUD
  // =====================================================

  Future<int> addTransferItem({
    required int transferId,
    required int productId,
    int? productUnitId,
    required String unitName,
    required double enteredQuantity,
    double conversionFactor,
    double unitCost,
    String? note,
  });

  Future<bool> updateTransferItem({
    required int itemId,
    required double enteredQuantity,
    required double unitCost,
    String? note,
  });

  Future<bool> removeTransferItem(int itemId);

  // =====================================================
  // Workflow
  // =====================================================

  Future<void> approveTransfer({
    required int transferId,
    int? approvedBy,
  });

  Future<void> shipTransfer({
    required int transferId,
    int? shippedBy,
    DateTime? shippedAt,
  });

  Future<void> receiveTransferItem({
    required int itemId,
    required double receivedEnteredQuantity,
    int? receivedBy,
    DateTime? receivedAt,
    String? note,
  });

  Future<void> cancelTransfer(int transferId);

  Future<bool> deleteDraftTransfer(int transferId);

  // =====================================================
  // Queries
  // =====================================================

  Future<List<StockTransferModel>> getAllTransfers();

  Future<StockTransferModel?> getTransferById(int id);

  Future<StockTransferModel?> getTransferByNumber(String number);

  Future<List<StockTransferItemModel>> getTransferItems(
    int transferId,
  );

  Future<List<StockTransferModel>> getTransfersByStatus(
    String status,
  );

  Future<List<StockTransferModel>> getTransfersByStore(
    int storeId,
  );

  // =====================================================
  // Watch
  // =====================================================

  Stream<List<StockTransferModel>> watchAllTransfers();

  Stream<List<StockTransferModel>> watchTransfersByStatus(
    String status,
  );

  Stream<List<StockTransferItemModel>> watchTransferItems(
    int transferId,
  );

  // =====================================================
  // Statistics
  // =====================================================

  Future<int> countTransfers();

  Future<int> countTransfersByStatus(String status);
}
