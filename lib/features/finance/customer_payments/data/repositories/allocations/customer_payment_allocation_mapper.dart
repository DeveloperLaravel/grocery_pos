import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/entities/customer_payment_allocation.dart';
import '../../../domain/repositories/customer_payment_allocation_repository.dart';
import '../../datasources/allocations/customer_payment_allocations_local_data_source.dart';
import '../../mappers/customer_payment_allocation_mapper.dart';

@LazySingleton(as: CustomerPaymentAllocationRepository)
class CustomerPaymentAllocationRepositoryImpl
    implements CustomerPaymentAllocationRepository {
  final CustomerPaymentAllocationsLocalDataSource _local;

  CustomerPaymentAllocationRepositoryImpl(this._local);

  @override
  TaskEither<String, int> allocatePayment({
    required int customerPaymentId,
    required int saleId,
    required double amount,
  }) {
    return TaskEither.tryCatch(
      () => _local.allocatePayment(
        customerPaymentId: customerPaymentId,
        saleId: saleId,
        amount: amount,
      ),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<CustomerPaymentAllocation>> getAllocationsByPayment(
      int paymentId) {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getAllocationsByPayment(paymentId);

        return result.map((e) => e.toEntity()).toList();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<CustomerPaymentAllocation>> getAllocationsBySale(
      int saleId) {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getAllocationsBySale(saleId);

        return result.map((e) => e.toEntity()).toList();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, Stream<List<CustomerPaymentAllocation>>>
      watchAllocationsByPayment(int paymentId) {
    return TaskEither.tryCatch(
      () async {
        return _local.watchAllocationsByPayment(paymentId).map(
              (items) => items.map((e) => e.toEntity()).toList(),
            );
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, Unit> deleteAllocation(int allocationId) {
    return TaskEither.tryCatch(
      () async {
        await _local.deleteAllocation(allocationId);
        return unit;
      },
      (error, stackTrace) => error.toString(),
    );
  }
}
