
import '../../models/customer_payment_model.dart';

abstract class CustomerPaymentsLocalDataSource {
  Future<int> insertPayment({
    required int customerId,
    required int paymentMethodId,
    required double amount,
    String? referenceNumber,
    String? transactionReference,
    DateTime? paymentDate,
    String? notes,
  });

  Future<List<CustomerPaymentModel>> getAllPayments();

  Future<CustomerPaymentModel?> getPaymentById(int id);

  Future<List<CustomerPaymentModel>> getPaymentsByCustomer(
    int customerId,
  );

  Stream<List<CustomerPaymentModel>> watchPaymentsByCustomer(
    int customerId,
  );

  Future<double> getTotalPayments(int customerId);

  Future<double> getAllocatedAmount(int paymentId);

  Future<double> getUnallocatedAmount(int paymentId);

  Future<void> voidPayment(int paymentId);
}
