
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../repositories/expense_repository.dart';

@lazySingleton
class GetTotalExpensesByDateRange {
  final ExpenseRepository _repository;

  GetTotalExpensesByDateRange(this._repository);

  Future<Either<String, double>> call({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _repository.getTotalExpensesByDateRange(
      startDate: startDate,
      endDate: endDate,
    );
  }
}