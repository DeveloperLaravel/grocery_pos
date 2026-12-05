
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class GetExpensesByStatus {
  final ExpenseRepository _repository;

  GetExpensesByStatus(this._repository);

  Future<Either<String, List<Expense>>> call(String status) {
    return _repository.getExpensesByStatus(status);
  }
}