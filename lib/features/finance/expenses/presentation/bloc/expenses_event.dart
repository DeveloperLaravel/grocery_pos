import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/expense.dart';

part 'expenses_event.freezed.dart';

@freezed
sealed class ExpensesEvent with _$ExpensesEvent {
  const factory ExpensesEvent.received(List<Expense> rows) =
      ExpenseRowsReceived;
  const factory ExpensesEvent.streamFailed(String message) =
      ExpenseStreamFailed;
  const factory ExpensesEvent.loadExpenses() = LoadExpenses;
  const factory ExpensesEvent.watchExpenses() = WatchExpenses;

  const factory ExpensesEvent.loadExpenseById({required int id}) =
      LoadExpenseById;

  const factory ExpensesEvent.createExpense({required Expense expense}) =
      CreateExpenseEvent;

  const factory ExpensesEvent.updateExpense({required Expense expense}) =
      UpdateExpenseEvent;

  const factory ExpensesEvent.filterByCategory({required int categoryId}) =
      FilterExpensesByCategory;

  const factory ExpensesEvent.filterByPaymentMethod({
    required int paymentMethodId,
  }) = FilterExpensesByPaymentMethod;

  const factory ExpensesEvent.filterByStatus({required String status}) =
      FilterExpensesByStatus;

  const factory ExpensesEvent.filterByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) = FilterExpensesByDateRange;

  const factory ExpensesEvent.clearFilters() = ClearExpenseFilters;

  const factory ExpensesEvent.searchExpenses({required String keyword}) =
      SearchExpensesEvent;

  const factory ExpensesEvent.cancelExpense({
    required int id,
    required int cancelledBy,
    required String reason,
  }) = CancelExpenseEvent;

  const factory ExpensesEvent.loadStatistics() = LoadExpenseStatistics;

  const factory ExpensesEvent.loadStatisticsByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) = LoadExpenseStatisticsByDateRange;

  const factory ExpensesEvent.loadTotalByCategory({required int categoryId}) =
      LoadTotalByCategory;

  const factory ExpensesEvent.loadTotalByPaymentMethod({
    required int paymentMethodId,
  }) = LoadTotalByPaymentMethod;

  const factory ExpensesEvent.loadCounts() = LoadExpenseCounts;

  const factory ExpensesEvent.reset() = ResetExpenses;
}
