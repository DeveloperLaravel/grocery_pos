import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense_category.dart';
import '../repositories/expense_category_repository.dart';

Either<String, ExpenseCategory> _prepareCategory(
  ExpenseCategory category, {
  required bool isUpdate,
}) {
  final name = category.name.trim();
  final code = category.code.trim();

  if (isUpdate && category.id <= 0) {
    return Left('Expense category ID must be positive.');
  }
  if (name.isEmpty || name.length > 100) {
    return Left('Category name must contain 1 to 100 characters.');
  }
  if (code.isEmpty || code.length > 30) {
    return Left('Category code must contain 1 to 30 characters.');
  }
  if (category.parentId != null && category.parentId! <= 0) {
    return Left('Parent category ID must be positive.');
  }
  if (isUpdate && category.parentId == category.id) {
    return Left('A category cannot be its own parent.');
  }

  return Right(
    category.copyWith(
      name: name,
      code: code,
      description: category.description?.trim().isEmpty ?? true
          ? null
          : category.description!.trim(),
      icon:
          category.icon?.trim().isEmpty ?? true ? null : category.icon!.trim(),
      color: category.color?.trim().isEmpty ?? true
          ? null
          : category.color!.trim(),
    ),
  );
}

// =====================================================
// CREATE
// =====================================================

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

@lazySingleton
class DeleteExpenseCategory {
  final ExpenseCategoryRepository _repository;

  DeleteExpenseCategory(this._repository);

  Future<Either<String, int>> call(int id) {
    return _repository.deleteCategory(id);
  }
}

// =====================================================
// GET BY ID
// =====================================================

@lazySingleton
class GetExpenseCategoryById {
  final ExpenseCategoryRepository _repository;

  GetExpenseCategoryById(this._repository);

  Future<Either<String, ExpenseCategory?>> call(int id) {
    return _repository.getCategoryById(id);
  }
}

// =====================================================
// GET ALL
// =====================================================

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

@lazySingleton
class GetActiveExpenseCategories {
  final ExpenseCategoryRepository _repository;

  GetActiveExpenseCategories(this._repository);

  Future<Either<String, List<ExpenseCategory>>> call() {
    return _repository.getActiveCategories();
  }
}

// =====================================================
// GET PARENTS
// =====================================================

@lazySingleton
class GetParentExpenseCategories {
  final ExpenseCategoryRepository _repository;

  GetParentExpenseCategories(this._repository);

  Future<Either<String, List<ExpenseCategory>>> call() {
    return _repository.getParentCategories();
  }
}

// =====================================================
// GET CHILDREN
// =====================================================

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

@lazySingleton
class ActivateExpenseCategory {
  final ExpenseCategoryRepository _repository;

  ActivateExpenseCategory(this._repository);

  Future<Either<String, int>> call(int id) {
    return _repository.activateCategory(id);
  }
}

// =====================================================
// DEACTIVATE
// =====================================================

@lazySingleton
class DeactivateExpenseCategory {
  final ExpenseCategoryRepository _repository;

  DeactivateExpenseCategory(this._repository);

  Future<Either<String, int>> call(int id) {
    return _repository.deactivateCategory(id);
  }
}

// =====================================================
// COUNT
// =====================================================

@lazySingleton
class CountExpenseCategories {
  final ExpenseCategoryRepository _repository;

  CountExpenseCategories(this._repository);

  Future<Either<String, int>> call() {
    return _repository.countCategories();
  }
}
