part of 'expense_category_usecases.dart';

@lazySingleton
class WatchExpenseCategories {
  final ExpenseCategoryRepository _repository;

  WatchExpenseCategories(this._repository);

  Stream<Either<String, List<ExpenseCategory>>> call() {
    return _repository.watchAllCategories();
  }
}

// =====================================================
// WATCH ACTIVE
// =====================================================
