import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_allocation_repository.dart';

@lazySingleton
class DeleteCustomerPaymentAllocation {
  final CustomerPaymentAllocationRepository _repository;

  DeleteCustomerPaymentAllocation(this._repository);

  TaskEither<String, Unit> call(int allocationId) {
    return _repository.deleteAllocation(allocationId);
  }
}
