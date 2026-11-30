
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/purchase_payment_repository.dart';

@lazySingleton
class PurchasePaymentStatisticsUseCases {
  final PurchasePaymentRepository repository;

  PurchasePaymentStatisticsUseCases(this.repository);

  /// Total paid for purchase order
  Future<Either<String, double>> getTotalPaid(int orderId) {
    return repository.getTotalPaid(orderId);
  }

  /// Payment count for purchase order
  Future<Either<String, int>> getPaymentCount(int orderId) {
    return repository.getPaymentCount(orderId);
  }
}
