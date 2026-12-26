part of 'expense_category_usecases.dart';

@lazySingleton
class WatchActiveExpenseCategories {
  final ExpenseCategoryRepository _repository;

  WatchActiveExpenseCategories(this._repository);

  Stream<Either<String, List<ExpenseCategory>>> call() {
    return _repository.watchActiveCategories();
  }
}

// =====================================================
// WATCH CHILDREN
// =====================================================
