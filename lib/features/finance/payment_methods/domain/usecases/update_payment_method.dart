
import 'package:fpdart/fpdart.dart';

import '../entities/payment_method.dart';
import '../repositories/payment_method_repository.dart';

class UpdatePaymentMethod {
  final PaymentMethodsRepository repository;

  UpdatePaymentMethod(this.repository);

  Future<Either<String, bool>> run(PaymentMethod paymentMethod) {
    return repository.updatePaymentMethod(paymentMethod);
  }
}
