
import 'package:fpdart/fpdart.dart';

import '../entities/payment_method.dart';
import '../repositories/payment_method_repository.dart';

class CreatePaymentMethod {
  final PaymentMethodsRepository repository;

  CreatePaymentMethod(this.repository);

  Future<Either<String, int>> run(PaymentMethod paymentMethod) {
    return repository.createPaymentMethod(paymentMethod);
  }
}
