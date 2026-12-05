
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../repositories/expense_repository.dart';

@lazySingleton
class GetTotalByPaymentMethod {
  final ExpenseRepository _repository;

  GetTotalByPaymentMethod(this._repository);

  Future<Either<String, double>> call(int paymentMethodId) {
    return _repository.getTotalByPaymentMethod(paymentMethodId);
  }
}