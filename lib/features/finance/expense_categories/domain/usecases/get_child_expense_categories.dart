part of 'expense_category_usecases.dart';

@lazySingleton
class GetChildExpenseCategories {
  final ExpenseCategoryRepository _repository;

  GetChildExpenseCategories(this._repository);

  Future<Either<String, List<ExpenseCategory>>> call(
    int parentId,
  ) {
    return _repository.getChildCategories(parentId);
  }
}

// =====================================================
// WATCH ALL
// =====================================================
