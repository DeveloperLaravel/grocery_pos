
import 'package:injectable/injectable.dart';

import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

@lazySingleton
class WatchAllExpenses {
  final ExpenseRepository _repository;

  WatchAllExpenses(this._repository);

  Stream<List<Expense>> call() {
    return _repository.watchAllExpenses();
  }
}