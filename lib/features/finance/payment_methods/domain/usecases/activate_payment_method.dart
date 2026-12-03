
import 'package:fpdart/fpdart.dart';

import '../repositories/payment_method_repository.dart';


class ActivatePaymentMethod {
  final PaymentMethodsRepository repository;

  ActivatePaymentMethod(this.repository);

  Future<Either<String, Unit>> run(int id) {
    return repository.activatePaymentMethod(id);
  }
}
