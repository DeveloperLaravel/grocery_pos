import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';

import '../../../../../core/database/daos/master_data/products/categories_dao.dart';
import 'categories_local_datasource.dart';

@LazySingleton(as: CategoryLocalDataSource)
class CategoryLocalDataSourceImpl implements CategoryLocalDataSource {
  final CategoriesDao _dao;

  const CategoryLocalDataSourceImpl({
    required CategoriesDao dao,
  }) : _dao = dao;

  @override
  Future<CategoryDb?> getCategoryById(int id) {
    return _dao.getCategoryById(id);
  }

  @override
  Future<List<CategoryDb>> getAllCategories() {
    return _dao.getAllCategories();
  }

  @override
  Stream<List<CategoryDb>> watchAllCategories() {
    return _dao.watchAllCategories();
  }

  @override
  Future<List<CategoryDb>> getRootCategories() {
    return _dao.getRootCategories();
  }

  @override
  Future<List<CategoryDb>> getChildCategories(int parentId) {
    return _dao.getChildCategories(parentId);
  }

  @override
  Future<int> insertCategory(CategoriesCompanion entry) {
    return _dao.insertCategory(entry);
  }

  @override
  Future<bool> updateCategory(
    int id,
    CategoriesCompanion entry,
  ) {
    return _dao.updateCategory(id, entry);
  }

  @override
  Future<int> deleteCategory(int id) {
    return _dao.deleteCategory(id);
  }
}
