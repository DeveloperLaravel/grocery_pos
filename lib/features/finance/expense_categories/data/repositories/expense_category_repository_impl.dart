import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/expense_category.dart';
import '../../domain/repositories/expense_category_repository.dart';

import '../datasources/expense_category_local_data_source.dart';
import '../models/expense_category_model.dart';

@LazySingleton(as: ExpenseCategoryRepository)
class ExpenseCategoryRepositoryImpl implements ExpenseCategoryRepository {
  final ExpenseCategoryLocalDataSource _localDataSource;

  ExpenseCategoryRepositoryImpl(this._localDataSource);

  String _error(Object error) {
    return error.toString().replaceFirst('Bad state: ', '');
  }

  Future<Either<String, T>> _execute<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } catch (e) {
      return Left(_error(e));
    }
  }

  Stream<Either<String, List<ExpenseCategory>>> _watch(
    Stream<List<ExpenseCategoryModel>> source,
  ) async* {
    try {
      await for (final items in source) {
        yield Right(
          items.map((item) => item.toEntity()).toList(),
        );
      }
    } catch (error) {
      yield Left(_error(error));
    }
  }

  @override
  Future<Either<String, int>> createCategory(
    ExpenseCategory category,
  ) {
    return _execute(
      () => _localDataSource.createCategory(
        ExpenseCategoryModel(
          id: 0,
          name: category.name,
          code: category.code,
          parentId: category.parentId,
          description: category.description,
          icon: category.icon,
          color: category.color,
          isActive: category.isActive,
          sortOrder: category.sortOrder,
          createdAt: category.createdAt,
          updatedAt: category.updatedAt,
        ),
      ),
    );
  }

  @override
  Future<Either<String, bool>> updateCategory(
    ExpenseCategory category,
  ) {
    return _execute(
      () => _localDataSource.updateCategory(
        ExpenseCategoryModel(
          id: category.id,
          name: category.name,
          code: category.code,
          parentId: category.parentId,
          description: category.description,
          icon: category.icon,
          color: category.color,
          isActive: category.isActive,
          sortOrder: category.sortOrder,
          createdAt: category.createdAt,
          updatedAt: category.updatedAt,
        ),
      ),
    );
  }

  @override
  Future<Either<String, int>> deleteCategory(int id) {
    return _execute(() => _localDataSource.deleteCategory(id));
  }

  @override
  Future<Either<String, ExpenseCategory?>> getCategoryById(int id) {
    return _execute(() async {
      final result = await _localDataSource.getCategoryById(id);
      return result?.toEntity();
    });
  }

  @override
  Future<Either<String, List<ExpenseCategory>>> getAllCategories() {
    return _execute(() async {
      final result = await _localDataSource.getAllCategories();
      return result.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Future<Either<String, List<ExpenseCategory>>> getActiveCategories() {
    return _execute(() async {
      final result = await _localDataSource.getActiveCategories();
      return result.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Future<Either<String, List<ExpenseCategory>>> getParentCategories() {
    return _execute(() async {
      final result = await _localDataSource.getParentCategories();
      return result.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Future<Either<String, List<ExpenseCategory>>> getChildCategories(
    int parentId,
  ) {
    return _execute(() async {
      final result = await _localDataSource.getChildCategories(parentId);
      return result.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Stream<Either<String, List<ExpenseCategory>>> watchAllCategories() {
    return _watch(_localDataSource.watchAllCategories());
  }

  @override
  Stream<Either<String, List<ExpenseCategory>>> watchActiveCategories() {
    return _watch(_localDataSource.watchActiveCategories());
  }

  @override
  Stream<Either<String, List<ExpenseCategory>>> watchChildCategories(
    int parentId,
  ) {
    return _watch(_localDataSource.watchChildCategories(parentId));
  }

  @override
  Future<Either<String, List<ExpenseCategory>>> searchCategories(
    String keyword,
  ) {
    return _execute(() async {
      final result = await _localDataSource.searchCategories(keyword);
      return result.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Future<Either<String, bool>> isCodeExists(
    String code, {
    int? excludeId,
  }) {
    return _execute(
      () => _localDataSource.isCodeExists(
        code,
        excludeId: excludeId,
      ),
    );
  }

  @override
  Future<Either<String, int>> activateCategory(int id) {
    return _execute(() => _localDataSource.activateCategory(id));
  }

  @override
  Future<Either<String, int>> deactivateCategory(int id) {
    return _execute(() => _localDataSource.deactivateCategory(id));
  }

  @override
  Future<Either<String, int>> countCategories() {
    return _execute(() => _localDataSource.countCategories());
  }
}
