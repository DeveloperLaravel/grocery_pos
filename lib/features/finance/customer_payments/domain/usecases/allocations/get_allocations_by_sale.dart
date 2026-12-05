
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_allocation_repository.dart';

@lazySingleton
class GetAllocationsBySale {
  final CustomerPaymentAllocationRepository _repository;

  GetAllocationsBySale(this._repository);

  call(int saleId) {
    return _repository.getAllocationsBySale(saleId);
  }
}
