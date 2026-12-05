
import 'package:injectable/injectable.dart';


import '../../../../../../core/database/daos/finance/customer_payments/customer_payments_dao.dart';
import '../../mappers/customer_payment_mapper.dart';
import '../../models/customer_payment_model.dart';
import 'customer_payments_local_data_source_impl.dart';

@LazySingleton(as: CustomerPaymentsLocalDataSource)
class CustomerPaymentsLocalDataSourceImpl
    implements CustomerPaymentsLocalDataSource {
  final CustomerPaymentsDao _dao;

  CustomerPaymentsLocalDataSourceImpl(this._dao);

  @override
  Future<int> insertPayment({
    required int customerId,
    required int paymentMethodId,
    required double amount,
    String? referenceNumber,
    String? transactionReference,
    DateTime? paymentDate,
    String? notes,
  }) {
    return _dao.insertPayment(
      customerId: customerId,
      paymentMethodId: paymentMethodId,
      amount: amount,
      referenceNumber: referenceNumber,
      transactionReference: transactionReference,
      paymentDate: paymentDate,
      notes: notes,
    );
  }

  @override
  Future<List<CustomerPaymentModel>> getAllPayments() async {
    final result = await _dao.getAllPayments();

    return result.map((e) => e.toModel()).toList();
  }

  @override
  Future<CustomerPaymentModel?> getPaymentById(int id) async {
    final result = await _dao.getPaymentById(id);

    return result?.toModel();
  }

  @override
  Future<List<CustomerPaymentModel>> getPaymentsByCustomer(
    int customerId,
  ) async {
    final result = await _dao.getPaymentsByCustomer(customerId);

    return result.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<CustomerPaymentModel>> watchPaymentsByCustomer(
    int customerId,
  ) {
    return _dao.watchPaymentsByCustomer(customerId).map(
          (items) => items.map((e) => e.toModel()).toList(),
        );
  }

  @override
  Future<double> getTotalPayments(int customerId) {
    return _dao.getTotalPayments(customerId);
  }

  @override
  Future<double> getAllocatedAmount(int paymentId) {
    return _dao.getAllocatedAmount(paymentId);
  }

  @override
  Future<double> getUnallocatedAmount(int paymentId) {
    return _dao.getUnallocatedAmount(paymentId);
  }

  @override
  Future<void> voidPayment(int paymentId) {
    return _dao.voidPayment(paymentId);
  }
}
