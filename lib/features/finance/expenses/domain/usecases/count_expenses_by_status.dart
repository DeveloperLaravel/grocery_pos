
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../repositories/expense_repository.dart';

@lazySingleton
class CountExpensesByStatus {
  final ExpenseRepository _repository;

  CountExpensesByStatus(this._repository);

  Future<Either<String, int>> call(String status) {
    return _repository.countExpensesByStatus(status);
  }
}