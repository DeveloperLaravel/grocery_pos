
import 'package:fpdart/fpdart.dart';

import '../repositories/payment_method_repository.dart';


class SetDefaultPaymentMethod {
  final PaymentMethodsRepository repository;

  SetDefaultPaymentMethod(this.repository);

  Future<Either<String, Unit>> run(int id) {
    return repository.setDefaultPaymentMethod(id);
  }
}
