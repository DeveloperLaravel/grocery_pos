// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expenses_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExpensesState {
// =====================================================
// LIST
// =====================================================
  List<Expense>
      get expenses; // =====================================================
// SELECTED EXPENSE
// =====================================================
  Expense?
      get selectedExpense; // =====================================================
// LOADING
// =====================================================
  bool get isLoading;
  bool get isSaving;
  bool get isLoadingDetails;
  bool get isCancelling;
  bool
      get isLoadingStatistics; // =====================================================
// FILTERS
// =====================================================
  int? get selectedCategoryId;
  int? get selectedPaymentMethodId;
  String? get selectedStatus;
  DateTime? get startDate;
  DateTime? get endDate;
  String
      get searchQuery; // =====================================================
// STATISTICS
// =====================================================
  double get totalExpenses;
  double get totalByDateRange;
  double get totalByCategory;
  double
      get totalByPaymentMethod; // =====================================================
// COUNTS
// =====================================================
  int get totalCount;
  int get paidCount;
  int get draftCount;
  int get cancelledCount; // =====================================================
// MESSAGES
// =====================================================
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of ExpensesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ExpensesStateCopyWith<ExpensesState> get copyWith =>
      _$ExpensesStateCopyWithImpl<ExpensesState>(
          this as ExpensesState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ExpensesState &&
            const DeepCollectionEquality().equals(other.expenses, expenses) &&
            (identical(other.selectedExpense, selectedExpense) ||
                other.selectedExpense == selectedExpense) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isLoadingDetails, isLoadingDetails) ||
                other.isLoadingDetails == isLoadingDetails) &&
            (identical(other.isCancelling, isCancelling) ||
                other.isCancelling == isCancelling) &&
            (identical(other.isLoadingStatistics, isLoadingStatistics) ||
                other.isLoadingStatistics == isLoadingStatistics) &&
            (identical(other.selectedCategoryId, selectedCategoryId) ||
                other.selectedCategoryId == selectedCategoryId) &&
            (identical(
                    other.selectedPaymentMethodId, selectedPaymentMethodId) ||
                other.selectedPaymentMethodId == selectedPaymentMethodId) &&
            (identical(other.selectedStatus, selectedStatus) ||
                other.selectedStatus == selectedStatus) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.totalByDateRange, totalByDateRange) ||
                other.totalByDateRange == totalByDateRange) &&
            (identical(other.totalByCategory, totalByCategory) ||
                other.totalByCategory == totalByCategory) &&
            (identical(other.totalByPaymentMethod, totalByPaymentMethod) ||
                other.totalByPaymentMethod == totalByPaymentMethod) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.paidCount, paidCount) ||
                other.paidCount == paidCount) &&
            (identical(other.draftCount, draftCount) ||
                other.draftCount == draftCount) &&
            (identical(other.cancelledCount, cancelledCount) ||
                other.cancelledCount == cancelledCount) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        const DeepCollectionEquality().hash(expenses),
        selectedExpense,
        isLoading,
        isSaving,
        isLoadingDetails,
        isCancelling,
        isLoadingStatistics,
        selectedCategoryId,
        selectedPaymentMethodId,
        selectedStatus,
        startDate,
        endDate,
        searchQuery,
        totalExpenses,
        totalByDateRange,
        totalByCategory,
        totalByPaymentMethod,
        totalCount,
        paidCount,
        draftCount,
        cancelledCount,
        errorMessage,
        successMessage
      ]);

  @override
  String toString() {
    return 'ExpensesState(expenses: $expenses, selectedExpense: $selectedExpense, isLoading: $isLoading, isSaving: $isSaving, isLoadingDetails: $isLoadingDetails, isCancelling: $isCancelling, isLoadingStatistics: $isLoadingStatistics, selectedCategoryId: $selectedCategoryId, selectedPaymentMethodId: $selectedPaymentMethodId, selectedStatus: $selectedStatus, startDate: $startDate, endDate: $endDate, searchQuery: $searchQuery, totalExpenses: $totalExpenses, totalByDateRange: $totalByDateRange, totalByCategory: $totalByCategory, totalByPaymentMethod: $totalByPaymentMethod, totalCount: $totalCount, paidCount: $paidCount, draftCount: $draftCount, cancelledCount: $cancelledCount, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $ExpensesStateCopyWith<$Res> {
  factory $ExpensesStateCopyWith(
          ExpensesState value, $Res Function(ExpensesState) _then) =
      _$ExpensesStateCopyWithImpl;
  @useResult
  $Res call(
      {List<Expense> expenses,
      Expense? selectedExpense,
      bool isLoading,
      bool isSaving,
      bool isLoadingDetails,
      bool isCancelling,
      bool isLoadingStatistics,
      int? selectedCategoryId,
      int? selectedPaymentMethodId,
      String? selectedStatus,
      DateTime? startDate,
      DateTime? endDate,
      String searchQuery,
      double totalExpenses,
      double totalByDateRange,
      double totalByCategory,
      double totalByPaymentMethod,
      int totalCount,
      int paidCount,
      int draftCount,
      int cancelledCount,
      String? errorMessage,
      String? successMessage});
}

/// @nodoc
class _$ExpensesStateCopyWithImpl<$Res>
    implements $ExpensesStateCopyWith<$Res> {
  _$ExpensesStateCopyWithImpl(this._self, this._then);

  final ExpensesState _self;
  final $Res Function(ExpensesState) _then;

  /// Create a copy of ExpensesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? expenses = null,
    Object? selectedExpense = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isLoadingDetails = null,
    Object? isCancelling = null,
    Object? isLoadingStatistics = null,
    Object? selectedCategoryId = freezed,
    Object? selectedPaymentMethodId = freezed,
    Object? selectedStatus = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? searchQuery = null,
    Object? totalExpenses = null,
    Object? totalByDateRange = null,
    Object? totalByCategory = null,
    Object? totalByPaymentMethod = null,
    Object? totalCount = null,
    Object? paidCount = null,
    Object? draftCount = null,
    Object? cancelledCount = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      expenses: null == expenses
          ? _self.expenses
          : expenses // ignore: cast_nullable_to_non_nullable
              as List<Expense>,
      selectedExpense: freezed == selectedExpense
          ? _self.selectedExpense
          : selectedExpense // ignore: cast_nullable_to_non_nullable
              as Expense?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingDetails: null == isLoadingDetails
          ? _self.isLoadingDetails
          : isLoadingDetails // ignore: cast_nullable_to_non_nullable
              as bool,
      isCancelling: null == isCancelling
          ? _self.isCancelling
          : isCancelling // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingStatistics: null == isLoadingStatistics
          ? _self.isLoadingStatistics
          : isLoadingStatistics // ignore: cast_nullable_to_non_nullable
              as bool,
      selectedCategoryId: freezed == selectedCategoryId
          ? _self.selectedCategoryId
          : selectedCategoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedPaymentMethodId: freezed == selectedPaymentMethodId
          ? _self.selectedPaymentMethodId
          : selectedPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedStatus: freezed == selectedStatus
          ? _self.selectedStatus
          : selectedStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      startDate: freezed == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      totalExpenses: null == totalExpenses
          ? _self.totalExpenses
          : totalExpenses // ignore: cast_nullable_to_non_nullable
              as double,
      totalByDateRange: null == totalByDateRange
          ? _self.totalByDateRange
          : totalByDateRange // ignore: cast_nullable_to_non_nullable
              as double,
      totalByCategory: null == totalByCategory
          ? _self.totalByCategory
          : totalByCategory // ignore: cast_nullable_to_non_nullable
              as double,
      totalByPaymentMethod: null == totalByPaymentMethod
          ? _self.totalByPaymentMethod
          : totalByPaymentMethod // ignore: cast_nullable_to_non_nullable
              as double,
      totalCount: null == totalCount
          ? _self.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      paidCount: null == paidCount
          ? _self.paidCount
          : paidCount // ignore: cast_nullable_to_non_nullable
              as int,
      draftCount: null == draftCount
          ? _self.draftCount
          : draftCount // ignore: cast_nullable_to_non_nullable
              as int,
      cancelledCount: null == cancelledCount
          ? _self.cancelledCount
          : cancelledCount // ignore: cast_nullable_to_non_nullable
              as int,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ExpensesState].
extension ExpensesStatePatterns on ExpensesState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ExpensesState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExpensesState() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ExpensesState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExpensesState():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ExpensesState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExpensesState() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            List<Expense> expenses,
            Expense? selectedExpense,
            bool isLoading,
            bool isSaving,
            bool isLoadingDetails,
            bool isCancelling,
            bool isLoadingStatistics,
            int? selectedCategoryId,
            int? selectedPaymentMethodId,
            String? selectedStatus,
            DateTime? startDate,
            DateTime? endDate,
            String searchQuery,
            double totalExpenses,
            double totalByDateRange,
            double totalByCategory,
            double totalByPaymentMethod,
            int totalCount,
            int paidCount,
            int draftCount,
            int cancelledCount,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExpensesState() when $default != null:
        return $default(
            _that.expenses,
            _that.selectedExpense,
            _that.isLoading,
            _that.isSaving,
            _that.isLoadingDetails,
            _that.isCancelling,
            _that.isLoadingStatistics,
            _that.selectedCategoryId,
            _that.selectedPaymentMethodId,
            _that.selectedStatus,
            _that.startDate,
            _that.endDate,
            _that.searchQuery,
            _that.totalExpenses,
            _that.totalByDateRange,
            _that.totalByCategory,
            _that.totalByPaymentMethod,
            _that.totalCount,
            _that.paidCount,
            _that.draftCount,
            _that.cancelledCount,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            List<Expense> expenses,
            Expense? selectedExpense,
            bool isLoading,
            bool isSaving,
            bool isLoadingDetails,
            bool isCancelling,
            bool isLoadingStatistics,
            int? selectedCategoryId,
            int? selectedPaymentMethodId,
            String? selectedStatus,
            DateTime? startDate,
            DateTime? endDate,
            String searchQuery,
            double totalExpenses,
            double totalByDateRange,
            double totalByCategory,
            double totalByPaymentMethod,
            int totalCount,
            int paidCount,
            int draftCount,
            int cancelledCount,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExpensesState():
        return $default(
            _that.expenses,
            _that.selectedExpense,
            _that.isLoading,
            _that.isSaving,
            _that.isLoadingDetails,
            _that.isCancelling,
            _that.isLoadingStatistics,
            _that.selectedCategoryId,
            _that.selectedPaymentMethodId,
            _that.selectedStatus,
            _that.startDate,
            _that.endDate,
            _that.searchQuery,
            _that.totalExpenses,
            _that.totalByDateRange,
            _that.totalByCategory,
            _that.totalByPaymentMethod,
            _that.totalCount,
            _that.paidCount,
            _that.draftCount,
            _that.cancelledCount,
            _that.errorMessage,
            _that.successMessage);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            List<Expense> expenses,
            Expense? selectedExpense,
            bool isLoading,
            bool isSaving,
            bool isLoadingDetails,
            bool isCancelling,
            bool isLoadingStatistics,
            int? selectedCategoryId,
            int? selectedPaymentMethodId,
            String? selectedStatus,
            DateTime? startDate,
            DateTime? endDate,
            String searchQuery,
            double totalExpenses,
            double totalByDateRange,
            double totalByCategory,
            double totalByPaymentMethod,
            int totalCount,
            int paidCount,
            int draftCount,
            int cancelledCount,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExpensesState() when $default != null:
        return $default(
            _that.expenses,
            _that.selectedExpense,
            _that.isLoading,
            _that.isSaving,
            _that.isLoadingDetails,
            _that.isCancelling,
            _that.isLoadingStatistics,
            _that.selectedCategoryId,
            _that.selectedPaymentMethodId,
            _that.selectedStatus,
            _that.startDate,
            _that.endDate,
            _that.searchQuery,
            _that.totalExpenses,
            _that.totalByDateRange,
            _that.totalByCategory,
            _that.totalByPaymentMethod,
            _that.totalCount,
            _that.paidCount,
            _that.draftCount,
            _that.cancelledCount,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ExpensesState implements ExpensesState {
  const _ExpensesState(
      {final List<Expense> expenses = const [],
      this.selectedExpense,
      this.isLoading = false,
      this.isSaving = false,
      this.isLoadingDetails = false,
      this.isCancelling = false,
      this.isLoadingStatistics = false,
      this.selectedCategoryId,
      this.selectedPaymentMethodId,
      this.selectedStatus,
      this.startDate,
      this.endDate,
      this.searchQuery = '',
      this.totalExpenses = 0.0,
      this.totalByDateRange = 0.0,
      this.totalByCategory = 0.0,
      this.totalByPaymentMethod = 0.0,
      this.totalCount = 0,
      this.paidCount = 0,
      this.draftCount = 0,
      this.cancelledCount = 0,
      this.errorMessage,
      this.successMessage})
      : _expenses = expenses;

// =====================================================
// LIST
// =====================================================
  final List<Expense> _expenses;
// =====================================================
// LIST
// =====================================================
  @override
  @JsonKey()
  List<Expense> get expenses {
    if (_expenses is EqualUnmodifiableListView) return _expenses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_expenses);
  }

// =====================================================
// SELECTED EXPENSE
// =====================================================
  @override
  final Expense? selectedExpense;
// =====================================================
// LOADING
// =====================================================
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSaving;
  @override
  @JsonKey()
  final bool isLoadingDetails;
  @override
  @JsonKey()
  final bool isCancelling;
  @override
  @JsonKey()
  final bool isLoadingStatistics;
// =====================================================
// FILTERS
// =====================================================
  @override
  final int? selectedCategoryId;
  @override
  final int? selectedPaymentMethodId;
  @override
  final String? selectedStatus;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
  @override
  @JsonKey()
  final String searchQuery;
// =====================================================
// STATISTICS
// =====================================================
  @override
  @JsonKey()
  final double totalExpenses;
  @override
  @JsonKey()
  final double totalByDateRange;
  @override
  @JsonKey()
  final double totalByCategory;
  @override
  @JsonKey()
  final double totalByPaymentMethod;
// =====================================================
// COUNTS
// =====================================================
  @override
  @JsonKey()
  final int totalCount;
  @override
  @JsonKey()
  final int paidCount;
  @override
  @JsonKey()
  final int draftCount;
  @override
  @JsonKey()
  final int cancelledCount;
// =====================================================
// MESSAGES
// =====================================================
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of ExpensesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ExpensesStateCopyWith<_ExpensesState> get copyWith =>
      __$ExpensesStateCopyWithImpl<_ExpensesState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ExpensesState &&
            const DeepCollectionEquality().equals(other._expenses, _expenses) &&
            (identical(other.selectedExpense, selectedExpense) ||
                other.selectedExpense == selectedExpense) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isLoadingDetails, isLoadingDetails) ||
                other.isLoadingDetails == isLoadingDetails) &&
            (identical(other.isCancelling, isCancelling) ||
                other.isCancelling == isCancelling) &&
            (identical(other.isLoadingStatistics, isLoadingStatistics) ||
                other.isLoadingStatistics == isLoadingStatistics) &&
            (identical(other.selectedCategoryId, selectedCategoryId) ||
                other.selectedCategoryId == selectedCategoryId) &&
            (identical(
                    other.selectedPaymentMethodId, selectedPaymentMethodId) ||
                other.selectedPaymentMethodId == selectedPaymentMethodId) &&
            (identical(other.selectedStatus, selectedStatus) ||
                other.selectedStatus == selectedStatus) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.totalExpenses, totalExpenses) ||
                other.totalExpenses == totalExpenses) &&
            (identical(other.totalByDateRange, totalByDateRange) ||
                other.totalByDateRange == totalByDateRange) &&
            (identical(other.totalByCategory, totalByCategory) ||
                other.totalByCategory == totalByCategory) &&
            (identical(other.totalByPaymentMethod, totalByPaymentMethod) ||
                other.totalByPaymentMethod == totalByPaymentMethod) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.paidCount, paidCount) ||
                other.paidCount == paidCount) &&
            (identical(other.draftCount, draftCount) ||
                other.draftCount == draftCount) &&
            (identical(other.cancelledCount, cancelledCount) ||
                other.cancelledCount == cancelledCount) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        const DeepCollectionEquality().hash(_expenses),
        selectedExpense,
        isLoading,
        isSaving,
        isLoadingDetails,
        isCancelling,
        isLoadingStatistics,
        selectedCategoryId,
        selectedPaymentMethodId,
        selectedStatus,
        startDate,
        endDate,
        searchQuery,
        totalExpenses,
        totalByDateRange,
        totalByCategory,
        totalByPaymentMethod,
        totalCount,
        paidCount,
        draftCount,
        cancelledCount,
        errorMessage,
        successMessage
      ]);

  @override
  String toString() {
    return 'ExpensesState(expenses: $expenses, selectedExpense: $selectedExpense, isLoading: $isLoading, isSaving: $isSaving, isLoadingDetails: $isLoadingDetails, isCancelling: $isCancelling, isLoadingStatistics: $isLoadingStatistics, selectedCategoryId: $selectedCategoryId, selectedPaymentMethodId: $selectedPaymentMethodId, selectedStatus: $selectedStatus, startDate: $startDate, endDate: $endDate, searchQuery: $searchQuery, totalExpenses: $totalExpenses, totalByDateRange: $totalByDateRange, totalByCategory: $totalByCategory, totalByPaymentMethod: $totalByPaymentMethod, totalCount: $totalCount, paidCount: $paidCount, draftCount: $draftCount, cancelledCount: $cancelledCount, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$ExpensesStateCopyWith<$Res>
    implements $ExpensesStateCopyWith<$Res> {
  factory _$ExpensesStateCopyWith(
          _ExpensesState value, $Res Function(_ExpensesState) _then) =
      __$ExpensesStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<Expense> expenses,
      Expense? selectedExpense,
      bool isLoading,
      bool isSaving,
      bool isLoadingDetails,
      bool isCancelling,
      bool isLoadingStatistics,
      int? selectedCategoryId,
      int? selectedPaymentMethodId,
      String? selectedStatus,
      DateTime? startDate,
      DateTime? endDate,
      String searchQuery,
      double totalExpenses,
      double totalByDateRange,
      double totalByCategory,
      double totalByPaymentMethod,
      int totalCount,
      int paidCount,
      int draftCount,
      int cancelledCount,
      String? errorMessage,
      String? successMessage});
}

/// @nodoc
class __$ExpensesStateCopyWithImpl<$Res>
    implements _$ExpensesStateCopyWith<$Res> {
  __$ExpensesStateCopyWithImpl(this._self, this._then);

  final _ExpensesState _self;
  final $Res Function(_ExpensesState) _then;

  /// Create a copy of ExpensesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? expenses = null,
    Object? selectedExpense = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isLoadingDetails = null,
    Object? isCancelling = null,
    Object? isLoadingStatistics = null,
    Object? selectedCategoryId = freezed,
    Object? selectedPaymentMethodId = freezed,
    Object? selectedStatus = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? searchQuery = null,
    Object? totalExpenses = null,
    Object? totalByDateRange = null,
    Object? totalByCategory = null,
    Object? totalByPaymentMethod = null,
    Object? totalCount = null,
    Object? paidCount = null,
    Object? draftCount = null,
    Object? cancelledCount = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_ExpensesState(
      expenses: null == expenses
          ? _self._expenses
          : expenses // ignore: cast_nullable_to_non_nullable
              as List<Expense>,
      selectedExpense: freezed == selectedExpense
          ? _self.selectedExpense
          : selectedExpense // ignore: cast_nullable_to_non_nullable
              as Expense?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingDetails: null == isLoadingDetails
          ? _self.isLoadingDetails
          : isLoadingDetails // ignore: cast_nullable_to_non_nullable
              as bool,
      isCancelling: null == isCancelling
          ? _self.isCancelling
          : isCancelling // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingStatistics: null == isLoadingStatistics
          ? _self.isLoadingStatistics
          : isLoadingStatistics // ignore: cast_nullable_to_non_nullable
              as bool,
      selectedCategoryId: freezed == selectedCategoryId
          ? _self.selectedCategoryId
          : selectedCategoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedPaymentMethodId: freezed == selectedPaymentMethodId
          ? _self.selectedPaymentMethodId
          : selectedPaymentMethodId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedStatus: freezed == selectedStatus
          ? _self.selectedStatus
          : selectedStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      startDate: freezed == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      totalExpenses: null == totalExpenses
          ? _self.totalExpenses
          : totalExpenses // ignore: cast_nullable_to_non_nullable
              as double,
      totalByDateRange: null == totalByDateRange
          ? _self.totalByDateRange
          : totalByDateRange // ignore: cast_nullable_to_non_nullable
              as double,
      totalByCategory: null == totalByCategory
          ? _self.totalByCategory
          : totalByCategory // ignore: cast_nullable_to_non_nullable
              as double,
      totalByPaymentMethod: null == totalByPaymentMethod
          ? _self.totalByPaymentMethod
          : totalByPaymentMethod // ignore: cast_nullable_to_non_nullable
              as double,
      totalCount: null == totalCount
          ? _self.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      paidCount: null == paidCount
          ? _self.paidCount
          : paidCount // ignore: cast_nullable_to_non_nullable
              as int,
      draftCount: null == draftCount
          ? _self.draftCount
          : draftCount // ignore: cast_nullable_to_non_nullable
              as int,
      cancelledCount: null == cancelledCount
          ? _self.cancelledCount
          : cancelledCount // ignore: cast_nullable_to_non_nullable
              as int,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
