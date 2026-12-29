import '../../../../core/utils/return_plan.dart';
import '../models/return_item_model.dart';
import '../models/return_model.dart';

abstract class ReturnsLocalDataSource {
  // Returns
  Future<int> createReturn({
    required String returnNumber,
    required int saleId,
    int? customerId,
    String returnType,
    String refundStatus,
    String? reason,
    String? notes,
    int? createdBy,
  });

  Future<List<ReturnModel>> getAllReturns();
  Stream<List<ReturnModel>> watchAllReturns();

  Future<ReturnModel?> getReturnById(int id);
  Stream<ReturnModel?> watchReturnById(int id);

  Future<List<ReturnModel>> getReturnsBySaleId(int saleId);
  Stream<List<ReturnModel>> watchReturnsBySaleId(int saleId);

  Future<List<ReturnModel>> getReturnsByStatus(String status);
  Future<ReturnModel?> getByReturnNumber(String number);

  Future<void> recalculateReturn(int returnId);

  Future<void> confirmReturn({required int returnId, required int confirmedBy});

  Future<void> cancelReturn({required int returnId, required int cancelledBy});

  Future<int> deleteDraftReturn(int returnId);

  Future<bool> updateReturnNotes({
    required int returnId,
    String? reason,
    String? notes,
  });

  Future<void> recordRefund({
    required int returnId,
    required double amount,
    required String operationKey,
    required String method,
    required int? shiftId,
    required int expectedRefundedMillimes,
  });

  Future<int> getReturnsCount();
  Future<double> getTotalReturnedAmount();

  // Return Items
  Future<List<ReturnItemModel>> getAllItems();
  Future<ReturnItemModel?> getItemById(int id);
  Future<List<ReturnItemModel>> getItemsByReturnId(int returnId);

  Stream<List<ReturnItemModel>> watchItemsByReturnId(int returnId);

  Future<List<ReturnItemModel>> getItemsByProductId(int productId);
  Future<List<ReturnItemModel>> getItemsBySaleItemId(int saleItemId);

  Future<int> addItem({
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

  Future<bool> updateItem({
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

  Future<bool> deleteItem(int itemId);
  Future<int> deleteItemsByReturnId(int returnId);

  Future<double> getPreviouslyReturnedQuantity({
    required int saleItemId,
    required int saleId,
  });

  Future<double> getAvailableQuantity({
    required int saleItemId,
    required int saleId,
    required double originalQuantity,
  });

  Future<int> getItemsCount(int returnId);
  Future<double> getTotalReturnedQuantity(int returnId);
  Future<double> getTotalBaseQuantity(int returnId);
  Future<double> getTotalAmount(int returnId);
  Future<int> draftFromInvoice(
    String invoice,
    String number,
    String disposition,
  );

  Future<List<InvoiceOption>> recentInvoices();

  Future<ReturnPlan> previewInvoice(String invoice);

  Future<int> saveSelection(
    String invoice,
    Map<int, ReturnChoice> choices,
    String reason,
    int expectedTotal,
    int expectedOffset,
  );
}
