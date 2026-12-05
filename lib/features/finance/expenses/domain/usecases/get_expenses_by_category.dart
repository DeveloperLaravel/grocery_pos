
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class GetExpensesByCategory {
  final ExpenseRepository _repository;

  GetExpensesByCategory(this._repository);

  Future<Either<String, List<Expense>>> call(int categoryId) {
    return _repository.getExpensesByCategory(categoryId);
  }
}