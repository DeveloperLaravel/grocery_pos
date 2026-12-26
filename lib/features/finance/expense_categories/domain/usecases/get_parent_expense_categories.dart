part of 'expense_category_usecases.dart';

@lazySingleton
class GetParentExpenseCategories {
  final ExpenseCategoryRepository _repository;

  GetParentExpenseCategories(this._repository);

  Future<Either<String, List<ExpenseCategory>>> call() {
    return _repository.getParentCategories();
  }
}

// =====================================================
// GET CHILDREN
// =====================================================
