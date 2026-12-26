part of 'expense_category_usecases.dart';

@lazySingleton
class IsExpenseCategoryCodeExists {
  final ExpenseCategoryRepository _repository;

  IsExpenseCategoryCodeExists(this._repository);

  Future<Either<String, bool>> call(
    String code, {
    int? excludeId,
  }) {
    return _repository.isCodeExists(
      code,
      excludeId: excludeId,
    );
  }
}

// =====================================================
// ACTIVATE
// =====================================================
