import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class VoidCustomerPayment {
  final CustomerPaymentRepository _repository;

  VoidCustomerPayment(this._repository);

  TaskEither<String, Unit> call(int paymentId) {
    return _repository.voidPayment(paymentId);
  }
}
