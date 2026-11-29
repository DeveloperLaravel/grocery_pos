
import '../entities/purchase_item.dart';

abstract class PurchaseItemRepository {
  // GET ALL
  Future<List<PurchaseItem>> getAllPurchaseItems();

  // GET BY ID
  Future<PurchaseItem?> getPurchaseItemById(int id);

  // GET BY PURCHASE ORDER
  Future<List<PurchaseItem>> getItemsByPurchaseOrderId(
    int purchaseOrderId,
  );

  // WATCH BY PURCHASE ORDER
  Stream<List<PurchaseItem>> watchItemsByPurchaseOrderId(
    int purchaseOrderId,
  );

  // GET BY PRODUCT
  Future<List<PurchaseItem>> getItemsByProductId(
    int productId,
  );

  // WATCH BY PRODUCT
  Stream<List<PurchaseItem>> watchItemsByProductId(
    int productId,
  );

  // INSERT
  Future<int> insertPurchaseItem(PurchaseItem item);

  // INSERT MANY
  Future<void> insertPurchaseItems(
    List<PurchaseItem> items,
  );

  // UPDATE
  Future<bool> updatePurchaseItem(
    int id,
    PurchaseItem item,
  );

  // DELETE
  Future<int> deletePurchaseItem(int id);

  // DELETE BY PURCHASE ORDER
  Future<int> deleteItemsByPurchaseOrderId(
    int purchaseOrderId,
  );

  // DELETE BY PRODUCT
  Future<int> deleteItemsByProductId(int productId);

  // STATISTICS
  Future<int> getPurchaseItemsCount(int purchaseOrderId);

  Future<int> getDistinctProductsCount(int purchaseOrderId);

  Future<double> getTotalQuantity(int purchaseOrderId);

  Future<double> getTotalBaseQuantity(int purchaseOrderId);

  Future<double> getPurchaseOrderItemsTotal(int purchaseOrderId);

  Future<int> getProductPurchaseCount(int productId);

  Future<double> getProductTotalPurchasedQuantity(int productId);

  // CHECK
  Future<bool> isProductInPurchaseOrder({
    required int purchaseOrderId,
    required int productId,
  });

  Future<bool> purchaseItemExists(int id);
}
