import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/expense_category.dart';

part 'expense_categories_event.freezed.dart';

@freezed
sealed class ExpenseCategoriesEvent
    with _$ExpenseCategoriesEvent {
  // LOAD
  const factory ExpenseCategoriesEvent.started() = Started;

  // WATCH
  const factory ExpenseCategoriesEvent.watchCategories() =
      WatchCategories;

  // SEARCH
  const factory ExpenseCategoriesEvent.searchChanged(
    String keyword,
  ) = SearchChanged;

  // LOAD DETAILS
  const factory ExpenseCategoriesEvent.loadDetails(
    int id,
  ) = LoadDetails;

  // CREATE
  const factory ExpenseCategoriesEvent.create(
    ExpenseCategory category,
  ) = Create;

  // UPDATE
  const factory ExpenseCategoriesEvent.update(
    ExpenseCategory category,
  ) = Update;

  // DELETE
  const factory ExpenseCategoriesEvent.delete(
    int id,
  ) = Delete;

  // ACTIVATE
  const factory ExpenseCategoriesEvent.activate(
    int id,
  ) = Activate;

  // DEACTIVATE
  const factory ExpenseCategoriesEvent.deactivate(
    int id,
  ) = Deactivate;

  // LOAD PARENTS
  const factory ExpenseCategoriesEvent.loadParents() =
      LoadParents;

  // LOAD CHILDREN
  const factory ExpenseCategoriesEvent.loadChildren(
    int parentId,
  ) = LoadChildren;

  const factory ExpenseCategoriesEvent.categoriesReceived(
    List<ExpenseCategory> categories,
  ) = CategoriesReceived;

  const factory ExpenseCategoriesEvent.streamFailed(
    String message,
  ) = StreamFailed;

  // RESET MESSAGE
  const factory ExpenseCategoriesEvent.clearMessage() =
      ClearMessage;
}