part of 'expense_category_usecases.dart';

@lazySingleton
class GetExpenseCategoryById {
  final ExpenseCategoryRepository _repository;

  GetExpenseCategoryById(this._repository);

  Future<Either<String, ExpenseCategory?>> call(int id) {
    return _repository.getCategoryById(id);
  }
}

// =====================================================
// GET ALL
// =====================================================
