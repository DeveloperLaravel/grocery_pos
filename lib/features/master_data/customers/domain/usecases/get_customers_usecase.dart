import 'package:injectable/injectable.dart';

import '../entities/customer.dart';
import '../repositories/customer_repository.dart';

// 1. Get Customers

@lazySingleton
class GetCustomersUseCase {
  final CustomerRepository _repository;

  GetCustomersUseCase(this._repository);

  Future<List<Customer>> call() {
    return _repository.getCustomers();
  }
}
