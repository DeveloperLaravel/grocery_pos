
import 'package:injectable/injectable.dart';

import '../../domain/entities/category.dart';
import '../../domain/repositories/category_repository.dart';

import '../database/categories_local_datasource.dart';
import '../mappers/category_mapper.dart';

@LazySingleton(as: CategoryRepository)
class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryLocalRepository _localRepository;

  CategoryRepositoryImpl(this._localRepository);

  @override
  Future<Category?> getCategoryById(int id) async {
    final result = await _localRepository.getCategoryById(id);

    if (result == null) return null;

    return CategoryMapper.fromDb(result);
  }

  @override
  Future<List<Category>> getAllCategories() async {
    final result = await _localRepository.getAllCategories();

    return CategoryMapper.fromDbList(result);
  }

  @override
  Stream<List<Category>> watchAllCategories() {
    return _localRepository.watchAllCategories().map(
      (categories) => CategoryMapper.fromDbList(categories),
    );
  }

  @override
  Future<List<Category>> getRootCategories() async {
    final result = await _localRepository.getRootCategories();

    return CategoryMapper.fromDbList(result);
  }

  @override
  Future<List<Category>> getChildCategories(int parentId) async {
    final result =
        await _localRepository.getChildCategories(parentId);

    return CategoryMapper.fromDbList(result);
  }

  @override
  Future<int> insertCategory(Category category) {
    final companion =
        CategoryMapper.toInsertCompanion(category);

    return _localRepository.insertCategory(companion);
  }

  @override
  Future<bool> updateCategory(Category category) {
    final companion =
        CategoryMapper.toUpdateCompanion(category);

    return _localRepository.updateCategory(
      category.id,
      companion,
    );
  }

  @override
  Future<bool> deleteCategory(int id) async {
    final deletedRows =
        await _localRepository.deleteCategory(id);

    return deletedRows > 0;
  }
}
