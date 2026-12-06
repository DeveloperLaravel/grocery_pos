import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_allocation_repository.dart';

@lazySingleton
class AllocateCustomerPayment {
  final CustomerPaymentAllocationRepository _repository;

  AllocateCustomerPayment(this._repository);

  TaskEither<String, int> call({
    required int customerPaymentId,
    required int saleId,
    required double amount,
  }) {
    return _repository.allocatePayment(
      customerPaymentId: customerPaymentId,
      saleId: saleId,
      amount: amount,
    );
  }
}
