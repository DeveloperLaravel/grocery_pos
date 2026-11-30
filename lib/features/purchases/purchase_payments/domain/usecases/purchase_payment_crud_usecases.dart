
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/purchase_payment.dart';
import '../repositories/purchase_payment_repository.dart';

@lazySingleton
class PurchasePaymentCrudUseCases {
  final PurchasePaymentRepository repository;

  PurchasePaymentCrudUseCases(this.repository);

  /// Create payment
  Future<Either<String, PurchasePayment>> createPayment(
    PurchasePayment payment,
  ) {
    return repository.createPayment(payment);
  }

  /// Update payment
  Future<Either<String, PurchasePayment>> updatePayment(
    PurchasePayment payment,
  ) {
    return repository.updatePayment(payment);
  }

  /// Delete payment
  Future<Either<String, Unit>> deletePayment(int id) {
    return repository.deletePayment(id);
  }
}
