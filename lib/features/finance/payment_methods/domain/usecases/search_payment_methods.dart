
import 'package:fpdart/fpdart.dart';

import '../entities/payment_method.dart';
import '../repositories/payment_method_repository.dart';

class SearchPaymentMethods {
  final PaymentMethodsRepository repository;

  SearchPaymentMethods(this.repository);

  Future<Either<String, List<PaymentMethod>>> run(String query) {
    return repository.searchPaymentMethods(query);
  }
}
