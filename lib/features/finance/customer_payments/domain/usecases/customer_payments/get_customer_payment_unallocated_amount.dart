import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class GetCustomerPaymentUnallocatedAmount {
  final CustomerPaymentRepository _repository;

  GetCustomerPaymentUnallocatedAmount(this._repository);

  TaskEither<String, double> call(int paymentId) {
    return _repository.getUnallocatedAmount(paymentId);
  }
}
