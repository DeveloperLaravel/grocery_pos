
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class GetExpensesByDateRange {
  final ExpenseRepository _repository;

  GetExpensesByDateRange(this._repository);

  Future<Either<String, List<Expense>>> call({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _repository.getExpensesByDateRange(
      startDate: startDate,
      endDate: endDate,
    );
  }
}