import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';

import '../../../../../core/database/daos/master_data/products/categories_dao.dart';
import 'categories_local_datasource.dart';

@LazySingleton(as: CategoryLocalDataSource)
class CategoryLocalDataSourceImpl implements CategoryLocalDataSource {
  final CategoriesDao dao;

  const CategoryLocalDataSourceImpl({required this.dao});

  @override
  Future<CategoryDb?> getCategoryById(int id) {
    return dao.getCategoryById(id);
  }

  @override
  Future<List<CategoryDb>> getAllCategories() {
    return dao.getAllCategories();
  }

  @override
  Stream<List<CategoryDb>> watchAllCategories() {
    return dao.watchAllCategories();
  }

  @override
  Future<List<CategoryDb>> getRootCategories() {
    return dao.getRootCategories();
  }

  @override
  Future<List<CategoryDb>> getChildCategories(int parentId) {
    return dao.getChildCategories(parentId);
  }

  @override
  Future<int> insertCategory(CategoriesCompanion entry) {
    return dao.insertCategory(entry);
  }

  @override
  Future<bool> updateCategory(int id, CategoriesCompanion entry) {
    return dao.updateCategory(id, entry);
  }

  @override
  Future<int> deleteCategory(int id) {
    return dao.deleteCategory(id);
  }
}
