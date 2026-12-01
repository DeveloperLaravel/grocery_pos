
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/purchase_order.dart';
import '../repositories/purchase_orders_repository.dart';

@lazySingleton
class GetPurchaseOrderItems {
  final PurchaseOrderRepository _repository;

  GetPurchaseOrderItems(this._repository);

  Future<Either<String, List<PurchaseItem>>> call(
    int orderId,
  ) {
    return _repository.getOrderItems(orderId);
  }
}

@lazySingleton
class WatchPurchaseOrderItems {
  final PurchaseOrderRepository _repository;

  WatchPurchaseOrderItems(this._repository);

  Stream<List<PurchaseItem>> call(int orderId) {
    return _repository.watchOrderItems(orderId);
  }
}

@lazySingleton
class UpdatePurchaseOrderItem {
  final PurchaseOrderRepository _repository;

  UpdatePurchaseOrderItem(this._repository);

  Future<Either<String, bool>> call({
    required int id,
    required PurchaseItem item,
  }) {
    return _repository.updateOrderItem(id, item);
  }
}

@injectable
class DeletePurchaseOrderItem {
  final PurchaseOrderRepository _repository;

  DeletePurchaseOrderItem(this._repository);

  Future<Either<String, bool>> call(int id) {
    return _repository.deleteOrderItem(id);
  }
}

@lazySingleton
class DeletePurchaseOrderItems {
  final PurchaseOrderRepository _repository;

  DeletePurchaseOrderItems(this._repository);

  Future<Either<String, int>> call(int orderId) {
    return _repository.deleteItemsByOrderId(orderId);
  }
}
