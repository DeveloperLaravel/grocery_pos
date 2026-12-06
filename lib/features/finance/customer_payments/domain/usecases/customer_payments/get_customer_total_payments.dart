import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class GetCustomerTotalPayments {
  final CustomerPaymentRepository _repository;

  GetCustomerTotalPayments(this._repository);

  TaskEither<String, double> call(int customerId) {
    return _repository.getTotalPayments(customerId);
  }
}
