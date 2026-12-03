
import 'package:fpdart/fpdart.dart';

import '../entities/payment_method.dart';
import '../repositories/payment_method_repository.dart';

class WatchPaymentMethods {
  final PaymentMethodsRepository repository;

  WatchPaymentMethods(this.repository);

  Stream<Either<String, List<PaymentMethod>>> run({
    bool activeOnly = false,
  }) {
    return activeOnly
        ? repository.watchActivePaymentMethods()
        : repository.watchAllPaymentMethods();
  }
}
