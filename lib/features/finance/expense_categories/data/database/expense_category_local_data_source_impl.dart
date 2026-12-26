import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/finance/expense_categories_dao.dart'
    show ExpenseCategoriesDao;
import '../mappers/expense_category_mapper.dart';
import '../models/expense_category_model.dart';
import 'expense_category_local_data_source.dart';

@LazySingleton(as: ExpenseCategoryLocalDataSource)
class ExpenseCategoryLocalDataSourceImpl
    implements ExpenseCategoryLocalDataSource {
  final ExpenseCategoriesDao _dao;

  ExpenseCategoryLocalDataSourceImpl(this._dao);

  @override
  Future<int> createCategory(
    ExpenseCategoryModel model,
  ) async {
    return _dao.insertCategory(
      _toInsertCompanion(model),
    );
  }

  @override
  Future<bool> updateCategory(
    ExpenseCategoryModel model,
  ) async {
    final companion = ExpenseCategoriesCompanion(
      id: Value(model.id),
      name: Value(model.name),
      code: Value(model.code),
      parentId: Value(model.parentId),
      description: Value(model.description),
      icon: Value(model.icon),
      color: Value(model.color),
      isActive: Value(model.isActive),
      sortOrder: Value(model.sortOrder),
      updatedAt: Value(DateTime.now()),
    );

    return _dao.updateCategory(companion);
  }

  @override
  Future<int> deleteCategory(int id) {
    return _dao.deleteCategory(id);
  }

  @override
  Future<ExpenseCategoryModel?> getCategoryById(
    int id,
  ) async {
    final result = await _dao.getCategoryById(id);

    if (result == null) return null;

    return ExpenseCategoryMapper.fromDb(result);
  }

  @override
  Future<List<ExpenseCategoryModel>> getAllCategories() async {
    final result = await _dao.getAllCategories();

    return ExpenseCategoryMapper.fromDbList(result);
  }

  @override
  Future<List<ExpenseCategoryModel>> getActiveCategories() async {
    final result = await _dao.getActiveCategories();

    return ExpenseCategoryMapper.fromDbList(result);
  }

  @override
  Future<List<ExpenseCategoryModel>> getParentCategories() async {
    final result = await _dao.getParentCategories();

    return ExpenseCategoryMapper.fromDbList(result);
  }

  @override
  Future<List<ExpenseCategoryModel>> getChildCategories(
    int parentId,
  ) async {
    final result = await _dao.getChildCategories(parentId);

    return ExpenseCategoryMapper.fromDbList(result);
  }

  @override
  Stream<List<ExpenseCategoryModel>> watchAllCategories() {
    return _dao.watchAllCategories().map(
          ExpenseCategoryMapper.fromDbList,
        );
  }

  @override
  Stream<List<ExpenseCategoryModel>> watchActiveCategories() {
    return _dao.watchActiveCategories().map(
          ExpenseCategoryMapper.fromDbList,
        );
  }

  @override
  Stream<List<ExpenseCategoryModel>> watchChildCategories(
    int parentId,
  ) {
    return _dao.watchChildCategories(parentId).map(
          ExpenseCategoryMapper.fromDbList,
        );
  }

  @override
  Future<List<ExpenseCategoryModel>> searchCategories(
    String keyword,
  ) async {
    final result = await _dao.searchCategories(keyword);

    return ExpenseCategoryMapper.fromDbList(result);
  }

  @override
  Future<bool> isCodeExists(
    String code, {
    int? excludeId,
  }) {
    return _dao.isCodeExists(
      code,
      excludeId: excludeId,
    );
  }

  @override
  Future<int> activateCategory(int id) {
    return _dao.activateCategory(id);
  }

  @override
  Future<int> deactivateCategory(int id) {
    return _dao.deactivateCategory(id);
  }

  @override
  Future<int> countCategories() {
    return _dao.countCategories();
  }

  ExpenseCategoriesCompanion _toInsertCompanion(
    ExpenseCategoryModel model,
  ) {
    return ExpenseCategoriesCompanion.insert(
      name: model.name,
      code: model.code,
      parentId: Value(model.parentId),
      description: Value(model.description),
      icon: Value(model.icon),
      color: Value(model.color),
      isActive: Value(model.isActive),
      sortOrder: Value(model.sortOrder),
      updatedAt: Value(model.updatedAt),
    );
  }
}
