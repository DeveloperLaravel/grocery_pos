
import 'package:injectable/injectable.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class WatchExpensesByCategory {
  final ExpenseRepository _repository;

  WatchExpensesByCategory(this._repository);

  Stream<List<Expense>> call(int categoryId) {
    return _repository.watchExpensesByCategory(categoryId);
  }
}