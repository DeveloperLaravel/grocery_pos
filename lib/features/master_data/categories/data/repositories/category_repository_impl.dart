import 'package:injectable/injectable.dart';

import '../../domain/entities/category.dart';
import '../../domain/repositories/category_repository.dart';
import '../database/categories_local_datasource.dart';
import '../mappers/category_mapper.dart';
import '../models/category_model.dart';

@LazySingleton(as: CategoryRepository)
class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryLocalDataSource _localDataSource;

  const CategoryRepositoryImpl({
    required CategoryLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  @override
  Future<List<Category>> getAllCategories() async {
    final result = await _localDataSource.getAllCategories();
    return result
        .map(CategoryMapper.fromDb)
        .map((model) => model.toEntity())
        .toList();
  }

  @override
  Stream<List<Category>> watchAllCategories() {
    return _localDataSource.watchAllCategories().map(
          (result) => result
              .map(CategoryMapper.fromDb)
              .map((model) => model.toEntity())
              .toList(),
        );
  }

  @override
  Future<Category?> getCategoryById(int id) async {
    final result = await _localDataSource.getCategoryById(id);
    return result == null ? null : CategoryMapper.fromDb(result).toEntity();
  }

  @override
  Future<List<Category>> getRootCategories() async {
    final result = await _localDataSource.getRootCategories();
    return result
        .map(CategoryMapper.fromDb)
        .map((model) => model.toEntity())
        .toList();
  }

  @override
  Future<List<Category>> getChildCategories(int parentId) async {
    final result = await _localDataSource.getChildCategories(parentId);
    return result
        .map(CategoryMapper.fromDb)
        .map((model) => model.toEntity())
        .toList();
  }

  @override
  Future<int> insertCategory(Category category) {
    final model = CategoryModel.fromEntity(category);
    return _localDataSource.insertCategory(
      CategoryMapper.toInsertCompanion(model),
    );
  }

  @override
  Future<bool> updateCategory(Category category) {
    final model = CategoryModel.fromEntity(category);
    return _localDataSource.updateCategory(
      model.id,
      CategoryMapper.toUpdateCompanion(model),
    );
  }

  @override
  Future<bool> deleteCategory(int id) async {
    final deletedRows = await _localDataSource.deleteCategory(id);
    return deletedRows > 0;
  }
}
