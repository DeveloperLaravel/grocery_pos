
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../repositories/expense_repository.dart';

@lazySingleton
class CountExpenses {
  final ExpenseRepository _repository;

  CountExpenses(this._repository);

  Future<Either<String, int>> call() {
    return _repository.countExpenses();
  }
}