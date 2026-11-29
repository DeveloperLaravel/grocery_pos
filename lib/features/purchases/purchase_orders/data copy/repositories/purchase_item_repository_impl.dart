
import 'package:injectable/injectable.dart';

import '../../domain/entities/purchase_item.dart';
import '../../domain/repositories/purchase_item_repository.dart';
import '../datasources/local/purchase_item_local_repository.dart';

@LazySingleton(as: PurchaseItemRepository)
class PurchaseItemRepositoryImpl
    implements PurchaseItemRepository {
  final PurchaseItemLocalRepository _localRepository;

  PurchaseItemRepositoryImpl(this._localRepository);

  @override
  Future<List<PurchaseItem>> getAllPurchaseItems() {
    return _localRepository.getAllPurchaseItems();
  }

  @override
  Future<PurchaseItem?> getPurchaseItemById(int id) {
    return _localRepository.getPurchaseItemById(id);
  }

  @override
  Future<List<PurchaseItem>> getItemsByPurchaseOrderId(
    int purchaseOrderId,
  ) {
    return _localRepository.getItemsByPurchaseOrderId(
      purchaseOrderId,
    );
  }

  @override
  Stream<List<PurchaseItem>> watchItemsByPurchaseOrderId(
    int purchaseOrderId,
  ) {
    return _localRepository.watchItemsByPurchaseOrderId(
      purchaseOrderId,
    );
  }

  @override
  Future<List<PurchaseItem>> getItemsByProductId(int productId) {
    return _localRepository.getItemsByProductId(productId);
  }

  @override
  Stream<List<PurchaseItem>> watchItemsByProductId(int productId) {
    return _localRepository.watchItemsByProductId(productId);
  }

  @override
  Future<int> insertPurchaseItem(PurchaseItem item) {
    return _localRepository.insertPurchaseItem(item);
  }

  @override
  Future<void> insertPurchaseItems(List<PurchaseItem> items) {
    return _localRepository.insertPurchaseItems(items);
  }

  @override
  Future<bool> updatePurchaseItem(int id, PurchaseItem item) {
    return _localRepository.updatePurchaseItem(id, item);
  }

  @override
  Future<int> deletePurchaseItem(int id) {
    return _localRepository.deletePurchaseItem(id);
  }

  @override
  Future<int> deleteItemsByPurchaseOrderId(int purchaseOrderId) {
    return _localRepository.deleteItemsByPurchaseOrderId(
      purchaseOrderId,
    );
  }

  @override
  Future<int> deleteItemsByProductId(int productId) {
    return _localRepository.deleteItemsByProductId(productId);
  }

  @override
  Future<int> getPurchaseItemsCount(int purchaseOrderId) {
    return _localRepository.getPurchaseItemsCount(purchaseOrderId);
  }

  @override
  Future<int> getDistinctProductsCount(int purchaseOrderId) {
    return _localRepository.getDistinctProductsCount(
      purchaseOrderId,
    );
  }

  @override
  Future<double> getTotalQuantity(int purchaseOrderId) {
    return _localRepository.getTotalQuantity(purchaseOrderId);
  }

  @override
  Future<double> getTotalBaseQuantity(int purchaseOrderId) {
    return _localRepository.getTotalBaseQuantity(purchaseOrderId);
  }

  @override
  Future<double> getPurchaseOrderItemsTotal(int purchaseOrderId) {
    return _localRepository.getPurchaseOrderItemsTotal(
      purchaseOrderId,
    );
  }

  @override
  Future<int> getProductPurchaseCount(int productId) {
    return _localRepository.getProductPurchaseCount(productId);
  }

  @override
  Future<double> getProductTotalPurchasedQuantity(int productId) {
    return _localRepository.getProductTotalPurchasedQuantity(
      productId,
    );
  }

  @override
  Future<bool> isProductInPurchaseOrder({
    required int purchaseOrderId,
    required int productId,
  }) {
    return _localRepository.isProductInPurchaseOrder(
      purchaseOrderId: purchaseOrderId,
      productId: productId,
    );
  }

  @override
  Future<bool> purchaseItemExists(int id) {
    return _localRepository.purchaseItemExists(id);
  }
}
