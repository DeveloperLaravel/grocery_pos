import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/customer_payment_allocation.dart';
import '../../repositories/customer_payment_allocation_repository.dart';

@lazySingleton
class GetAllocationsByPayment {
  final CustomerPaymentAllocationRepository _repository;

  GetAllocationsByPayment(this._repository);

  TaskEither<String, List<CustomerPaymentAllocation>> call(int paymentId) {
    return _repository.getAllocationsByPayment(paymentId);
  }
}
