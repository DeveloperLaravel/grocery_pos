
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class GetExpenseById {
  final ExpenseRepository _repository;

  GetExpenseById(this._repository);

  Future<Either<String, Expense?>> call(int id) {
    return _repository.getExpenseById(id);
  }
}