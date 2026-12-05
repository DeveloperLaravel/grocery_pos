
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/expense.dart';

part 'expenses_state.freezed.dart';

@freezed
abstract class ExpensesState with _$ExpensesState {
  const factory ExpensesState({
    // =====================================================
    // LIST
    // =====================================================

    @Default([]) List<Expense> expenses,

    // =====================================================
    // SELECTED EXPENSE
    // =====================================================

    Expense? selectedExpense,

    // =====================================================
    // LOADING
    // =====================================================

    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isLoadingDetails,
    @Default(false) bool isCancelling,
    @Default(false) bool isLoadingStatistics,

    // =====================================================
    // FILTERS
    // =====================================================

    int? selectedCategoryId,
    int? selectedPaymentMethodId,
    String? selectedStatus,
    DateTime? startDate,
    DateTime? endDate,

    @Default('') String searchQuery,

    // =====================================================
    // STATISTICS
    // =====================================================

    @Default(0.0) double totalExpenses,
    @Default(0.0) double totalByDateRange,
    @Default(0.0) double totalByCategory,
    @Default(0.0) double totalByPaymentMethod,

    // =====================================================
    // COUNTS
    // =====================================================

    @Default(0) int totalCount,
    @Default(0) int paidCount,
    @Default(0) int draftCount,
    @Default(0) int cancelledCount,

    // =====================================================
    // MESSAGES
    // =====================================================

    String? errorMessage,
    String? successMessage,
  }) = _ExpensesState;
}
