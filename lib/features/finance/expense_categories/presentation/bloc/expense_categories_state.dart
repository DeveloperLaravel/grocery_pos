import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/expense_category.dart';

part 'expense_categories_state.freezed.dart';

@freezed
abstract class ExpenseCategoriesState
    with _$ExpenseCategoriesState {
  const factory ExpenseCategoriesState({
    @Default([]) List<ExpenseCategory> categories,
    @Default([]) List<ExpenseCategory> parents,
    @Default([]) List<ExpenseCategory> children,

    ExpenseCategory? selectedCategory,

    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isDeleting,

    @Default('') String searchQuery,

    String? errorMessage,
    String? successMessage,
  }) = _ExpenseCategoriesState;
}