import 'package:fpdart/fpdart.dart';

import '../entities/purchase_item.dart';
import '../entities/purchase_order.dart';

abstract class PurchaseOrderRepository {
  // Orders

  Future<Either<String, int>> insertOrder(
    PurchaseOrder order,
  );

  Future<Either<String, bool>> updateOrder(
    PurchaseOrder order,
  );

  Future<Either<String, bool>> deleteOrder(int id);

  Future<Either<String, PurchaseOrder?>> getOrderById(
    int id,
  );

  Future<Either<String, List<PurchaseOrder>>> getAllOrders();

  Stream<List<PurchaseOrder>> watchAllOrders();

  Future<Either<String, List<PurchaseOrder>>> getOrdersBySupplier(
    int supplierId,
  );

  Stream<List<PurchaseOrder>> watchOrdersBySupplier(
    int supplierId,
  );

  Future<Either<String, List<PurchaseOrder>>> getOrdersByStatus(
    PurchaseOrderStatus status,
  );

  // Items

  Future<Either<String, List<PurchaseItem>>> getOrderItems(
    int orderId,
  );

  Stream<List<PurchaseItem>> watchOrderItems(
    int orderId,
  );

  Future<Either<String, bool>> updateOrderItem(
    int id,
    PurchaseItem item,
  );

  Future<Either<String, bool>> deleteOrderItem(int id);

  Future<Either<String, int>> deleteItemsByOrderId(
    int orderId,
  );

  // Statistics

  Future<Either<String, int>> getPurchaseItemsCount(
    int orderId,
  );

  Future<Either<String, double>> getPurchaseOrderItemsTotal(
    int orderId,
  );
}
