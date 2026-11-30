import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/purchase_payment.dart';
import '../repositories/purchase_payment_repository.dart';

@lazySingleton
class PurchasePaymentQueryUseCases {
  final PurchasePaymentRepository repository;

  PurchasePaymentQueryUseCases(this.repository);

  Future<Either<String, PurchasePayment?>> getPaymentById(int id) {
    return repository.getPaymentById(id);
  }

  Future<Either<String, List<PurchasePayment>>> getAllPayments() {
    return repository.getAllPayments();
  }

  Stream<List<PurchasePayment>> watchAllPayments() {
    return repository.watchAllPayments();
  }

  Future<Either<String, List<PurchasePayment>>> getPaymentsByOrder(
    int orderId,
  ) {
    return repository.getPaymentsByOrder(orderId);
  }

  Stream<List<PurchasePayment>> watchPaymentsByOrder(int orderId) {
    return repository.watchPaymentsByOrder(orderId);
  }
}

@lazySingleton
class GetAllPurchasePayments {
  final PurchasePaymentRepository repository;

  GetAllPurchasePayments(this.repository);

  Future<Either<String, List<PurchasePayment>>> call() {
    return repository.getAllPayments();
  }
}

@lazySingleton
class WatchPurchasePayments {
  final PurchasePaymentRepository repository;

  WatchPurchasePayments(this.repository);

  Stream<List<PurchasePayment>> call() {
    return repository.watchAllPayments();
  }
}

@lazySingleton
class GetPurchasePaymentsByOrder {
  final PurchasePaymentRepository repository;

  GetPurchasePaymentsByOrder(this.repository);

  Future<Either<String, List<PurchasePayment>>> call(int orderId) {
    return repository.getPaymentsByOrder(orderId);
  }
}

@lazySingleton
class WatchPurchasePaymentsByOrder {
  final PurchasePaymentRepository repository;

  WatchPurchasePaymentsByOrder(this.repository);

  Stream<List<PurchasePayment>> call(int orderId) {
    return repository.watchPaymentsByOrder(orderId);
  }
}

@lazySingleton
class GetPurchaseOrderTotalPaid {
  final PurchasePaymentRepository repository;

  GetPurchaseOrderTotalPaid(this.repository);

  Future<Either<String, double>> call(int orderId) {
    return repository.getTotalPaid(orderId);
  }
}

@lazySingleton
class GetPurchaseOrderPaymentCount {
  final PurchasePaymentRepository repository;

  GetPurchaseOrderPaymentCount(this.repository);

  Future<Either<String, int>> call(int orderId) {
    return repository.getPaymentCount(orderId);
  }
}
