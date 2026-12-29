import '../../../../core/utils/return_plan.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/return_entity.dart';
import '../entities/return_item_entity.dart';

abstract class ReturnsRepository {
  // =====================================================
  // RETURNS - CRUD
  // =====================================================

  TaskEither<String, int> createReturn({
    required String returnNumber,
    required int saleId,
    int? customerId,
    String returnType,
    String refundStatus,
    String? reason,
    String? notes,
    int? createdBy,
  });

  TaskEither<String, List<ReturnEntity>> getAllReturns();

  Stream<Either<String, List<ReturnEntity>>> watchAllReturns();

  TaskEither<String, ReturnEntity?> getReturnById(int id);

  Stream<Either<String, ReturnEntity?>> watchReturnById(int id);

  TaskEither<String, List<ReturnEntity>> getReturnsBySaleId(int saleId);

  Stream<Either<String, List<ReturnEntity>>> watchReturnsBySaleId(int saleId);

  TaskEither<String, List<ReturnEntity>> getReturnsByStatus(String status);

  TaskEither<String, ReturnEntity?> getByReturnNumber(String number);

  // =====================================================
  // RETURNS - WORKFLOW
  // =====================================================

  TaskEither<String, Unit> recalculateReturn(int returnId);

  TaskEither<String, Unit> confirmReturn({
    required int returnId,
    required int confirmedBy,
  });

  TaskEither<String, Unit> cancelReturn({
    required int returnId,
    required int cancelledBy,
  });

  TaskEither<String, int> deleteDraftReturn(int returnId);

  TaskEither<String, bool> updateReturnNotes({
    required int returnId,
    String? reason,
    String? notes,
  });

  TaskEither<String, Unit> recordRefund({
    required int returnId,
    required double amount,
    required String operationKey,
    required String method,
    required int? shiftId,
    required int expectedRefundedMillimes,
  });

  // =====================================================
  // RETURNS - STATISTICS
  // =====================================================

  TaskEither<String, int> getReturnsCount();

  TaskEither<String, double> getTotalReturnedAmount();

  // =====================================================
  // RETURN ITEMS - QUERY
  // =====================================================

  TaskEither<String, List<ReturnItemEntity>> getAllItems();

  TaskEither<String, ReturnItemEntity?> getItemById(int id);

  TaskEither<String, List<ReturnItemEntity>> getItemsByReturnId(int returnId);

  Stream<Either<String, List<ReturnItemEntity>>> watchItemsByReturnId(
    int returnId,
  );

  TaskEither<String, List<ReturnItemEntity>> getItemsByProductId(int productId);

  TaskEither<String, List<ReturnItemEntity>> getItemsBySaleItemId(
    int saleItemId,
  );

  // =====================================================
  // RETURN ITEMS - CRUD
  // =====================================================

  TaskEither<String, int> addItem({
    required int returnId,
    required int saleItemId,
    required int productId,
    int? productUnitId,
    required String productName,
    required String unitName,
    required double quantity,
    required double conversionFactor,
    required double baseQuantity,
    required String baseUnit,
    required double unitPrice,
    required double originalQuantity,
    required double originalBaseQuantity,
    double discountPercentage,
    double discountAmount,
    double taxPercentage,
    double taxAmount,
    required double subtotal,
    required double totalAmount,
    String itemCondition,
    String inventoryDisposition,
    bool addedToStock,
    String? reason,
    String? notes,
  });

  TaskEither<String, bool> updateItem({
    required int itemId,
    required double quantity,
    required double conversionFactor,
    required double baseQuantity,
    required double unitPrice,
    required double discountPercentage,
    required double discountAmount,
    required double taxPercentage,
    required double taxAmount,
    required double subtotal,
    required double totalAmount,
    required String itemCondition,
    required String inventoryDisposition,
    String? reason,
    String? notes,
  });

  TaskEither<String, bool> deleteItem(int itemId);

  TaskEither<String, int> deleteItemsByReturnId(int returnId);

  // =====================================================
  // RETURN ITEMS - QUANTITIES
  // =====================================================

  TaskEither<String, double> getPreviouslyReturnedQuantity({
    required int saleItemId,
    required int saleId,
  });

  TaskEither<String, double> getAvailableQuantity({
    required int saleItemId,
    required int saleId,
    required double originalQuantity,
  });

  TaskEither<String, int> getItemsCount(int returnId);

  TaskEither<String, double> getTotalReturnedQuantity(int returnId);

  TaskEither<String, double> getTotalBaseQuantity(int returnId);

  TaskEither<String, double> getTotalAmount(int returnId);
  TaskEither<String, int> draftFromInvoice(
    String invoice,
    String number,
    String disposition,
  );

  TaskEither<String, List<InvoiceOption>> recentInvoices();

  TaskEither<String, ReturnPlan> previewInvoice(String invoice);

  TaskEither<String, int> saveSelection(
    String invoice,
    Map<int, ReturnChoice> choices,
    String reason,
    int expectedTotal,
    int expectedOffset,
  );
}
