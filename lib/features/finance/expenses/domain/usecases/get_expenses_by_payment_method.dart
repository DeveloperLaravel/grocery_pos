
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class GetExpensesByPaymentMethod {
  final ExpenseRepository _repository;

  GetExpensesByPaymentMethod(this._repository);

  Future<Either<String, List<Expense>>> call(int paymentMethodId) {
    return _repository.getExpensesByPaymentMethod(paymentMethodId);
  }
}