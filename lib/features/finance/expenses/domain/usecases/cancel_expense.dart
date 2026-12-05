
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../repositories/expense_repository.dart';

@lazySingleton
class CancelExpense {
  final ExpenseRepository _repository;

  CancelExpense(this._repository);

  Future<Either<String, int>> call({
    required int id,
    required int cancelledBy,
    required String reason,
  }) {
    return _repository.cancelExpense(
      id: id,
      cancelledBy: cancelledBy,
      reason: reason,
    );
  }
}