part of 'expense_category_usecases.dart';

@lazySingleton
class SearchExpenseCategories {
  final ExpenseCategoryRepository _repository;

  SearchExpenseCategories(this._repository);

  Future<Either<String, List<ExpenseCategory>>> call(
    String keyword,
  ) {
    final normalizedKeyword = keyword.trim();
    return normalizedKeyword.isEmpty
        ? _repository.getAllCategories()
        : _repository.searchCategories(normalizedKeyword);
  }
}

// =====================================================
// CHECK CODE
// =====================================================
