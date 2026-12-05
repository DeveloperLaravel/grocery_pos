
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class GetAllExpenses {
  final ExpenseRepository _repository;

  GetAllExpenses(this._repository);

  Future<Either<String, List<Expense>>> call() {
    return _repository.getAllExpenses();
  }
}