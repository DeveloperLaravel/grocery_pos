
import 'package:fpdart/fpdart.dart';

import '../entities/payment_method.dart';
import '../repositories/payment_method_repository.dart';

class GetPaymentMethodById {
  final PaymentMethodsRepository repository;

  GetPaymentMethodById(this.repository);

  Future<Either<String, PaymentMethod?>> run(int id) {
    return repository.getPaymentMethodById(id);
  }
}
