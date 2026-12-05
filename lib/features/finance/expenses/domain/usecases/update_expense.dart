
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class UpdateExpense {
  final ExpenseRepository _repository;

  UpdateExpense(this._repository);

  Future<Either<String, bool>> call(Expense expense) {
    return _repository.updateExpense(expense);
  }
}