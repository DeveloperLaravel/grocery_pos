import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../models/category_model.dart';

class CategoryMapper {
  const CategoryMapper();

  // Database -> Model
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

  // Model -> Database
  static CategoryDb toDb(CategoryModel model) {
    return CategoryDb(
      id: model.id,
      name: model.name,
      description: model.description,
      parentId: model.parentId,
      imagePath: model.imagePath,
      isActive: model.isActive,
      sortOrder: model.sortOrder,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  // Model -> Insert Companion
  static CategoriesCompanion toInsertCompanion(
    CategoryModel model,
  ) {
    return CategoriesCompanion.insert(
      name: model.name,
      description: Value(model.description),
      parentId: Value(model.parentId),
      imagePath: Value(model.imagePath),
      isActive: Value(model.isActive),
      sortOrder: Value(model.sortOrder),
      createdAt: Value(model.createdAt),
      updatedAt: Value(model.updatedAt),
    );
  }

  // Model -> Update Companion
  static CategoriesCompanion toUpdateCompanion(
    CategoryModel model,
  ) {
    return CategoriesCompanion(
      name: Value(model.name),
      description: Value(model.description),
      parentId: Value(model.parentId),
      imagePath: Value(model.imagePath),
      isActive: Value(model.isActive),
      sortOrder: Value(model.sortOrder),
      updatedAt: Value(DateTime.now()),
    );
  }
}
