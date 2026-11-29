import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/category.dart';

part 'category_event.freezed.dart';

@freezed
sealed class CategoryEvent with _$CategoryEvent {
  const factory CategoryEvent.loadRequested() = LoadRequested;

  const factory CategoryEvent.watchRequested() = WatchRequested;

  const factory CategoryEvent.getByIdRequested(int id) =
      GetByIdRequested;

  const factory CategoryEvent.getRootRequested() = GetRootRequested;

  const factory CategoryEvent.getChildrenRequested(int parentId) =
      GetChildrenRequested;

  const factory CategoryEvent.createRequested(Category category) =
      CreateRequested;

  const factory CategoryEvent.updateRequested(Category category) =
      UpdateRequested;

  const factory CategoryEvent.deleteRequested(int id) =
      DeleteRequested;

  const factory CategoryEvent.searchChanged(String query) =
      SearchChanged;

  const factory CategoryEvent.clearMessages() = ClearMessages;

  const factory CategoryEvent.categoriesUpdated(
    List<Category> categories,
  ) = CategoriesUpdated;

  const factory CategoryEvent.watchFailed(String message) =
      WatchFailed;
}