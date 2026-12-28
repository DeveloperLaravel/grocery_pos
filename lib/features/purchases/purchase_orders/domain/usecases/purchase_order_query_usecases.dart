import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/purchase_order.dart';
import '../repositories/purchase_orders_repository.dart';

@lazySingleton
class GetPurchaseOrdersBySupplier {
  final PurchaseOrderRepository _repository;

  GetPurchaseOrdersBySupplier(this._repository);

  Future<Either<String, List<PurchaseOrder>>> call(
    int supplierId,
  ) {
    return _repository.getOrdersBySupplier(supplierId);
  }
}

@lazySingleton
class WatchPurchaseOrdersBySupplier {
  final PurchaseOrderRepository _repository;

  WatchPurchaseOrdersBySupplier(this._repository);

  Stream<List<PurchaseOrder>> call(int supplierId) {
    return _repository.watchOrdersBySupplier(supplierId);
  }
}

@lazySingleton
class GetPurchaseOrdersByStatus {
  final PurchaseOrderRepository _repository;

  GetPurchaseOrdersByStatus(this._repository);

  Future<Either<String, List<PurchaseOrder>>> call(
    PurchaseOrderStatus status,
  ) {
    return _repository.getOrdersByStatus(status);
  }
}
