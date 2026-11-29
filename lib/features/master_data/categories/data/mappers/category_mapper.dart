
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/category.dart';
import '../models/category_model.dart';

class CategoryMapper {
  const CategoryMapper._();

  /// Drift DB -> Model
  static CategoryModel fromDb(CategoryDb db) {
    return CategoryModel(
      id: db.id,
      name: db.name,
      description: db.description,
      parentId: db.parentId,
      imagePath: db.imagePath,
      isActive: db.isActive,
      sortOrder: db.sortOrder,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  /// Model -> Entity
  static Category toEntity(CategoryModel model) {
    return model;
  }

  /// Entity -> Model
  static CategoryModel fromEntity(Category category) {
    return CategoryModel(
      id: category.id,
      name: category.name,
      description: category.description,
      parentId: category.parentId,
      imagePath: category.imagePath,
      isActive: category.isActive,
      sortOrder: category.sortOrder,
      createdAt: category.createdAt,
      updatedAt: category.updatedAt,
    );
  }

  /// DB List -> Model List
  static List<CategoryModel> fromDbList(
    List<CategoryDb> list,
  ) {
    return list.map(fromDb).toList();
  }

  /// Entity List -> Model List
  static List<CategoryModel> fromEntityList(
    List<Category> list,
  ) {
    return list.map(fromEntity).toList();
  }

  /// Model -> Drift Insert Companion
  static CategoriesCompanion toInsertCompanion(
    Category category,
  ) {
    return CategoriesCompanion.insert(
      name: category.name,
      description: Value(category.description),
      parentId: Value(category.parentId),
      imagePath: Value(category.imagePath),
      isActive: Value(category.isActive),
      sortOrder: Value(category.sortOrder),
      createdAt: Value(category.createdAt),
      updatedAt: Value(category.updatedAt),
    );
  }

  /// Model -> Drift Update Companion
  static CategoriesCompanion toUpdateCompanion(
    Category category,
  ) {
    return CategoriesCompanion(
      name: Value(category.name),
      description: Value(category.description),
      parentId: Value(category.parentId),
      imagePath: Value(category.imagePath),
      isActive: Value(category.isActive),
      sortOrder: Value(category.sortOrder),
      updatedAt: Value(DateTime.now()),
    );
  }
}
