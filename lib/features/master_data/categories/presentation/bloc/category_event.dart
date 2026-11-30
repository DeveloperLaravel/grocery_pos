import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/category.dart';

part 'category_event.freezed.dart';

@freezed
sealed class CategoryEvent with _$CategoryEvent {
  // Load
  const factory CategoryEvent.loadRequested() = CategoryLoadRequested;

  // Watch
  const factory CategoryEvent.watchRequested() = CategoryWatchRequested;

  // Get By ID
  const factory CategoryEvent.getByIdRequested({
    required int id,
  }) = CategoryGetByIdRequested;

  // Get Root Categories
  const factory CategoryEvent.getRootRequested() = CategoryGetRootRequested;

  // Get Child Categories
  const factory CategoryEvent.getChildrenRequested({
    required int parentId,
  }) = CategoryGetChildrenRequested;

  // Create
  const factory CategoryEvent.createRequested({
    required Category category,
  }) = CategoryCreateRequested;

  // Update
  const factory CategoryEvent.updateRequested({
    required Category category,
  }) = CategoryUpdateRequested;

  // Delete
  const factory CategoryEvent.deleteRequested({
    required int id,
  }) = CategoryDeleteRequested;

  // Search
  const factory CategoryEvent.searchChanged({
    required String query,
  }) = CategorySearchChanged;

  // Clear Messages
  const factory CategoryEvent.clearMessages() = CategoryClearMessages;

  // Clear Selection
  const factory CategoryEvent.clearSelection() = CategoryClearSelection;

  // Stream Data
  const factory CategoryEvent.categoriesUpdated({
    required List<Category> categories,
  }) = CategoryCategoriesUpdated;

  // Stream Error
  const factory CategoryEvent.watchFailed({
    required String message,
  }) = CategoryWatchFailed;
}
