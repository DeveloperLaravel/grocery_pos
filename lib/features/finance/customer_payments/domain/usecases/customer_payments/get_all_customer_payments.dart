
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class GetAllCustomerPayments {
  final CustomerPaymentRepository _repository;

  GetAllCustomerPayments(this._repository);

  call() => _repository.getAllPayments();
}
