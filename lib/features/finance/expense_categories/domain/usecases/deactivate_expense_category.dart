part of 'expense_category_usecases.dart';

@lazySingleton
class DeactivateExpenseCategory {
  final ExpenseCategoryRepository _repository;

  DeactivateExpenseCategory(this._repository);

  Future<Either<String, int>> call(int id) {
    return _repository.deactivateCategory(id);
  }
}

// =====================================================
// COUNT
// =====================================================
