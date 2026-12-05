
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../repositories/expense_repository.dart';

@lazySingleton
class GetTotalExpenses {
  final ExpenseRepository _repository;

  GetTotalExpenses(this._repository);

  Future<Either<String, double>> call() {
    return _repository.getTotalExpenses();
  }
}