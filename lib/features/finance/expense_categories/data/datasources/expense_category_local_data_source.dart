import '../models/expense_category_model.dart';

abstract class ExpenseCategoryLocalDataSource {
  Future<int> createCategory(ExpenseCategoryModel model);

  Future<bool> updateCategory(ExpenseCategoryModel model);

  Future<int> deleteCategory(int id);

  Future<ExpenseCategoryModel?> getCategoryById(int id);

  Future<List<ExpenseCategoryModel>> getAllCategories();

  Future<List<ExpenseCategoryModel>> getActiveCategories();

  Future<List<ExpenseCategoryModel>> getParentCategories();

  Future<List<ExpenseCategoryModel>> getChildCategories(
    int parentId,
  );

  Stream<List<ExpenseCategoryModel>> watchAllCategories();

  Stream<List<ExpenseCategoryModel>> watchActiveCategories();

  Stream<List<ExpenseCategoryModel>> watchChildCategories(
    int parentId,
  );

  Future<List<ExpenseCategoryModel>> searchCategories(
    String keyword,
  );

  Future<bool> isCodeExists(
    String code, {
    int? excludeId,
  });

  Future<int> activateCategory(int id);

  Future<int> deactivateCategory(int id);

  Future<int> countCategories();
}
