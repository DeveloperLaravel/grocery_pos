
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../repositories/expense_repository.dart';

@lazySingleton
class GetTotalByCategory {
  final ExpenseRepository _repository;

  GetTotalByCategory(this._repository);

  Future<Either<String, double>> call(int categoryId) {
    return _repository.getTotalByCategory(categoryId);
  }
}