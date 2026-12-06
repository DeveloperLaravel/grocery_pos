import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/customer_payment.dart';
import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class GetCustomerPaymentById {
  final CustomerPaymentRepository _repository;

  GetCustomerPaymentById(this._repository);

  TaskEither<String, CustomerPayment?> call(int id) =>
      _repository.getPaymentById(id);
}
