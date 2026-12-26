part of 'expense_category_usecases.dart';

@lazySingleton
class GetAllExpenseCategories {
  final ExpenseCategoryRepository _repository;

  GetAllExpenseCategories(this._repository);

  Future<Either<String, List<ExpenseCategory>>> call() {
    return _repository.getAllCategories();
  }
}

// =====================================================
// GET ACTIVE
// =====================================================
