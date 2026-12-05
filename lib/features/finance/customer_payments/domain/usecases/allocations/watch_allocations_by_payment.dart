
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_allocation_repository.dart';

@lazySingleton
class WatchAllocationsByPayment {
  final CustomerPaymentAllocationRepository _repository;

  WatchAllocationsByPayment(this._repository);

  call(int paymentId) {
    return _repository.watchAllocationsByPayment(paymentId);
  }
}
