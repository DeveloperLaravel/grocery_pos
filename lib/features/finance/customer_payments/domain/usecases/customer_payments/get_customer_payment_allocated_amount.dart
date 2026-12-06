import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class GetCustomerPaymentAllocatedAmount {
  final CustomerPaymentRepository _repository;

  GetCustomerPaymentAllocatedAmount(this._repository);

  TaskEither<String, double> call(int paymentId) {
    return _repository.getAllocatedAmount(paymentId);
  }
}
