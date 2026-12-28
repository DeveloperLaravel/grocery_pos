import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/purchases/purchase_items_dao.dart';
import '../../../../../core/database/daos/purchases/purchase_orders_dao.dart';

import '../mappers/purchase_order_mapper.dart';
import '../models/purchase_order_model.dart';
import '../models/purchase_item_model.dart';

abstract class PurchaseOrdersLocalDataSource {
  Future<int> insertOrder({
    required PurchaseOrdersCompanion order,
    required List<PurchaseItemsCompanion> items,
  });

  Future<bool> updateOrder(
    int id,
    PurchaseOrdersCompanion order,
  );

  Future<int> deleteOrder(int id);

  Future<PurchaseOrderModel?> getOrderById(int id);

  Future<List<PurchaseOrderModel>> getAllOrders();

  Stream<List<PurchaseOrderModel>> watchAllOrders();

  Future<List<PurchaseOrderModel>> getOrdersBySupplier(
    int supplierId,
  );

  Stream<List<PurchaseOrderModel>> watchOrdersBySupplier(
    int supplierId,
  );

  Future<List<PurchaseOrderModel>> getOrdersByStatus(
    String status,
  );

  Future<List<PurchaseItemModel>> getOrderItems(
    int orderId,
  );

  Stream<List<PurchaseItemModel>> watchOrderItems(
    int orderId,
  );

  Future<bool> updateOrderItem(
    int id,
    PurchaseItemsCompanion item,
  );

  Future<int> deleteOrderItem(int id);

  Future<int> deleteItemsByOrderId(int orderId);

  Future<int> getPurchaseItemsCount(int orderId);

  Future<double> getPurchaseOrderItemsTotal(int orderId);
}

@LazySingleton(as: PurchaseOrdersLocalDataSource)
class PurchaseOrdersLocalDataSourceImpl
    implements PurchaseOrdersLocalDataSource {
  final PurchaseOrdersDao _ordersDao;
  final PurchaseItemsDao _itemsDao;

  PurchaseOrdersLocalDataSourceImpl(
    this._ordersDao,
    this._itemsDao,
  );

  // =====================================================
  // INSERT ORDER WITH ITEMS
  // =====================================================

  @override
  Future<int> insertOrder({
    required PurchaseOrdersCompanion order,
    required List<PurchaseItemsCompanion> items,
  }) {
    return _ordersDao.insertOrderWithItems(
      order: order,
      items: items,
    );
  }

  // =====================================================
  // UPDATE ORDER
  // =====================================================

  @override
  Future<bool> updateOrder(
    int id,
    PurchaseOrdersCompanion order,
  ) {
    return _ordersDao.updateOrder(id, order);
  }

  // =====================================================
  // DELETE ORDER
  // =====================================================

  @override
  Future<int> deleteOrder(int id) {
    return _ordersDao.deleteOrder(id);
  }

  // =====================================================
  // GET BY ID WITH ITEMS
  // =====================================================

  @override
  Future<PurchaseOrderModel?> getOrderById(int id) async {
    final order = await _ordersDao.getOrderById(id);

    if (order == null) return null;

    final items = await _itemsDao.getItemsByPurchaseOrderId(id);

    return PurchaseOrderMapper.orderFromDb(
      order,
      items: PurchaseOrderMapper.itemsFromDb(items),
    );
  }

  // =====================================================
  // GET ALL
  // =====================================================

  @override
  Future<List<PurchaseOrderModel>> getAllOrders() async {
    final orders = await _ordersDao.getAllOrders();

    return PurchaseOrderMapper.ordersFromDb(orders);
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

  @override
  Stream<List<PurchaseOrderModel>> watchAllOrders() {
    return _ordersDao.watchAllOrders().map(
          PurchaseOrderMapper.ordersFromDb,
        );
  }

  // =====================================================
  // GET BY SUPPLIER
  // =====================================================

  @override
  Future<List<PurchaseOrderModel>> getOrdersBySupplier(
    int supplierId,
  ) async {
    final orders = await _ordersDao.getOrdersBySupplier(
      supplierId,
    );

    return PurchaseOrderMapper.ordersFromDb(orders);
  }

  // =====================================================
  // WATCH BY SUPPLIER
  // =====================================================

  @override
  Stream<List<PurchaseOrderModel>> watchOrdersBySupplier(
    int supplierId,
  ) {
    return _ordersDao
        .watchOrdersBySupplier(supplierId)
        .map(PurchaseOrderMapper.ordersFromDb);
  }

  // =====================================================
  // GET BY STATUS
  // =====================================================

  @override
  Future<List<PurchaseOrderModel>> getOrdersByStatus(
    String status,
  ) async {
    final orders = await _ordersDao.getOrdersByStatus(
      status,
    );

    return PurchaseOrderMapper.ordersFromDb(orders);
  }

  // =====================================================
  // GET ITEMS
  // =====================================================

  @override
  Future<List<PurchaseItemModel>> getOrderItems(
    int orderId,
  ) async {
    final items = await _itemsDao.getItemsByPurchaseOrderId(
      orderId,
    );

    return PurchaseOrderMapper.itemsFromDb(items);
  }

  // =====================================================
  // WATCH ITEMS
  // =====================================================

  @override
  Stream<List<PurchaseItemModel>> watchOrderItems(
    int orderId,
  ) {
    return _itemsDao
        .watchItemsByPurchaseOrderId(orderId)
        .map(PurchaseOrderMapper.itemsFromDb);
  }

  // =====================================================
  // UPDATE ITEM
  // =====================================================

  @override
  Future<bool> updateOrderItem(
    int id,
    PurchaseItemsCompanion item,
  ) {
    return _itemsDao.updatePurchaseItem(id, item);
  }

  // =====================================================
  // DELETE ITEM
  // =====================================================

  @override
  Future<int> deleteOrderItem(int id) {
    return _itemsDao.deletePurchaseItem(id);
  }

  // =====================================================
  // DELETE ITEMS BY ORDER
  // =====================================================

  @override
  Future<int> deleteItemsByOrderId(int orderId) {
    return _itemsDao.deleteItemsByPurchaseOrderId(orderId);
  }

  // =====================================================
  // COUNT
  // =====================================================

  @override
  Future<int> getPurchaseItemsCount(int orderId) {
    return _itemsDao.getPurchaseItemsCount(orderId);
  }

  // =====================================================
  // TOTAL
  // =====================================================

  @override
  Future<double> getPurchaseOrderItemsTotal(int orderId) {
    return _itemsDao.getPurchaseOrderItemsTotal(orderId);
  }
}
