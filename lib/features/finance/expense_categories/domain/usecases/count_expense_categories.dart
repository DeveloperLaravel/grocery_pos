part of 'expense_category_usecases.dart';

@lazySingleton
class CountExpenseCategories {
  final ExpenseCategoryRepository _repository;

  CountExpenseCategories(this._repository);

  Future<Either<String, int>> call() {
    return _repository.countCategories();
  }
}
