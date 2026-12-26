part of 'expense_category_usecases.dart';

@lazySingleton
class CreateExpenseCategory {
  final ExpenseCategoryRepository _repository;

  CreateExpenseCategory(this._repository);

  Future<Either<String, int>> call(
    ExpenseCategory category,
  ) async {
    final prepared = _prepareCategory(category, isUpdate: false);
    return prepared.fold(
      Left.new,
      (validCategory) async {
        final codeCheck = await _repository.isCodeExists(validCategory.code);
        return codeCheck.fold(
          Left.new,
          (exists) => exists
              ? Left('Expense category code already exists.')
              : _repository.createCategory(validCategory),
        );
      },
    );
  }
}

// =====================================================
// UPDATE
// =====================================================
