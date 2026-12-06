import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/customer_payment.dart';
import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class WatchCustomerPayments {
  final CustomerPaymentRepository _repository;

  WatchCustomerPayments(this._repository);

  TaskEither<String, Stream<List<CustomerPayment>>> call(int customerId) {
    return _repository.watchPaymentsByCustomer(customerId);
  }
}
