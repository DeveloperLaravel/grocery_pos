

import '../../../../../core/database/app_database.dart';


abstract class CategoryLocalRepository {
  Future<CategoryDb?> getCategoryById(int id);

  Future<List<CategoryDb>> getAllCategories();

  Stream<List<CategoryDb>> watchAllCategories();

  Future<List<CategoryDb>> getRootCategories();

  Future<List<CategoryDb>> getChildCategories(int parentId);

  Future<int> insertCategory(CategoriesCompanion entry);

  Future<bool> updateCategory(
    int id,
    CategoriesCompanion entry,
  );

  Future<int> deleteCategory(int id);
}
