import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/purchase_order.dart';
import '../repositories/purchase_orders_repository.dart';

@lazySingleton
class InsertPurchaseOrder {
  final PurchaseOrderRepository _repository;

  InsertPurchaseOrder(this._repository);

  Future<Either<String, int>> call(PurchaseOrder order) {
    return _repository.insertOrder(order);
  }
}

@lazySingleton
class UpdatePurchaseOrder {
  final PurchaseOrderRepository _repository;

  UpdatePurchaseOrder(this._repository);

  Future<Either<String, bool>> call(PurchaseOrder order) {
    return _repository.updateOrder(order);
  }
}

@lazySingleton
class DeletePurchaseOrder {
  final PurchaseOrderRepository _repository;

  DeletePurchaseOrder(this._repository);

  Future<Either<String, bool>> call(int id) {
    return _repository.deleteOrder(id);
  }
}

@lazySingleton
class GetPurchaseOrderById {
  final PurchaseOrderRepository _repository;

  GetPurchaseOrderById(this._repository);

  Future<Either<String, PurchaseOrder?>> call(int id) {
    return _repository.getOrderById(id);
  }
}

@lazySingleton
class GetAllPurchaseOrders {
  final PurchaseOrderRepository _repository;

  GetAllPurchaseOrders(this._repository);

  Future<Either<String, List<PurchaseOrder>>> call() {
    return _repository.getAllOrders();
  }
}

@lazySingleton
class WatchAllPurchaseOrders {
  final PurchaseOrderRepository _repository;

  WatchAllPurchaseOrders(this._repository);

  Stream<List<PurchaseOrder>> call() {
    return _repository.watchAllOrders();
  }
}
