
import '../../models/customer_payment_allocation_model.dart';

abstract class CustomerPaymentAllocationsLocalDataSource {
  Future<int> allocatePayment({
    required int customerPaymentId,
    required int saleId,
    required double amount,
  });

  Future<List<CustomerPaymentAllocationModel>>
      getAllocationsByPayment(int paymentId);

  Future<List<CustomerPaymentAllocationModel>>
      getAllocationsBySale(int saleId);

  Stream<List<CustomerPaymentAllocationModel>>
      watchAllocationsByPayment(int paymentId);

  Future<void> deleteAllocation(int allocationId);
}
