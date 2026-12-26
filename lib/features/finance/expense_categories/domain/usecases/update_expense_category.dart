part of 'expense_category_usecases.dart';

@lazySingleton
class UpdateExpenseCategory {
  final ExpenseCategoryRepository _repository;

  UpdateExpenseCategory(this._repository);

  Future<Either<String, bool>> call(
    ExpenseCategory category,
  ) async {
    final prepared = _prepareCategory(category, isUpdate: true);
    return prepared.fold(
      Left.new,
      (validCategory) async {
        final codeCheck = await _repository.isCodeExists(
          validCategory.code,
          excludeId: validCategory.id,
        );
        return codeCheck.fold(
          Left.new,
          (exists) => exists
              ? Left('Expense category code already exists.')
              : _repository.updateCategory(validCategory),
        );
      },
    );
  }
}

// =====================================================
// DELETE
// =====================================================
