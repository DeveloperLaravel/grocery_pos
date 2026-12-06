import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/customer_payment.dart';
import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class GetCustomerPaymentsByCustomer {
  final CustomerPaymentRepository _repository;

  GetCustomerPaymentsByCustomer(this._repository);

  TaskEither<String, List<CustomerPayment>> call(int customerId) {
    return _repository.getPaymentsByCustomer(customerId);
  }
}
