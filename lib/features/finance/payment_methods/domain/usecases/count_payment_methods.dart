
import 'package:fpdart/fpdart.dart';

import '../repositories/payment_method_repository.dart';


class CountPaymentMethods {
  final PaymentMethodsRepository repository;

  CountPaymentMethods(this.repository);

  Future<Either<String, int>> run() {
    return repository.countPaymentMethods();
  }
}
