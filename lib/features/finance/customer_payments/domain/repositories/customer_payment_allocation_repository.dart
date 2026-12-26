import 'package:fpdart/fpdart.dart';

import '../entities/customer_payment_allocation.dart';

abstract class CustomerPaymentAllocationRepository {
  TaskEither<String, int> allocatePayment({
    required int customerPaymentId,
    required int saleId,
    required double amount,
  });

  TaskEither<String, List<CustomerPaymentAllocation>> getAllocationsByPayment(
      int paymentId);

  TaskEither<String, List<CustomerPaymentAllocation>> getAllocationsBySale(
      int saleId);

  TaskEither<String, Stream<List<CustomerPaymentAllocation>>>
      watchAllocationsByPayment(int paymentId);

  TaskEither<String, Unit> deleteAllocation(int allocationId);
}
