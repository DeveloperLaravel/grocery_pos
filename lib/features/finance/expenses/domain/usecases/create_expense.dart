
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class CreateExpense {
  final ExpenseRepository _repository;

  CreateExpense(this._repository);

  Future<Either<String, int>> call(Expense expense) {
    return _repository.createExpense(expense);
  }
}