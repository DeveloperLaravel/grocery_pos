import 'package:fpdart/fpdart.dart';

import '../entities/customer_payment.dart';

abstract class CustomerPaymentRepository {
  TaskEither<String, int> insertPayment({
    required int customerId,
    required int paymentMethodId,
    required double amount,
    String? referenceNumber,
    String? transactionReference,
    DateTime? paymentDate,
    String? notes,
  });

  TaskEither<String, List<CustomerPayment>> getAllPayments();

  TaskEither<String, CustomerPayment?> getPaymentById(int id);

  TaskEither<String, List<CustomerPayment>> getPaymentsByCustomer(
      int customerId);

  TaskEither<String, Stream<List<CustomerPayment>>> watchPaymentsByCustomer(
      int customerId);

  TaskEither<String, double> getTotalPayments(int customerId);

  TaskEither<String, double> getAllocatedAmount(int paymentId);

  TaskEither<String, double> getUnallocatedAmount(int paymentId);

  TaskEither<String, Unit> voidPayment(int paymentId);
}
