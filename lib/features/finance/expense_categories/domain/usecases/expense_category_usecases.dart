import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import '../entities/expense_category.dart';
import '../repositories/expense_category_repository.dart';

part 'create_expense_category.dart';
part 'update_expense_category.dart';
part 'delete_expense_category.dart';
part 'get_expense_category_by_id.dart';
part 'get_all_expense_categories.dart';
part 'get_active_expense_categories.dart';
part 'get_parent_expense_categories.dart';
part 'get_child_expense_categories.dart';
part 'watch_expense_categories.dart';
part 'watch_active_expense_categories.dart';
part 'watch_child_expense_categories.dart';
part 'search_expense_categories.dart';
part 'is_expense_category_code_exists.dart';
part 'activate_expense_category.dart';
part 'deactivate_expense_category.dart';
part 'count_expense_categories.dart';

Either<String, ExpenseCategory> _prepareCategory(
  ExpenseCategory category, {
  required bool isUpdate,
}) {
  final name = category.name.trim();
  final code = category.code.trim();

  if (isUpdate && category.id <= 0) {
    return Left('Expense category ID must be positive.');
  }
  if (name.isEmpty || name.length > 100) {
    return Left('Category name must contain 1 to 100 characters.');
  }
  if (code.isEmpty || code.length > 30) {
    return Left('Category code must contain 1 to 30 characters.');
  }
  if (category.parentId != null && category.parentId! <= 0) {
    return Left('Parent category ID must be positive.');
  }
  if (isUpdate && category.parentId == category.id) {
    return Left('A category cannot be its own parent.');
  }

  return Right(
    category.copyWith(
      name: name,
      code: code,
      description: category.description?.trim().isEmpty ?? true
          ? null
          : category.description!.trim(),
      icon:
          category.icon?.trim().isEmpty ?? true ? null : category.icon!.trim(),
      color: category.color?.trim().isEmpty ?? true
          ? null
          : category.color!.trim(),
    ),
  );
}

// =====================================================
// CREATE
// =====================================================
