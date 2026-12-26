import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/expense_category.dart';
import '../models/expense_category_model.dart';

class ExpenseCategoryMapper {
  const ExpenseCategoryMapper._();

  static ExpenseCategoryModel fromDb(
    ExpenseCategoryDb db,
  ) {
    return ExpenseCategoryModel(
      id: db.id,
      name: db.name,
      code: db.code,
      parentId: db.parentId,
      description: db.description,
      icon: db.icon,
      color: db.color,
      isActive: db.isActive,
      sortOrder: db.sortOrder,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static List<ExpenseCategoryModel> fromDbList(
    List<ExpenseCategoryDb> items,
  ) {
    return items.map(fromDb).toList();
  }

  static ExpenseCategoryModel fromEntity(
    ExpenseCategory entity,
  ) {
    return ExpenseCategoryModel(
      id: entity.id,
      name: entity.name,
      code: entity.code,
      parentId: entity.parentId,
      description: entity.description,
      icon: entity.icon,
      color: entity.color,
      isActive: entity.isActive,
      sortOrder: entity.sortOrder,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  static ExpenseCategoriesCompanion toCompanion(
    ExpenseCategory entity,
  ) {
    return ExpenseCategoriesCompanion.insert(
      name: entity.name,
      code: entity.code,
      parentId: Value(entity.parentId),
      description: Value(entity.description),
      icon: Value(entity.icon),
      color: Value(entity.color),
      isActive: Value(entity.isActive),
      sortOrder: Value(entity.sortOrder),
      updatedAt: Value(entity.updatedAt),
    );
  }
}
