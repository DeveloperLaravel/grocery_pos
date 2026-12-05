
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class SearchExpenses {
  final ExpenseRepository _repository;

  SearchExpenses(this._repository);

  Future<Either<String, List<Expense>>> call(String keyword) {
    return _repository.searchExpenses(keyword);
  }
}