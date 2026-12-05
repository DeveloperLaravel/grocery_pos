
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_allocation_repository.dart';

@lazySingleton
class GetAllocationsByPayment {
  final CustomerPaymentAllocationRepository _repository;

  GetAllocationsByPayment(this._repository);

  call(int paymentId) {
    return _repository.getAllocationsByPayment(paymentId);
  }
}
