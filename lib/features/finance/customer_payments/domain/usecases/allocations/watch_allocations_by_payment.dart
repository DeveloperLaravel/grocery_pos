import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/customer_payment_allocation.dart';
import '../../repositories/customer_payment_allocation_repository.dart';

@lazySingleton
class WatchAllocationsByPayment {
  final CustomerPaymentAllocationRepository _repository;

  WatchAllocationsByPayment(this._repository);

  TaskEither<String, Stream<List<CustomerPaymentAllocation>>> call(
    int paymentId,
  ) {
    return _repository.watchAllocationsByPayment(paymentId);
  }
}
