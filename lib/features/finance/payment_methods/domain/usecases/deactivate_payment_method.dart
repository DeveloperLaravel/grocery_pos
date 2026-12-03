
import 'package:fpdart/fpdart.dart';

import '../repositories/payment_method_repository.dart';


class DeactivatePaymentMethod {
  final PaymentMethodsRepository repository;

  DeactivatePaymentMethod(this.repository);

  Future<Either<String, Unit>> run(int id) {
    return repository.deactivatePaymentMethod(id);
  }
}
