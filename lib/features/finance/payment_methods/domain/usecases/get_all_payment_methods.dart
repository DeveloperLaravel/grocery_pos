
import 'package:fpdart/fpdart.dart';

import '../entities/payment_method.dart';
import '../repositories/payment_method_repository.dart';

class GetAllPaymentMethods {
  final PaymentMethodsRepository repository;

  GetAllPaymentMethods(this.repository);

  Future<Either<String, List<PaymentMethod>>> run() {
    return repository.getAllPaymentMethods();
  }
}
