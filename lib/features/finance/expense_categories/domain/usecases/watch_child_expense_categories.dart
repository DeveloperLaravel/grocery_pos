part of 'expense_category_usecases.dart';

@lazySingleton
class WatchChildExpenseCategories {
  final ExpenseCategoryRepository _repository;

  WatchChildExpenseCategories(this._repository);

  Stream<Either<String, List<ExpenseCategory>>> call(
    int parentId,
  ) {
    return _repository.watchChildCategories(parentId);
  }
}

// =====================================================
// SEARCH
// =====================================================
