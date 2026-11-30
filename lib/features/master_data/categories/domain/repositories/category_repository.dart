import '../../domain/entities/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> getAllCategories();

  Stream<List<Category>> watchAllCategories();

  Future<Category?> getCategoryById(int id);

  Future<List<Category>> getRootCategories();

  Future<List<Category>> getChildCategories(int parentId);

  Future<int> insertCategory(Category category);

  Future<bool> updateCategory(Category category);

  Future<bool> deleteCategory(int id);
}
