import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/expense.dart';
import '../../domain/entities/expense_input.dart';

import '../../domain/usecases/create_expense.dart';
import '../../domain/usecases/update_expense.dart';
import '../../domain/usecases/get_expense_by_id.dart';
import '../../domain/usecases/get_all_expenses.dart';
import '../../domain/usecases/watch_all_expenses.dart';

import '../../domain/usecases/get_expenses_by_category.dart';
import '../../domain/usecases/get_expenses_by_payment_method.dart';
import '../../domain/usecases/get_expenses_by_status.dart';
import '../../domain/usecases/get_expenses_by_date_range.dart';

import '../../domain/usecases/search_expenses.dart';
import '../../domain/usecases/cancel_expense.dart';

import '../../domain/usecases/get_total_expenses.dart';
import '../../domain/usecases/get_total_expenses_by_date_range.dart';
import '../../domain/usecases/get_total_by_category.dart';
import '../../domain/usecases/get_total_by_payment_method.dart';

import '../../domain/usecases/count_expenses.dart';
import '../../domain/usecases/count_expenses_by_status.dart';

import 'expenses_event.dart';
import 'expenses_state.dart';

@injectable
class ExpensesBloc extends Bloc<ExpensesEvent, ExpensesState> {
  // =====================================================
  // USE CASES
  // =====================================================

  final CreateExpense _createExpense;
  final UpdateExpense _updateExpense;

  final GetExpenseById _getExpenseById;
  final GetAllExpenses _getAllExpenses;
  final WatchAllExpenses _watchAllExpenses;

  final GetExpensesByCategory _getExpensesByCategory;
  final GetExpensesByPaymentMethod _getExpensesByPaymentMethod;
  final GetExpensesByStatus _getExpensesByStatus;
  final GetExpensesByDateRange _getExpensesByDateRange;

  final SearchExpenses _searchExpenses;
  final CancelExpense _cancelExpense;

  final GetTotalExpenses _getTotalExpenses;
  final GetTotalExpensesByDateRange _getTotalExpensesByDateRange;
  final GetTotalByCategory _getTotalByCategory;
  final GetTotalByPaymentMethod _getTotalByPaymentMethod;

  final CountExpenses _countExpenses;
  final CountExpensesByStatus _countExpensesByStatus;

  // =====================================================
  // SUBSCRIPTIONS
  // =====================================================

  void submitExpense(
    ExpenseInput input,
    String title,
    int category,
    int method,
    bool paid,
    int? userId,
  ) {
    final row = input.build(
      title: title,
      category: category,
      method: method,
      paid: paid,
      userId: userId,
    );
    add(
      input.original == null
          ? ExpensesEvent.createExpense(expense: row)
          : ExpensesEvent.updateExpense(expense: row),
    );
  }

  List<Expense> _visible(List<Expense> rows) {
    final q = state.searchQuery.trim().toLowerCase();
    return rows
        .where(
          (e) =>
              (state.selectedStatus == null ||
                  e.status == state.selectedStatus) &&
              (state.selectedCategoryId == null ||
                  e.expenseCategoryId == state.selectedCategoryId) &&
              (state.selectedPaymentMethodId == null ||
                  e.paymentMethodId == state.selectedPaymentMethodId) &&
              (state.startDate == null ||
                  !e.expenseDate.isBefore(state.startDate!)) &&
              (state.endDate == null ||
                  !e.expenseDate.isAfter(state.endDate!)) &&
              (q.isEmpty ||
                  [
                    e.title,
                    e.expenseNumber,
                    e.description,
                    e.recipientName,
                    e.referenceNumber,
                    e.notes,
                  ].any((v) => v?.toLowerCase().contains(q) ?? false)),
        )
        .toList(growable: false);
  }

  StreamSubscription<List<Expense>>? _expensesSubscription;

  ExpensesBloc(
    this._createExpense,
    this._updateExpense,
    this._getExpenseById,
    this._getAllExpenses,
    this._watchAllExpenses,
    this._getExpensesByCategory,
    this._getExpensesByPaymentMethod,
    this._getExpensesByStatus,
    this._getExpensesByDateRange,
    this._searchExpenses,
    this._cancelExpense,
    this._getTotalExpenses,
    this._getTotalExpensesByDateRange,
    this._getTotalByCategory,
    this._getTotalByPaymentMethod,
    this._countExpenses,
    this._countExpensesByStatus,
  ) : super(const ExpensesState()) {
    // =====================================================
    // LOAD
    // =====================================================

    on<LoadExpenses>(_onLoadExpenses);
    on<ExpenseRowsReceived>(
      (event, emit) => emit(
        state.copyWith(expenses: _visible(event.rows), isLoading: false),
      ),
    );
    on<ExpenseStreamFailed>(
      (event, emit) =>
          emit(state.copyWith(isLoading: false, errorMessage: event.message)),
    );
    on<WatchExpenses>(_onWatchExpenses);
    on<LoadExpenseById>(_onLoadExpenseById);

    // =====================================================
    // CREATE / UPDATE
    // =====================================================

    on<CreateExpenseEvent>(_onCreateExpense);
    on<UpdateExpenseEvent>(_onUpdateExpense);

    // =====================================================
    // FILTER
    // =====================================================

    on<FilterExpensesByCategory>(_onFilterByCategory);
    on<FilterExpensesByPaymentMethod>(_onFilterByPaymentMethod);
    on<FilterExpensesByStatus>(_onFilterByStatus);
    on<FilterExpensesByDateRange>(_onFilterByDateRange);
    on<ClearExpenseFilters>(_onClearFilters);

    // =====================================================
    // SEARCH
    // =====================================================

    on<SearchExpensesEvent>(_onSearchExpenses);

    // =====================================================
    // CANCEL
    // =====================================================

    on<CancelExpenseEvent>(_onCancelExpense);

    // =====================================================
    // STATISTICS
    // =====================================================

    on<LoadExpenseStatistics>(_onLoadStatistics);
    on<LoadExpenseStatisticsByDateRange>(_onLoadStatisticsByDateRange);

    on<LoadTotalByCategory>(_onLoadTotalByCategory);
    on<LoadTotalByPaymentMethod>(_onLoadTotalByPaymentMethod);

    // =====================================================
    // COUNTS
    // =====================================================

    on<LoadExpenseCounts>(_onLoadCounts);

    // =====================================================
    // RESET
    // =====================================================

    on<ResetExpenses>(_onReset);
  }

  // =====================================================
  // HELPER
  // =====================================================

  Future<void> _refreshExpenses(Emitter<ExpensesState> emit) async {
    final result = await _getAllExpenses();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (expenses) {
        emit(state.copyWith(expenses: _visible(expenses)));
      },
    );
  }

  // =====================================================
  // LOAD ALL
  // =====================================================

  Future<void> _onLoadExpenses(
    LoadExpenses event,
    Emitter<ExpensesState> emit,
  ) async {
    emit(
      state.copyWith(isLoading: true, errorMessage: null, successMessage: null),
    );

    final result = await _getAllExpenses();

    if (emit.isDone || isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (expenses) {
        emit(
          state.copyWith(
            isLoading: false,
            expenses: _visible(expenses),
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

  Future<void> _onWatchExpenses(
    WatchExpenses event,
    Emitter<ExpensesState> emit,
  ) async {
    await _expensesSubscription?.cancel();

    if (emit.isDone || isClosed) return;

    emit(state.copyWith(isLoading: true, errorMessage: null));

    _expensesSubscription = _watchAllExpenses().listen(
      (rows) {
        if (!isClosed) add(ExpensesEvent.received(rows));
      },
      onError: (Object e) {
        if (!isClosed) add(ExpensesEvent.streamFailed(e.toString()));
      },
    );
  }

  Future<void> _onLoadExpenseById(
    LoadExpenseById event,
    Emitter<ExpensesState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoadingDetails: true,
        selectedExpense: null,
        errorMessage: null,
      ),
    );

    final result = await _getExpenseById(event.id);

    if (emit.isDone || isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(isLoadingDetails: false, errorMessage: error));
      },
      (expense) {
        emit(
          state.copyWith(
            isLoadingDetails: false,
            selectedExpense: expense,
            errorMessage: expense == null ? 'Expense not found.' : null,
          ),
        );
      },
    );
  }

  // =====================================================
  // CREATE
  // =====================================================

  Future<void> _onCreateExpense(
    CreateExpenseEvent event,
    Emitter<ExpensesState> emit,
  ) async {
    if (state.isSaving) return;
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _createExpense(event.expense);

    if (emit.isDone || isClosed) return;

    await result.fold(
      (error) async {
        emit(state.copyWith(isSaving: false, errorMessage: error));
      },
      (id) async {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم إضافة المصروف بنجاح.',
          ),
        );

        await _refreshExpenses(emit);

        if (isClosed) return;

        add(const ExpensesEvent.loadStatistics());
        add(const ExpensesEvent.loadCounts());
      },
    );
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<void> _onUpdateExpense(
    UpdateExpenseEvent event,
    Emitter<ExpensesState> emit,
  ) async {
    if (state.isSaving) return;
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _updateExpense(event.expense);

    if (emit.isDone || isClosed) return;

    await result.fold(
      (error) async {
        emit(state.copyWith(isSaving: false, errorMessage: error));
      },
      (updated) async {
        if (!updated) {
          emit(
            state.copyWith(isSaving: false, errorMessage: 'Expense not found.'),
          );
          return;
        }

        emit(
          state.copyWith(
            isSaving: false,
            selectedExpense: event.expense,
            successMessage: 'تم تعديل المصروف بنجاح.',
          ),
        );

        await _refreshExpenses(emit);

        if (isClosed) return;

        add(const ExpensesEvent.loadStatistics());
        add(const ExpensesEvent.loadCounts());
      },
    );
  }

  // =====================================================
  // FILTER BY CATEGORY
  // =====================================================

  Future<void> _onFilterByCategory(
    FilterExpensesByCategory event,
    Emitter<ExpensesState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        selectedCategoryId: event.categoryId,
        selectedPaymentMethodId: null,
        selectedStatus: null,
        startDate: null,
        endDate: null,
        searchQuery: state.searchQuery,
        errorMessage: null,
      ),
    );

    final result = await _getExpensesByCategory(event.categoryId);

    if (emit.isDone || isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (expenses) {
        emit(state.copyWith(isLoading: false, expenses: _visible(expenses)));
      },
    );
  }

  // =====================================================
  // FILTER BY PAYMENT METHOD
  // =====================================================

  Future<void> _onFilterByPaymentMethod(
    FilterExpensesByPaymentMethod event,
    Emitter<ExpensesState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        selectedCategoryId: null,
        selectedPaymentMethodId: event.paymentMethodId,
        selectedStatus: null,
        startDate: null,
        endDate: null,
        searchQuery: state.searchQuery,
        errorMessage: null,
      ),
    );

    final result = await _getExpensesByPaymentMethod(event.paymentMethodId);

    if (emit.isDone || isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (expenses) {
        emit(state.copyWith(isLoading: false, expenses: _visible(expenses)));
      },
    );
  }

  // =====================================================
  // FILTER BY STATUS
  // =====================================================

  Future<void> _onFilterByStatus(
    FilterExpensesByStatus event,
    Emitter<ExpensesState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        selectedCategoryId: null,
        selectedPaymentMethodId: null,
        selectedStatus: event.status,
        startDate: null,
        endDate: null,
        searchQuery: state.searchQuery,
        errorMessage: null,
      ),
    );

    final result = await _getExpensesByStatus(event.status);

    if (emit.isDone || isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (expenses) {
        emit(state.copyWith(isLoading: false, expenses: _visible(expenses)));
      },
    );
  }

  // =====================================================
  // FILTER BY DATE RANGE
  // =====================================================

  Future<void> _onFilterByDateRange(
    FilterExpensesByDateRange event,
    Emitter<ExpensesState> emit,
  ) async {
    if (event.startDate.isAfter(event.endDate)) {
      emit(state.copyWith(errorMessage: 'Start date must be before end date.'));
      return;
    }

    emit(
      state.copyWith(
        isLoading: true,
        selectedCategoryId: null,
        selectedPaymentMethodId: null,
        selectedStatus: null,
        startDate: event.startDate,
        endDate: event.endDate,
        searchQuery: state.searchQuery,
        errorMessage: null,
      ),
    );

    final result = await _getExpensesByDateRange(
      startDate: event.startDate,
      endDate: event.endDate,
    );

    if (emit.isDone || isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (expenses) {
        emit(state.copyWith(isLoading: false, expenses: _visible(expenses)));
      },
    );
  }

  // =====================================================
  // CLEAR FILTERS
  // =====================================================

  Future<void> _onClearFilters(
    ClearExpenseFilters event,
    Emitter<ExpensesState> emit,
  ) async {
    emit(
      state.copyWith(
        selectedCategoryId: null,
        selectedPaymentMethodId: null,
        selectedStatus: null,
        startDate: null,
        endDate: null,
        searchQuery: '',
        errorMessage: null,
      ),
    );

    add(const ExpensesEvent.loadExpenses());
  }

  // =====================================================
  // SEARCH
  // =====================================================

  Future<void> _onSearchExpenses(
    SearchExpensesEvent event,
    Emitter<ExpensesState> emit,
  ) async {
    final keyword = event.keyword.trim();

    emit(
      state.copyWith(isLoading: true, searchQuery: keyword, errorMessage: null),
    );

    if (keyword.isEmpty) {
      final result = await _getAllExpenses();

      if (emit.isDone || isClosed || state.searchQuery != keyword) return;

      result.fold(
        (error) {
          emit(state.copyWith(isLoading: false, errorMessage: error));
        },
        (expenses) {
          emit(state.copyWith(isLoading: false, expenses: _visible(expenses)));
        },
      );

      return;
    }

    final result = await _searchExpenses(keyword);

    if (emit.isDone || isClosed || state.searchQuery != keyword) return;

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (expenses) {
        emit(state.copyWith(isLoading: false, expenses: _visible(expenses)));
      },
    );
  }

  // =====================================================
  // CANCEL
  // =====================================================

  Future<void> _onCancelExpense(
    CancelExpenseEvent event,
    Emitter<ExpensesState> emit,
  ) async {
    emit(
      state.copyWith(
        isCancelling: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _cancelExpense(
      id: event.id,
      cancelledBy: event.cancelledBy,
      reason: event.reason,
    );

    if (emit.isDone || isClosed) return;

    await result.fold(
      (error) async {
        emit(state.copyWith(isCancelling: false, errorMessage: error));
      },
      (affectedRows) async {
        if (affectedRows == 0) {
          emit(
            state.copyWith(
              isCancelling: false,
              errorMessage: 'Expense was not cancelled.',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isCancelling: false,
            successMessage: 'تم إلغاء المصروف بنجاح.',
            selectedExpense: state.selectedExpense?.id == event.id
                ? state.selectedExpense!.copyWith(
                    status: 'cancelled',
                    cancelledBy: event.cancelledBy,
                    cancelledAt: DateTime.now(),
                    cancellationReason: event.reason.trim(),
                  )
                : state.selectedExpense,
          ),
        );

        await _refreshExpenses(emit);

        if (isClosed) return;

        add(const ExpensesEvent.loadStatistics());
        add(const ExpensesEvent.loadCounts());
      },
    );
  }

  // =====================================================
  // LOAD STATISTICS
  // =====================================================

  Future<void> _onLoadStatistics(
    LoadExpenseStatistics event,
    Emitter<ExpensesState> emit,
  ) async {
    emit(state.copyWith(isLoadingStatistics: true, errorMessage: null));

    final totalResult = await _getTotalExpenses();

    if (emit.isDone || isClosed) return;

    final countResult = await _countExpenses();

    if (emit.isDone || isClosed) return;

    final paidResult = await _countExpensesByStatus('paid');

    if (emit.isDone || isClosed) return;

    final draftResult = await _countExpensesByStatus('draft');

    if (emit.isDone || isClosed) return;

    final cancelledResult = await _countExpensesByStatus('cancelled');

    if (emit.isDone || isClosed) return;

    String? error;

    totalResult.fold((e) => error ??= e, (_) {});
    countResult.fold((e) => error ??= e, (_) {});
    paidResult.fold((e) => error ??= e, (_) {});
    draftResult.fold((e) => error ??= e, (_) {});
    cancelledResult.fold((e) => error ??= e, (_) {});

    emit(
      state.copyWith(
        isLoadingStatistics: false,
        totalExpenses: totalResult.fold(
          (_) => state.totalExpenses,
          (value) => value,
        ),
        totalCount: countResult.fold((_) => state.totalCount, (value) => value),
        paidCount: paidResult.fold((_) => state.paidCount, (value) => value),
        draftCount: draftResult.fold((_) => state.draftCount, (value) => value),
        cancelledCount: cancelledResult.fold(
          (_) => state.cancelledCount,
          (value) => value,
        ),
        errorMessage: error,
      ),
    );
  }

  // =====================================================
  // STATISTICS BY DATE RANGE
  // =====================================================

  Future<void> _onLoadStatisticsByDateRange(
    LoadExpenseStatisticsByDateRange event,
    Emitter<ExpensesState> emit,
  ) async {
    if (event.startDate.isAfter(event.endDate)) {
      emit(state.copyWith(errorMessage: 'Invalid date range.'));
      return;
    }

    emit(state.copyWith(isLoadingStatistics: true, errorMessage: null));

    final result = await _getTotalExpensesByDateRange(
      startDate: event.startDate,
      endDate: event.endDate,
    );

    if (emit.isDone || isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(isLoadingStatistics: false, errorMessage: error));
      },
      (total) {
        emit(
          state.copyWith(
            isLoadingStatistics: false,
            totalByDateRange: total,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // TOTAL BY CATEGORY
  // =====================================================

  Future<void> _onLoadTotalByCategory(
    LoadTotalByCategory event,
    Emitter<ExpensesState> emit,
  ) async {
    emit(state.copyWith(isLoadingStatistics: true, errorMessage: null));

    final result = await _getTotalByCategory(event.categoryId);

    if (emit.isDone || isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(isLoadingStatistics: false, errorMessage: error));
      },
      (total) {
        emit(
          state.copyWith(
            isLoadingStatistics: false,
            totalByCategory: total,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // TOTAL BY PAYMENT METHOD
  // =====================================================

  Future<void> _onLoadTotalByPaymentMethod(
    LoadTotalByPaymentMethod event,
    Emitter<ExpensesState> emit,
  ) async {
    emit(state.copyWith(isLoadingStatistics: true, errorMessage: null));

    final result = await _getTotalByPaymentMethod(event.paymentMethodId);

    if (emit.isDone || isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(isLoadingStatistics: false, errorMessage: error));
      },
      (total) {
        emit(
          state.copyWith(
            isLoadingStatistics: false,
            totalByPaymentMethod: total,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // COUNTS
  // =====================================================

  Future<void> _onLoadCounts(
    LoadExpenseCounts event,
    Emitter<ExpensesState> emit,
  ) async {
    final totalResult = await _countExpenses();

    if (emit.isDone || isClosed) return;

    final paidResult = await _countExpensesByStatus('paid');

    if (emit.isDone || isClosed) return;

    final draftResult = await _countExpensesByStatus('draft');

    if (emit.isDone || isClosed) return;

    final cancelledResult = await _countExpensesByStatus('cancelled');

    if (emit.isDone || isClosed) return;

    String? error;

    totalResult.fold((e) => error ??= e, (_) {});
    paidResult.fold((e) => error ??= e, (_) {});
    draftResult.fold((e) => error ??= e, (_) {});
    cancelledResult.fold((e) => error ??= e, (_) {});

    emit(
      state.copyWith(
        totalCount: totalResult.fold((_) => state.totalCount, (value) => value),
        paidCount: paidResult.fold((_) => state.paidCount, (value) => value),
        draftCount: draftResult.fold((_) => state.draftCount, (value) => value),
        cancelledCount: cancelledResult.fold(
          (_) => state.cancelledCount,
          (value) => value,
        ),
        errorMessage: error,
      ),
    );
  }

  // =====================================================
  // RESET
  // =====================================================

  Future<void> _onReset(
    ResetExpenses event,
    Emitter<ExpensesState> emit,
  ) async {
    await _expensesSubscription?.cancel();
    _expensesSubscription = null;

    if (isClosed) return;

    emit(const ExpensesState());
  }

  // =====================================================
  // CLOSE
  // =====================================================

  @override
  Future<void> close() async {
    await _expensesSubscription?.cancel();
    return super.close();
  }
}

extension ExpenseTab on ExpensesState {
  String get currentTab => startDate != null ? 'date' : selectedStatus ?? 'all';
}
