
import '../../../domain/entities/purchase_item.dart';

abstract class PurchaseItemLocalRepository {
  Future<List<PurchaseItem>> getAllPurchaseItems();

  Future<PurchaseItem?> getPurchaseItemById(int id);

  Future<List<PurchaseItem>> getItemsByPurchaseOrderId(
    int purchaseOrderId,
  );

  Stream<List<PurchaseItem>> watchItemsByPurchaseOrderId(
    int purchaseOrderId,
  );

  Future<List<PurchaseItem>> getItemsByProductId(
    int productId,
  );

  Stream<List<PurchaseItem>> watchItemsByProductId(
    int productId,
  );

  Future<int> insertPurchaseItem(PurchaseItem item);

  Future<void> insertPurchaseItems(List<PurchaseItem> items);

  Future<bool> updatePurchaseItem(int id, PurchaseItem item);

  Future<int> deletePurchaseItem(int id);

  Future<int> deleteItemsByPurchaseOrderId(int purchaseOrderId);

  Future<int> deleteItemsByProductId(int productId);

  Future<int> getPurchaseItemsCount(int purchaseOrderId);

  Future<int> getDistinctProductsCount(int purchaseOrderId);

  Future<double> getTotalQuantity(int purchaseOrderId);

  Future<double> getTotalBaseQuantity(int purchaseOrderId);

  Future<double> getPurchaseOrderItemsTotal(int purchaseOrderId);

  Future<int> getProductPurchaseCount(int productId);

  Future<double> getProductTotalPurchasedQuantity(int productId);

  Future<bool> isProductInPurchaseOrder({
    required int purchaseOrderId,
    required int productId,
  });

  Future<bool> purchaseItemExists(int id);
}
