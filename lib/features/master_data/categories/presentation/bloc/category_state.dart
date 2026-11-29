import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/category.dart';

part 'category_state.freezed.dart';

@freezed
abstract class CategoryState with _$CategoryState {
  const factory CategoryState({
    @Default([]) List<Category> categories,
    @Default([]) List<Category> filteredCategories,
    @Default([]) List<Category> rootCategories,
    @Default([]) List<Category> childCategories,

    Category? selectedCategory,

    @Default('') String searchQuery,

    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isDeleting,
    @Default(false) bool isWatching,

    String? errorMessage,
    String? successMessage,
  }) = _CategoryState;
}