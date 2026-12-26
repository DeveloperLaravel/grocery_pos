import 'package:injectable/injectable.dart';
import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/purchases/purchase_items_dao.dart';
import '../mappers/purchase_order_mapper.dart';
import '../../domain/entities/purchase_order.dart';

abstract class PurchaseItemLocalRepository {
  Future<List<PurchaseItem>> getAllPurchaseItems();

  Future<PurchaseItem?> getPurchaseItemById(int id);

  Future<List<PurchaseItem>> getItemsByPurchaseOrderId(int purchaseOrderId);

  Stream<List<PurchaseItem>> watchItemsByPurchaseOrderId(int purchaseOrderId);

  Future<List<PurchaseItem>> getItemsByProductId(int productId);

  Stream<List<PurchaseItem>> watchItemsByProductId(int productId);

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

@LazySingleton(as: PurchaseItemLocalRepository)
class PurchaseItemLocalRepositoryImpl implements PurchaseItemLocalRepository {
  final PurchaseItemsDao _dao;
  PurchaseItemLocalRepositoryImpl(this._dao);
  List<PurchaseItem> _entities(List<PurchaseItemDb> rows) =>
      PurchaseOrderMapper.itemsToEntities(
        PurchaseOrderMapper.itemsFromDb(rows),
      );
  @override
  Future<List<PurchaseItem>> getAllPurchaseItems() =>
      _dao.getAllPurchaseItems().then(_entities);

  @override
  Future<PurchaseItem?> getPurchaseItemById(int id) async {
    final row = await _dao.getPurchaseItemById(id);
    return row == null
        ? null
        : PurchaseOrderMapper.itemToEntity(PurchaseOrderMapper.itemFromDb(row));
  }

  @override
  Future<List<PurchaseItem>> getItemsByPurchaseOrderId(int purchaseOrderId) =>
      _dao.getItemsByPurchaseOrderId(purchaseOrderId).then(_entities);

  @override
  Stream<List<PurchaseItem>> watchItemsByPurchaseOrderId(int purchaseOrderId) =>
      _dao.watchItemsByPurchaseOrderId(purchaseOrderId).map(_entities);

  @override
  Future<List<PurchaseItem>> getItemsByProductId(int productId) =>
      _dao.getItemsByProductId(productId).then(_entities);

  @override
  Stream<List<PurchaseItem>> watchItemsByProductId(int productId) =>
      _dao.watchItemsByProductId(productId).map(_entities);

  @override
  Future<int> insertPurchaseItem(PurchaseItem item) =>
      _dao.insertPurchaseItem(PurchaseOrderMapper.itemToCompanion(item));

  @override
  Future<void> insertPurchaseItems(List<PurchaseItem> items) =>
      _dao.insertPurchaseItems(
        items.map(PurchaseOrderMapper.itemToCompanion).toList(),
      );

  @override
  Future<bool> updatePurchaseItem(int id, PurchaseItem item) =>
      _dao.updatePurchaseItem(id, PurchaseOrderMapper.itemToCompanion(item));

  @override
  Future<int> deletePurchaseItem(int id) => _dao.deletePurchaseItem(id);

  @override
  Future<int> deleteItemsByPurchaseOrderId(int purchaseOrderId) =>
      _dao.deleteItemsByPurchaseOrderId(purchaseOrderId);

  @override
  Future<int> deleteItemsByProductId(int productId) =>
      _dao.deleteItemsByProductId(productId);

  @override
  Future<int> getPurchaseItemsCount(int purchaseOrderId) =>
      _dao.getPurchaseItemsCount(purchaseOrderId);

  @override
  Future<int> getDistinctProductsCount(int purchaseOrderId) =>
      _dao.getDistinctProductsCount(purchaseOrderId);

  @override
  Future<double> getTotalQuantity(int purchaseOrderId) =>
      _dao.getTotalQuantity(purchaseOrderId);

  @override
  Future<double> getTotalBaseQuantity(int purchaseOrderId) =>
      _dao.getTotalBaseQuantity(purchaseOrderId);

  @override
  Future<double> getPurchaseOrderItemsTotal(int purchaseOrderId) =>
      _dao.getPurchaseOrderItemsTotal(purchaseOrderId);

  @override
  Future<int> getProductPurchaseCount(int productId) =>
      _dao.getProductPurchaseCount(productId);

  @override
  Future<double> getProductTotalPurchasedQuantity(int productId) =>
      _dao.getProductTotalPurchasedQuantity(productId);

  @override
  Future<bool> isProductInPurchaseOrder({
    required int purchaseOrderId,
    required int productId,
  }) => _dao.isProductInPurchaseOrder(
    purchaseOrderId: purchaseOrderId,
    productId: productId,
  );

  @override
  Future<bool> purchaseItemExists(int id) => _dao.purchaseItemExists(id);
}
