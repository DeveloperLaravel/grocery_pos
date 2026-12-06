import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/customer_payment.dart';
import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class GetAllCustomerPayments {
  final CustomerPaymentRepository _repository;

  GetAllCustomerPayments(this._repository);

  TaskEither<String, List<CustomerPayment>> call() =>
      _repository.getAllPayments();
}
