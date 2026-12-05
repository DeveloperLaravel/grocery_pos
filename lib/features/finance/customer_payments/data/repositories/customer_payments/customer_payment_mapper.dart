
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/entities/customer_payment.dart';
import '../../../domain/repositories/customer_payment_repository.dart';
import '../../database/customer_payments/customer_payments_local_data_source_impl.dart';
import '../../mappers/customer_payment_mapper.dart';


@LazySingleton(as: CustomerPaymentRepository)
class CustomerPaymentRepositoryImpl
    implements CustomerPaymentRepository {
  final CustomerPaymentsLocalDataSource _local;

  CustomerPaymentRepositoryImpl(this._local);

  @override
  TaskEither<String, int> insertPayment({
    required int customerId,
    required int paymentMethodId,
    required double amount,
    String? referenceNumber,
    String? transactionReference,
    DateTime? paymentDate,
    String? notes,
  }) {
    return TaskEither.tryCatch(
      () => _local.insertPayment(
        customerId: customerId,
        paymentMethodId: paymentMethodId,
        amount: amount,
        referenceNumber: referenceNumber,
        transactionReference: transactionReference,
        paymentDate: paymentDate,
        notes: notes,
      ),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<CustomerPayment>> getAllPayments() {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getAllPayments();

        return result.map((e) => e.toEntity()).toList();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, CustomerPayment?> getPaymentById(int id) {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getPaymentById(id);

        return result?.toEntity();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<CustomerPayment>>
      getPaymentsByCustomer(int customerId) {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getPaymentsByCustomer(customerId);

        return result.map((e) => e.toEntity()).toList();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, Stream<List<CustomerPayment>>>
      watchPaymentsByCustomer(int customerId) {
    return TaskEither.tryCatch(
      () async {
        return _local.watchPaymentsByCustomer(customerId).map(
              (items) => items.map((e) => e.toEntity()).toList(),
            );
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, double> getTotalPayments(int customerId) {
    return TaskEither.tryCatch(
      () => _local.getTotalPayments(customerId),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, double> getAllocatedAmount(int paymentId) {
    return TaskEither.tryCatch(
      () => _local.getAllocatedAmount(paymentId),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, double> getUnallocatedAmount(int paymentId) {
    return TaskEither.tryCatch(
      () => _local.getUnallocatedAmount(paymentId),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, Unit> voidPayment(int paymentId) {
    return TaskEither.tryCatch(
      () async {
        await _local.voidPayment(paymentId);
        return unit;
      },
      (error, stackTrace) => error.toString(),
    );
  }
}
