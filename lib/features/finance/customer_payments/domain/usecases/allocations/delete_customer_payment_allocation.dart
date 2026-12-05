
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_allocation_repository.dart';

@lazySingleton
class DeleteCustomerPaymentAllocation {
  final CustomerPaymentAllocationRepository _repository;

  DeleteCustomerPaymentAllocation(this._repository);

  call(int allocationId) {
    return _repository.deleteAllocation(allocationId);
  }
}
