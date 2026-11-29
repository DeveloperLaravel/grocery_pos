
import 'package:injectable/injectable.dart';

import '../../../../core/database/app_database.dart';
import '../../../domain/entities/purchase_item.dart';
import '../../mappers/purchase_item_mapper.dart';
import 'purchase_item_local_repository.dart';

@LazySingleton(as: PurchaseItemLocalRepository)
class PurchaseItemLocalRepositoryImpl
    implements PurchaseItemLocalRepository {
  final AppDatabase _database;

  PurchaseItemLocalRepositoryImpl(this._database);

  // =========================================================
  // GET ALL
  // =========================================================

  @override
  Future<List<PurchaseItem>> getAllPurchaseItems() async {
    final result =
        await _database.purchaseItemsDao.getAllPurchaseItems();

    return PurchaseItemMapper.fromDbList(result);
  }

  // =========================================================
  // GET BY ID
  // =========================================================

  @override
  Future<PurchaseItem?> getPurchaseItemById(int id) async {
    final result =
        await _database.purchaseItemsDao.getPurchaseItemById(id);

    if (result == null) return null;

    return PurchaseItemMapper.fromDb(result);
  }

  // =========================================================
  // GET BY PURCHASE ORDER
  // =========================================================

  @override
  Future<List<PurchaseItem>> getItemsByPurchaseOrderId(
    int purchaseOrderId,
  ) async {
    final result = await _database.purchaseItemsDao
        .getItemsByPurchaseOrderId(purchaseOrderId);

    return PurchaseItemMapper.fromDbList(result);
  }

  // =========================================================
  // WATCH BY PURCHASE ORDER
  // =========================================================

  @override
  Stream<List<PurchaseItem>> watchItemsByPurchaseOrderId(
    int purchaseOrderId,
  ) {
    return _database.purchaseItemsDao
        .watchItemsByPurchaseOrderId(purchaseOrderId)
        .map(PurchaseItemMapper.fromDbList);
  }

  // =========================================================
  // GET BY PRODUCT
  // =========================================================

  @override
  Future<List<PurchaseItem>> getItemsByProductId(
    int productId,
  ) async {
    final result =
        await _database.purchaseItemsDao.getItemsByProductId(productId);

    return PurchaseItemMapper.fromDbList(result);
  }

  // =========================================================
  // WATCH BY PRODUCT
  // =========================================================

  @override
  Stream<List<PurchaseItem>> watchItemsByProductId(
    int productId,
  ) {
    return _database.purchaseItemsDao
        .watchItemsByProductId(productId)
        .map(PurchaseItemMapper.fromDbList);
  }

  // =========================================================
  // INSERT
  // =========================================================

  @override
  Future<int> insertPurchaseItem(PurchaseItem item) {
    final companion =
        PurchaseItemMapper.toInsertCompanion(item);

    return _database.purchaseItemsDao
        .insertPurchaseItem(companion);
  }

  // =========================================================
  // INSERT MANY
  // =========================================================

  @override
  Future<void> insertPurchaseItems(
    List<PurchaseItem> items,
  ) {
    final companions = items
        .map(PurchaseItemMapper.toInsertCompanion)
        .toList();

    return _database.purchaseItemsDao
        .insertPurchaseItems(companions);
  }

  // =========================================================
  // UPDATE
  // =========================================================

  @override
  Future<bool> updatePurchaseItem(
    int id,
    PurchaseItem item,
  ) {
    final companion =
        PurchaseItemMapper.toUpdateCompanion(item);

    return _database.purchaseItemsDao
        .updatePurchaseItem(id, companion);
  }

  // =========================================================
  // DELETE
  // =========================================================

  @override
  Future<int> deletePurchaseItem(int id) {
    return _database.purchaseItemsDao.deletePurchaseItem(id);
  }

  // =========================================================
  // DELETE BY PURCHASE ORDER
  // =========================================================

  @override
  Future<int> deleteItemsByPurchaseOrderId(
    int purchaseOrderId,
  ) {
    return _database.purchaseItemsDao
        .deleteItemsByPurchaseOrderId(purchaseOrderId);
  }

  // =========================================================
  // DELETE BY PRODUCT
  // =========================================================

  @override
  Future<int> deleteItemsByProductId(int productId) {
    return _database.purchaseItemsDao
        .deleteItemsByProductId(productId);
  }

  // =========================================================
  // STATISTICS
  // =========================================================

  @override
  Future<int> getPurchaseItemsCount(int purchaseOrderId) {
    return _database.purchaseItemsDao
        .getPurchaseItemsCount(purchaseOrderId);
  }

  @override
  Future<int> getDistinctProductsCount(int purchaseOrderId) {
    return _database.purchaseItemsDao
        .getDistinctProductsCount(purchaseOrderId);
  }

  @override
  Future<double> getTotalQuantity(int purchaseOrderId) {
    return _database.purchaseItemsDao
        .getTotalQuantity(purchaseOrderId);
  }

  @override
  Future<double> getTotalBaseQuantity(int purchaseOrderId) {
    return _database.purchaseItemsDao
        .getTotalBaseQuantity(purchaseOrderId);
  }

  @override
  Future<double> getPurchaseOrderItemsTotal(int purchaseOrderId) {
    return _database.purchaseItemsDao
        .getPurchaseOrderItemsTotal(purchaseOrderId);
  }

  @override
  Future<int> getProductPurchaseCount(int productId) {
    return _database.purchaseItemsDao
        .getProductPurchaseCount(productId);
  }

  @override
  Future<double> getProductTotalPurchasedQuantity(int productId) {
    return _database.purchaseItemsDao
        .getProductTotalPurchasedQuantity(productId);
  }

  // =========================================================
  // CHECK
  // =========================================================

  @override
  Future<bool> isProductInPurchaseOrder({
    required int purchaseOrderId,
    required int productId,
  }) {
    return _database.purchaseItemsDao.isProductInPurchaseOrder(
      purchaseOrderId: purchaseOrderId,
      productId: productId,
    );
  }

  @override
  Future<bool> purchaseItemExists(int id) {
    return _database.purchaseItemsDao.purchaseItemExists(id);
  }
}
