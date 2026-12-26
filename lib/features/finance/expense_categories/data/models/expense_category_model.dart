import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/expense_category.dart';

part 'expense_category_model.freezed.dart';

@freezed
abstract class ExpenseCategoryModel with _$ExpenseCategoryModel {
  const factory ExpenseCategoryModel({
    required int id,
    required String name,
    required String code,
    int? parentId,
    String? description,
    String? icon,
    String? color,
    @Default(true) bool isActive,
    @Default(0) int sortOrder,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _ExpenseCategoryModel;
}

extension ExpenseCategoryModelX on ExpenseCategoryModel {
  ExpenseCategory toEntity() {
    return ExpenseCategory(
      id: id,
      name: name,
      code: code,
      parentId: parentId,
      description: description,
      icon: icon,
      color: color,
      isActive: isActive,
      sortOrder: sortOrder,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
