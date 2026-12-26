import 'package:fpdart/fpdart.dart';

import '../entities/expense_category.dart';

abstract class ExpenseCategoryRepository {
  Future<Either<String, int>> createCategory(
    ExpenseCategory category,
  );

  Future<Either<String, bool>> updateCategory(
    ExpenseCategory category,
  );

  Future<Either<String, int>> deleteCategory(int id);

  Future<Either<String, ExpenseCategory?>> getCategoryById(
    int id,
  );

  Future<Either<String, List<ExpenseCategory>>> getAllCategories();

  Future<Either<String, List<ExpenseCategory>>> getActiveCategories();

  Future<Either<String, List<ExpenseCategory>>> getParentCategories();

  Future<Either<String, List<ExpenseCategory>>> getChildCategories(
    int parentId,
  );

  Stream<Either<String, List<ExpenseCategory>>> watchAllCategories();

  Stream<Either<String, List<ExpenseCategory>>> watchActiveCategories();

  Stream<Either<String, List<ExpenseCategory>>> watchChildCategories(
    int parentId,
  );

  Future<Either<String, List<ExpenseCategory>>> searchCategories(
    String keyword,
  );

  Future<Either<String, bool>> isCodeExists(
    String code, {
    int? excludeId,
  });

  Future<Either<String, int>> activateCategory(int id);

  Future<Either<String, int>> deactivateCategory(int id);

  Future<Either<String, int>> countCategories();
}
