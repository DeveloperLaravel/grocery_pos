part of 'expense_category_usecases.dart';

@lazySingleton
class GetActiveExpenseCategories {
  final ExpenseCategoryRepository _repository;

  GetActiveExpenseCategories(this._repository);

  Future<Either<String, List<ExpenseCategory>>> call() {
    return _repository.getActiveCategories();
  }
}

// =====================================================
// GET PARENTS
// =====================================================
