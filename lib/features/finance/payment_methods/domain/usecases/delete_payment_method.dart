
import 'package:fpdart/fpdart.dart';

import '../repositories/payment_method_repository.dart';


class DeletePaymentMethod {
  final PaymentMethodsRepository repository;

  DeletePaymentMethod(this.repository);

  Future<Either<String, Unit>> run(int id) {
    return repository.deletePaymentMethod(id);
  }
}
