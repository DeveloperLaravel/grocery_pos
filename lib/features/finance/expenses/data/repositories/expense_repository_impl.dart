
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../../domain/entities/expense.dart';
import '../../domain/repositories/expense_repository.dart';

@lazySingleton
class UpdateExpense {
  final ExpenseRepository _repository;

  UpdateExpense(this._repository);

  Future<Either<String, bool>> call(Expense expense) {
    return _repository.updateExpense(expense);
  }
}