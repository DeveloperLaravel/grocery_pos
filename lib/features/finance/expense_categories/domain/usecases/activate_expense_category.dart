part of 'expense_category_usecases.dart';

@lazySingleton
class ActivateExpenseCategory {
  final ExpenseCategoryRepository _repository;

  ActivateExpenseCategory(this._repository);

  Future<Either<String, int>> call(int id) {
    return _repository.activateCategory(id);
  }
}

// =====================================================
// DEACTIVATE
// =====================================================
