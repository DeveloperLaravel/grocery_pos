
import 'package:fpdart/fpdart.dart';

import '../entities/payment_method.dart';
import '../repositories/payment_method_repository.dart';

class GetDefaultPaymentMethod {
  final PaymentMethodsRepository repository;

  GetDefaultPaymentMethod(this.repository);

  Future<Either<String, PaymentMethod?>> run() {
    return repository.getDefaultPaymentMethod();
  }
}
