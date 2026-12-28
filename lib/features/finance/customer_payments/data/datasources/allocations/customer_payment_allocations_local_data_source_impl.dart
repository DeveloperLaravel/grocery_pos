import 'package:injectable/injectable.dart';

import '../../../../../../core/database/daos/finance/customer_payments/customer_payment_allocations_dao.dart';

import '../../mappers/customer_payment_allocation_mapper.dart';
import '../../models/customer_payment_allocation_model.dart';
import 'customer_payment_allocations_local_data_source.dart';

@LazySingleton(as: CustomerPaymentAllocationsLocalDataSource)
class CustomerPaymentAllocationsLocalDataSourceImpl
    implements CustomerPaymentAllocationsLocalDataSource {
  final CustomerPaymentAllocationsDao _dao;

  CustomerPaymentAllocationsLocalDataSourceImpl(this._dao);

  @override
  Future<int> allocatePayment({
    required int customerPaymentId,
    required int saleId,
    required double amount,
  }) {
    return _dao.allocatePayment(
      customerPaymentId: customerPaymentId,
      saleId: saleId,
      amount: amount,
    );
  }

  @override
  Future<List<CustomerPaymentAllocationModel>> getAllocationsByPayment(
      int paymentId) async {
    final result = await _dao.getAllocationsByPayment(paymentId);

    return result.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<CustomerPaymentAllocationModel>> getAllocationsBySale(
      int saleId) async {
    final result = await _dao.getAllocationsBySale(saleId);

    return result.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<CustomerPaymentAllocationModel>> watchAllocationsByPayment(
      int paymentId) {
    return _dao.watchAllocationsByPayment(paymentId).map(
          (items) => items.map((e) => e.toModel()).toList(),
        );
  }

  @override
  Future<void> deleteAllocation(int allocationId) {
    return _dao.deleteAllocation(allocationId);
  }
}
