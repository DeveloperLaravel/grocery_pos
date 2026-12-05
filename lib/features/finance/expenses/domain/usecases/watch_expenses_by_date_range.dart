
import 'package:injectable/injectable.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class WatchExpensesByDateRange {
  final ExpenseRepository _repository;

  WatchExpensesByDateRange(this._repository);

  Stream<List<Expense>> call({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _repository.watchExpensesByDateRange(
      startDate: startDate,
      endDate: endDate,
    );
  }
}