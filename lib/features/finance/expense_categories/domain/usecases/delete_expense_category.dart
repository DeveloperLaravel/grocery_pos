part of 'expense_category_usecases.dart';

@lazySingleton
class DeleteExpenseCategory {
  final ExpenseCategoryRepository _repository;

  DeleteExpenseCategory(this._repository);

  Future<Either<String, int>> call(int id) {
    return _repository.deleteCategory(id);
  }
}

// =====================================================
// GET BY ID
// =====================================================
