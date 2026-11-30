
import 'package:fpdart/fpdart.dart';

import '../entities/stock_transfer.dart';
import '../entities/stock_transfer_item.dart';

abstract class StockTransfersRepository {
  // =====================================================
  // Create
  // =====================================================

  Future<Either<Exception, int>> createTransfer({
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

  Future<Either<Exception, int>> addTransferItem({
    required int transferId,
    required int productId,
    int? productUnitId,
    required String unitName,
    required double enteredQuantity,
    double conversionFactor = 1,
    double unitCost = 0,
    String? note,
  });

  Future<Either<Exception, bool>> updateTransferItem({
    required int itemId,
    required double enteredQuantity,
    required double unitCost,
    String? note,
  });

  Future<Either<Exception, bool>> removeTransferItem(
    int itemId,
  );

  // =====================================================
  // Workflow
  // =====================================================

  Future<Either<Exception, Unit>> approveTransfer({
    required int transferId,
    int? approvedBy,
  });

  Future<Either<Exception, Unit>> shipTransfer({
    required int transferId,
    int? shippedBy,
    DateTime? shippedAt,
  });

  Future<Either<Exception, Unit>> receiveTransferItem({
    required int itemId,
    required double receivedEnteredQuantity,
    int? receivedBy,
    DateTime? receivedAt,
    String? note,
  });

  Future<Either<Exception, Unit>> cancelTransfer(
    int transferId,
  );

  Future<Either<Exception, bool>> deleteDraftTransfer(
    int transferId,
  );

  // =====================================================
  // Queries
  // =====================================================

  Future<Either<Exception, List<StockTransfer>>> getAllTransfers();

  Future<Either<Exception, StockTransfer?>> getTransferById(
    int id,
  );

  Future<Either<Exception, StockTransfer?>> getTransferByNumber(
    String number,
  );

  Future<Either<Exception, List<StockTransferItem>>> getTransferItems(
    int transferId,
  );

  Future<Either<Exception, List<StockTransfer>>> getTransfersByStatus(
    String status,
  );

  Future<Either<Exception, List<StockTransfer>>> getTransfersByStore(
    int storeId,
  );

  // =====================================================
  // Watch
  // =====================================================

  Stream<List<StockTransfer>> watchAllTransfers();

  Stream<List<StockTransfer>> watchTransfersByStatus(
    String status,
  );

  Stream<List<StockTransferItem>> watchTransferItems(
    int transferId,
  );

  // =====================================================
  // Statistics
  // =====================================================

  Future<Either<Exception, int>> countTransfers();

  Future<Either<Exception, int>> countTransfersByStatus(
    String status,
  );
}
