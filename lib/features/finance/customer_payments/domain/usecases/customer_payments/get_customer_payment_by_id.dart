
import 'package:injectable/injectable.dart';

import '../../repositories/customer_payment_repository.dart';

@lazySingleton
class GetCustomerPaymentById {
  final CustomerPaymentRepository _repository;

  GetCustomerPaymentById(this._repository);

  call(int id) => _repository.getPaymentById(id);
}
