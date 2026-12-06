import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/customer_payment_allocation.dart';
import '../../repositories/customer_payment_allocation_repository.dart';

@lazySingleton
class GetAllocationsBySale {
  final CustomerPaymentAllocationRepository _repository;

  GetAllocationsBySale(this._repository);

  TaskEither<String, List<CustomerPaymentAllocation>> call(int saleId) {
    return _repository.getAllocationsBySale(saleId);
  }
}
