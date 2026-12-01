
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/purchase_orders_repository.dart';

@lazySingleton
class GetPurchaseOrderItemsCount {
  final PurchaseOrderRepository _repository;

  GetPurchaseOrderItemsCount(this._repository);

  Future<Either<String, int>> call(int orderId) {
    return _repository.getPurchaseItemsCount(orderId);
  }
}

@lazySingleton
class GetPurchaseOrderItemsTotal {
  final PurchaseOrderRepository _repository;

  GetPurchaseOrderItemsTotal(this._repository);

  Future<Either<String, double>> call(int orderId) {
    return _repository.getPurchaseOrderItemsTotal(orderId);
  }
}
