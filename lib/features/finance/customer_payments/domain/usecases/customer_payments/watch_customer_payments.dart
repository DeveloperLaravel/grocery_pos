
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class WatchCustomerPayments {
  final CustomerPaymentRepository _repository;

  WatchCustomerPayments(this._repository);

  call(int customerId) {
    return _repository.watchPaymentsByCustomer(customerId);
  }
}
