
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class InsertCustomerPayment {
  final CustomerPaymentRepository _repository;

  InsertCustomerPayment(this._repository);

  TaskEither<String, int> call({
    required int customerId,
    required int paymentMethodId,
    required double amount,
    String? referenceNumber,
    String? transactionReference,
    DateTime? paymentDate,
    String? notes,
  }) {
    return _repository.insertPayment(
      customerId: customerId,
      paymentMethodId: paymentMethodId,
      amount: amount,
      referenceNumber: referenceNumber,
      transactionReference: transactionReference,
      paymentDate: paymentDate,
      notes: notes,
    );
  }
}
