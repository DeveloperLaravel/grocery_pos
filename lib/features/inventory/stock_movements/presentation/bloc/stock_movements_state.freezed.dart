// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_movements_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockMovementsState {
// =====================================================
// Main Data
// =====================================================
  List<StockMovement> get movements;
  StockMovement?
      get selectedMovement; // =====================================================
// Loading States
// =====================================================
  bool get isLoading;
  bool get isRecording;
  bool get isTransferring;
  bool get isLoadingStatistics;
  bool
      get isLoadingBalance; // =====================================================
// Watch
// =====================================================
  bool get isWatching;
  StockMovementsWatchList?
      get activeWatch; // =====================================================
// Statistics
// =====================================================
  int get totalMovements;
  int get incomingCount;
  int get outgoingCount;
  int get adjustmentCount;
  int get transferCount; // =====================================================
// Filter Counts
// =====================================================
  int? get storeMovementCount;
  int? get productMovementCount;
  int?
      get typeMovementCount; // =====================================================
// Stock Balance
// =====================================================
  double? get currentStock;
  double? get availableStock;
  double?
      get averageCost; // =====================================================
// Filters
// =====================================================
  int? get selectedStoreId;
  int? get selectedProductId;
  String? get selectedMovementType;
  DateTime? get startDate;
  DateTime?
      get endDate; // =====================================================
// Pagination
// =====================================================
  int get currentPage;
  int get pageSize;
  bool get hasMore; // =====================================================
// Operation Result
// =====================================================
  int? get lastCreatedMovementId;
  bool get operationSuccess;
  String?
      get successMessage; // =====================================================
// Errors
// =====================================================
  String? get errorMessage;
  String? get recordError;
  String? get transferError;
  String? get statisticsError;
  String? get balanceError;

  /// Create a copy of StockMovementsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockMovementsStateCopyWith<StockMovementsState> get copyWith =>
      _$StockMovementsStateCopyWithImpl<StockMovementsState>(
          this as StockMovementsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockMovementsState &&
            const DeepCollectionEquality().equals(other.movements, movements) &&
            (identical(other.selectedMovement, selectedMovement) ||
                other.selectedMovement == selectedMovement) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isRecording, isRecording) ||
                other.isRecording == isRecording) &&
            (identical(other.isTransferring, isTransferring) ||
                other.isTransferring == isTransferring) &&
            (identical(other.isLoadingStatistics, isLoadingStatistics) ||
                other.isLoadingStatistics == isLoadingStatistics) &&
            (identical(other.isLoadingBalance, isLoadingBalance) ||
                other.isLoadingBalance == isLoadingBalance) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.activeWatch, activeWatch) ||
                other.activeWatch == activeWatch) &&
            (identical(other.totalMovements, totalMovements) ||
                other.totalMovements == totalMovements) &&
            (identical(other.incomingCount, incomingCount) ||
                other.incomingCount == incomingCount) &&
            (identical(other.outgoingCount, outgoingCount) ||
                other.outgoingCount == outgoingCount) &&
            (identical(other.adjustmentCount, adjustmentCount) ||
                other.adjustmentCount == adjustmentCount) &&
            (identical(other.transferCount, transferCount) ||
                other.transferCount == transferCount) &&
            (identical(other.storeMovementCount, storeMovementCount) ||
                other.storeMovementCount == storeMovementCount) &&
            (identical(other.productMovementCount, productMovementCount) ||
                other.productMovementCount == productMovementCount) &&
            (identical(other.typeMovementCount, typeMovementCount) ||
                other.typeMovementCount == typeMovementCount) &&
            (identical(other.currentStock, currentStock) ||
                other.currentStock == currentStock) &&
            (identical(other.availableStock, availableStock) ||
                other.availableStock == availableStock) &&
            (identical(other.averageCost, averageCost) ||
                other.averageCost == averageCost) &&
            (identical(other.selectedStoreId, selectedStoreId) ||
                other.selectedStoreId == selectedStoreId) &&
            (identical(other.selectedProductId, selectedProductId) ||
                other.selectedProductId == selectedProductId) &&
            (identical(other.selectedMovementType, selectedMovementType) ||
                other.selectedMovementType == selectedMovementType) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.lastCreatedMovementId, lastCreatedMovementId) ||
                other.lastCreatedMovementId == lastCreatedMovementId) &&
            (identical(other.operationSuccess, operationSuccess) ||
                other.operationSuccess == operationSuccess) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.recordError, recordError) ||
                other.recordError == recordError) &&
            (identical(other.transferError, transferError) ||
                other.transferError == transferError) &&
            (identical(other.statisticsError, statisticsError) ||
                other.statisticsError == statisticsError) &&
            (identical(other.balanceError, balanceError) ||
                other.balanceError == balanceError));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        const DeepCollectionEquality().hash(movements),
        selectedMovement,
        isLoading,
        isRecording,
        isTransferring,
        isLoadingStatistics,
        isLoadingBalance,
        isWatching,
        activeWatch,
        totalMovements,
        incomingCount,
        outgoingCount,
        adjustmentCount,
        transferCount,
        storeMovementCount,
        productMovementCount,
        typeMovementCount,
        currentStock,
        availableStock,
        averageCost,
        selectedStoreId,
        selectedProductId,
        selectedMovementType,
        startDate,
        endDate,
        currentPage,
        pageSize,
        hasMore,
        lastCreatedMovementId,
        operationSuccess,
        successMessage,
        errorMessage,
        recordError,
        transferError,
        statisticsError,
        balanceError
      ]);

  @override
  String toString() {
    return 'StockMovementsState(movements: $movements, selectedMovement: $selectedMovement, isLoading: $isLoading, isRecording: $isRecording, isTransferring: $isTransferring, isLoadingStatistics: $isLoadingStatistics, isLoadingBalance: $isLoadingBalance, isWatching: $isWatching, activeWatch: $activeWatch, totalMovements: $totalMovements, incomingCount: $incomingCount, outgoingCount: $outgoingCount, adjustmentCount: $adjustmentCount, transferCount: $transferCount, storeMovementCount: $storeMovementCount, productMovementCount: $productMovementCount, typeMovementCount: $typeMovementCount, currentStock: $currentStock, availableStock: $availableStock, averageCost: $averageCost, selectedStoreId: $selectedStoreId, selectedProductId: $selectedProductId, selectedMovementType: $selectedMovementType, startDate: $startDate, endDate: $endDate, currentPage: $currentPage, pageSize: $pageSize, hasMore: $hasMore, lastCreatedMovementId: $lastCreatedMovementId, operationSuccess: $operationSuccess, successMessage: $successMessage, errorMessage: $errorMessage, recordError: $recordError, transferError: $transferError, statisticsError: $statisticsError, balanceError: $balanceError)';
  }
}

/// @nodoc
abstract mixin class $StockMovementsStateCopyWith<$Res> {
  factory $StockMovementsStateCopyWith(
          StockMovementsState value, $Res Function(StockMovementsState) _then) =
      _$StockMovementsStateCopyWithImpl;
  @useResult
  $Res call(
      {List<StockMovement> movements,
      StockMovement? selectedMovement,
      bool isLoading,
      bool isRecording,
      bool isTransferring,
      bool isLoadingStatistics,
      bool isLoadingBalance,
      bool isWatching,
      StockMovementsWatchList? activeWatch,
      int totalMovements,
      int incomingCount,
      int outgoingCount,
      int adjustmentCount,
      int transferCount,
      int? storeMovementCount,
      int? productMovementCount,
      int? typeMovementCount,
      double? currentStock,
      double? availableStock,
      double? averageCost,
      int? selectedStoreId,
      int? selectedProductId,
      String? selectedMovementType,
      DateTime? startDate,
      DateTime? endDate,
      int currentPage,
      int pageSize,
      bool hasMore,
      int? lastCreatedMovementId,
      bool operationSuccess,
      String? successMessage,
      String? errorMessage,
      String? recordError,
      String? transferError,
      String? statisticsError,
      String? balanceError});
}

/// @nodoc
class _$StockMovementsStateCopyWithImpl<$Res>
    implements $StockMovementsStateCopyWith<$Res> {
  _$StockMovementsStateCopyWithImpl(this._self, this._then);

  final StockMovementsState _self;
  final $Res Function(StockMovementsState) _then;

  /// Create a copy of StockMovementsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? movements = null,
    Object? selectedMovement = freezed,
    Object? isLoading = null,
    Object? isRecording = null,
    Object? isTransferring = null,
    Object? isLoadingStatistics = null,
    Object? isLoadingBalance = null,
    Object? isWatching = null,
    Object? activeWatch = freezed,
    Object? totalMovements = null,
    Object? incomingCount = null,
    Object? outgoingCount = null,
    Object? adjustmentCount = null,
    Object? transferCount = null,
    Object? storeMovementCount = freezed,
    Object? productMovementCount = freezed,
    Object? typeMovementCount = freezed,
    Object? currentStock = freezed,
    Object? availableStock = freezed,
    Object? averageCost = freezed,
    Object? selectedStoreId = freezed,
    Object? selectedProductId = freezed,
    Object? selectedMovementType = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? currentPage = null,
    Object? pageSize = null,
    Object? hasMore = null,
    Object? lastCreatedMovementId = freezed,
    Object? operationSuccess = null,
    Object? successMessage = freezed,
    Object? errorMessage = freezed,
    Object? recordError = freezed,
    Object? transferError = freezed,
    Object? statisticsError = freezed,
    Object? balanceError = freezed,
  }) {
    return _then(_self.copyWith(
      movements: null == movements
          ? _self.movements
          : movements // ignore: cast_nullable_to_non_nullable
              as List<StockMovement>,
      selectedMovement: freezed == selectedMovement
          ? _self.selectedMovement
          : selectedMovement // ignore: cast_nullable_to_non_nullable
              as StockMovement?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isRecording: null == isRecording
          ? _self.isRecording
          : isRecording // ignore: cast_nullable_to_non_nullable
              as bool,
      isTransferring: null == isTransferring
          ? _self.isTransferring
          : isTransferring // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingStatistics: null == isLoadingStatistics
          ? _self.isLoadingStatistics
          : isLoadingStatistics // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingBalance: null == isLoadingBalance
          ? _self.isLoadingBalance
          : isLoadingBalance // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      activeWatch: freezed == activeWatch
          ? _self.activeWatch
          : activeWatch // ignore: cast_nullable_to_non_nullable
              as StockMovementsWatchList?,
      totalMovements: null == totalMovements
          ? _self.totalMovements
          : totalMovements // ignore: cast_nullable_to_non_nullable
              as int,
      incomingCount: null == incomingCount
          ? _self.incomingCount
          : incomingCount // ignore: cast_nullable_to_non_nullable
              as int,
      outgoingCount: null == outgoingCount
          ? _self.outgoingCount
          : outgoingCount // ignore: cast_nullable_to_non_nullable
              as int,
      adjustmentCount: null == adjustmentCount
          ? _self.adjustmentCount
          : adjustmentCount // ignore: cast_nullable_to_non_nullable
              as int,
      transferCount: null == transferCount
          ? _self.transferCount
          : transferCount // ignore: cast_nullable_to_non_nullable
              as int,
      storeMovementCount: freezed == storeMovementCount
          ? _self.storeMovementCount
          : storeMovementCount // ignore: cast_nullable_to_non_nullable
              as int?,
      productMovementCount: freezed == productMovementCount
          ? _self.productMovementCount
          : productMovementCount // ignore: cast_nullable_to_non_nullable
              as int?,
      typeMovementCount: freezed == typeMovementCount
          ? _self.typeMovementCount
          : typeMovementCount // ignore: cast_nullable_to_non_nullable
              as int?,
      currentStock: freezed == currentStock
          ? _self.currentStock
          : currentStock // ignore: cast_nullable_to_non_nullable
              as double?,
      availableStock: freezed == availableStock
          ? _self.availableStock
          : availableStock // ignore: cast_nullable_to_non_nullable
              as double?,
      averageCost: freezed == averageCost
          ? _self.averageCost
          : averageCost // ignore: cast_nullable_to_non_nullable
              as double?,
      selectedStoreId: freezed == selectedStoreId
          ? _self.selectedStoreId
          : selectedStoreId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedProductId: freezed == selectedProductId
          ? _self.selectedProductId
          : selectedProductId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedMovementType: freezed == selectedMovementType
          ? _self.selectedMovementType
          : selectedMovementType // ignore: cast_nullable_to_non_nullable
              as String?,
      startDate: freezed == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      currentPage: null == currentPage
          ? _self.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _self.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
      hasMore: null == hasMore
          ? _self.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      lastCreatedMovementId: freezed == lastCreatedMovementId
          ? _self.lastCreatedMovementId
          : lastCreatedMovementId // ignore: cast_nullable_to_non_nullable
              as int?,
      operationSuccess: null == operationSuccess
          ? _self.operationSuccess
          : operationSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      recordError: freezed == recordError
          ? _self.recordError
          : recordError // ignore: cast_nullable_to_non_nullable
              as String?,
      transferError: freezed == transferError
          ? _self.transferError
          : transferError // ignore: cast_nullable_to_non_nullable
              as String?,
      statisticsError: freezed == statisticsError
          ? _self.statisticsError
          : statisticsError // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceError: freezed == balanceError
          ? _self.balanceError
          : balanceError // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [StockMovementsState].
extension StockMovementsStatePatterns on StockMovementsState {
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
    TResult Function(_StockMovementsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockMovementsState() when $default != null:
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
    TResult Function(_StockMovementsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockMovementsState():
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
    TResult? Function(_StockMovementsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockMovementsState() when $default != null:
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
            List<StockMovement> movements,
            StockMovement? selectedMovement,
            bool isLoading,
            bool isRecording,
            bool isTransferring,
            bool isLoadingStatistics,
            bool isLoadingBalance,
            bool isWatching,
            StockMovementsWatchList? activeWatch,
            int totalMovements,
            int incomingCount,
            int outgoingCount,
            int adjustmentCount,
            int transferCount,
            int? storeMovementCount,
            int? productMovementCount,
            int? typeMovementCount,
            double? currentStock,
            double? availableStock,
            double? averageCost,
            int? selectedStoreId,
            int? selectedProductId,
            String? selectedMovementType,
            DateTime? startDate,
            DateTime? endDate,
            int currentPage,
            int pageSize,
            bool hasMore,
            int? lastCreatedMovementId,
            bool operationSuccess,
            String? successMessage,
            String? errorMessage,
            String? recordError,
            String? transferError,
            String? statisticsError,
            String? balanceError)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockMovementsState() when $default != null:
        return $default(
            _that.movements,
            _that.selectedMovement,
            _that.isLoading,
            _that.isRecording,
            _that.isTransferring,
            _that.isLoadingStatistics,
            _that.isLoadingBalance,
            _that.isWatching,
            _that.activeWatch,
            _that.totalMovements,
            _that.incomingCount,
            _that.outgoingCount,
            _that.adjustmentCount,
            _that.transferCount,
            _that.storeMovementCount,
            _that.productMovementCount,
            _that.typeMovementCount,
            _that.currentStock,
            _that.availableStock,
            _that.averageCost,
            _that.selectedStoreId,
            _that.selectedProductId,
            _that.selectedMovementType,
            _that.startDate,
            _that.endDate,
            _that.currentPage,
            _that.pageSize,
            _that.hasMore,
            _that.lastCreatedMovementId,
            _that.operationSuccess,
            _that.successMessage,
            _that.errorMessage,
            _that.recordError,
            _that.transferError,
            _that.statisticsError,
            _that.balanceError);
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
            List<StockMovement> movements,
            StockMovement? selectedMovement,
            bool isLoading,
            bool isRecording,
            bool isTransferring,
            bool isLoadingStatistics,
            bool isLoadingBalance,
            bool isWatching,
            StockMovementsWatchList? activeWatch,
            int totalMovements,
            int incomingCount,
            int outgoingCount,
            int adjustmentCount,
            int transferCount,
            int? storeMovementCount,
            int? productMovementCount,
            int? typeMovementCount,
            double? currentStock,
            double? availableStock,
            double? averageCost,
            int? selectedStoreId,
            int? selectedProductId,
            String? selectedMovementType,
            DateTime? startDate,
            DateTime? endDate,
            int currentPage,
            int pageSize,
            bool hasMore,
            int? lastCreatedMovementId,
            bool operationSuccess,
            String? successMessage,
            String? errorMessage,
            String? recordError,
            String? transferError,
            String? statisticsError,
            String? balanceError)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockMovementsState():
        return $default(
            _that.movements,
            _that.selectedMovement,
            _that.isLoading,
            _that.isRecording,
            _that.isTransferring,
            _that.isLoadingStatistics,
            _that.isLoadingBalance,
            _that.isWatching,
            _that.activeWatch,
            _that.totalMovements,
            _that.incomingCount,
            _that.outgoingCount,
            _that.adjustmentCount,
            _that.transferCount,
            _that.storeMovementCount,
            _that.productMovementCount,
            _that.typeMovementCount,
            _that.currentStock,
            _that.availableStock,
            _that.averageCost,
            _that.selectedStoreId,
            _that.selectedProductId,
            _that.selectedMovementType,
            _that.startDate,
            _that.endDate,
            _that.currentPage,
            _that.pageSize,
            _that.hasMore,
            _that.lastCreatedMovementId,
            _that.operationSuccess,
            _that.successMessage,
            _that.errorMessage,
            _that.recordError,
            _that.transferError,
            _that.statisticsError,
            _that.balanceError);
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
            List<StockMovement> movements,
            StockMovement? selectedMovement,
            bool isLoading,
            bool isRecording,
            bool isTransferring,
            bool isLoadingStatistics,
            bool isLoadingBalance,
            bool isWatching,
            StockMovementsWatchList? activeWatch,
            int totalMovements,
            int incomingCount,
            int outgoingCount,
            int adjustmentCount,
            int transferCount,
            int? storeMovementCount,
            int? productMovementCount,
            int? typeMovementCount,
            double? currentStock,
            double? availableStock,
            double? averageCost,
            int? selectedStoreId,
            int? selectedProductId,
            String? selectedMovementType,
            DateTime? startDate,
            DateTime? endDate,
            int currentPage,
            int pageSize,
            bool hasMore,
            int? lastCreatedMovementId,
            bool operationSuccess,
            String? successMessage,
            String? errorMessage,
            String? recordError,
            String? transferError,
            String? statisticsError,
            String? balanceError)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockMovementsState() when $default != null:
        return $default(
            _that.movements,
            _that.selectedMovement,
            _that.isLoading,
            _that.isRecording,
            _that.isTransferring,
            _that.isLoadingStatistics,
            _that.isLoadingBalance,
            _that.isWatching,
            _that.activeWatch,
            _that.totalMovements,
            _that.incomingCount,
            _that.outgoingCount,
            _that.adjustmentCount,
            _that.transferCount,
            _that.storeMovementCount,
            _that.productMovementCount,
            _that.typeMovementCount,
            _that.currentStock,
            _that.availableStock,
            _that.averageCost,
            _that.selectedStoreId,
            _that.selectedProductId,
            _that.selectedMovementType,
            _that.startDate,
            _that.endDate,
            _that.currentPage,
            _that.pageSize,
            _that.hasMore,
            _that.lastCreatedMovementId,
            _that.operationSuccess,
            _that.successMessage,
            _that.errorMessage,
            _that.recordError,
            _that.transferError,
            _that.statisticsError,
            _that.balanceError);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StockMovementsState implements StockMovementsState {
  const _StockMovementsState(
      {final List<StockMovement> movements = const [],
      this.selectedMovement,
      this.isLoading = false,
      this.isRecording = false,
      this.isTransferring = false,
      this.isLoadingStatistics = false,
      this.isLoadingBalance = false,
      this.isWatching = false,
      this.activeWatch,
      this.totalMovements = 0,
      this.incomingCount = 0,
      this.outgoingCount = 0,
      this.adjustmentCount = 0,
      this.transferCount = 0,
      this.storeMovementCount,
      this.productMovementCount,
      this.typeMovementCount,
      this.currentStock,
      this.availableStock,
      this.averageCost,
      this.selectedStoreId,
      this.selectedProductId,
      this.selectedMovementType,
      this.startDate,
      this.endDate,
      this.currentPage = 0,
      this.pageSize = 20,
      this.hasMore = false,
      this.lastCreatedMovementId,
      this.operationSuccess = false,
      this.successMessage,
      this.errorMessage,
      this.recordError,
      this.transferError,
      this.statisticsError,
      this.balanceError})
      : _movements = movements;

// =====================================================
// Main Data
// =====================================================
  final List<StockMovement> _movements;
// =====================================================
// Main Data
// =====================================================
  @override
  @JsonKey()
  List<StockMovement> get movements {
    if (_movements is EqualUnmodifiableListView) return _movements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_movements);
  }

  @override
  final StockMovement? selectedMovement;
// =====================================================
// Loading States
// =====================================================
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isRecording;
  @override
  @JsonKey()
  final bool isTransferring;
  @override
  @JsonKey()
  final bool isLoadingStatistics;
  @override
  @JsonKey()
  final bool isLoadingBalance;
// =====================================================
// Watch
// =====================================================
  @override
  @JsonKey()
  final bool isWatching;
  @override
  final StockMovementsWatchList? activeWatch;
// =====================================================
// Statistics
// =====================================================
  @override
  @JsonKey()
  final int totalMovements;
  @override
  @JsonKey()
  final int incomingCount;
  @override
  @JsonKey()
  final int outgoingCount;
  @override
  @JsonKey()
  final int adjustmentCount;
  @override
  @JsonKey()
  final int transferCount;
// =====================================================
// Filter Counts
// =====================================================
  @override
  final int? storeMovementCount;
  @override
  final int? productMovementCount;
  @override
  final int? typeMovementCount;
// =====================================================
// Stock Balance
// =====================================================
  @override
  final double? currentStock;
  @override
  final double? availableStock;
  @override
  final double? averageCost;
// =====================================================
// Filters
// =====================================================
  @override
  final int? selectedStoreId;
  @override
  final int? selectedProductId;
  @override
  final String? selectedMovementType;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
// =====================================================
// Pagination
// =====================================================
  @override
  @JsonKey()
  final int currentPage;
  @override
  @JsonKey()
  final int pageSize;
  @override
  @JsonKey()
  final bool hasMore;
// =====================================================
// Operation Result
// =====================================================
  @override
  final int? lastCreatedMovementId;
  @override
  @JsonKey()
  final bool operationSuccess;
  @override
  final String? successMessage;
// =====================================================
// Errors
// =====================================================
  @override
  final String? errorMessage;
  @override
  final String? recordError;
  @override
  final String? transferError;
  @override
  final String? statisticsError;
  @override
  final String? balanceError;

  /// Create a copy of StockMovementsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockMovementsStateCopyWith<_StockMovementsState> get copyWith =>
      __$StockMovementsStateCopyWithImpl<_StockMovementsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockMovementsState &&
            const DeepCollectionEquality()
                .equals(other._movements, _movements) &&
            (identical(other.selectedMovement, selectedMovement) ||
                other.selectedMovement == selectedMovement) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isRecording, isRecording) ||
                other.isRecording == isRecording) &&
            (identical(other.isTransferring, isTransferring) ||
                other.isTransferring == isTransferring) &&
            (identical(other.isLoadingStatistics, isLoadingStatistics) ||
                other.isLoadingStatistics == isLoadingStatistics) &&
            (identical(other.isLoadingBalance, isLoadingBalance) ||
                other.isLoadingBalance == isLoadingBalance) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.activeWatch, activeWatch) ||
                other.activeWatch == activeWatch) &&
            (identical(other.totalMovements, totalMovements) ||
                other.totalMovements == totalMovements) &&
            (identical(other.incomingCount, incomingCount) ||
                other.incomingCount == incomingCount) &&
            (identical(other.outgoingCount, outgoingCount) ||
                other.outgoingCount == outgoingCount) &&
            (identical(other.adjustmentCount, adjustmentCount) ||
                other.adjustmentCount == adjustmentCount) &&
            (identical(other.transferCount, transferCount) ||
                other.transferCount == transferCount) &&
            (identical(other.storeMovementCount, storeMovementCount) ||
                other.storeMovementCount == storeMovementCount) &&
            (identical(other.productMovementCount, productMovementCount) ||
                other.productMovementCount == productMovementCount) &&
            (identical(other.typeMovementCount, typeMovementCount) ||
                other.typeMovementCount == typeMovementCount) &&
            (identical(other.currentStock, currentStock) ||
                other.currentStock == currentStock) &&
            (identical(other.availableStock, availableStock) ||
                other.availableStock == availableStock) &&
            (identical(other.averageCost, averageCost) ||
                other.averageCost == averageCost) &&
            (identical(other.selectedStoreId, selectedStoreId) ||
                other.selectedStoreId == selectedStoreId) &&
            (identical(other.selectedProductId, selectedProductId) ||
                other.selectedProductId == selectedProductId) &&
            (identical(other.selectedMovementType, selectedMovementType) ||
                other.selectedMovementType == selectedMovementType) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.lastCreatedMovementId, lastCreatedMovementId) ||
                other.lastCreatedMovementId == lastCreatedMovementId) &&
            (identical(other.operationSuccess, operationSuccess) ||
                other.operationSuccess == operationSuccess) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.recordError, recordError) ||
                other.recordError == recordError) &&
            (identical(other.transferError, transferError) ||
                other.transferError == transferError) &&
            (identical(other.statisticsError, statisticsError) ||
                other.statisticsError == statisticsError) &&
            (identical(other.balanceError, balanceError) ||
                other.balanceError == balanceError));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        const DeepCollectionEquality().hash(_movements),
        selectedMovement,
        isLoading,
        isRecording,
        isTransferring,
        isLoadingStatistics,
        isLoadingBalance,
        isWatching,
        activeWatch,
        totalMovements,
        incomingCount,
        outgoingCount,
        adjustmentCount,
        transferCount,
        storeMovementCount,
        productMovementCount,
        typeMovementCount,
        currentStock,
        availableStock,
        averageCost,
        selectedStoreId,
        selectedProductId,
        selectedMovementType,
        startDate,
        endDate,
        currentPage,
        pageSize,
        hasMore,
        lastCreatedMovementId,
        operationSuccess,
        successMessage,
        errorMessage,
        recordError,
        transferError,
        statisticsError,
        balanceError
      ]);

  @override
  String toString() {
    return 'StockMovementsState(movements: $movements, selectedMovement: $selectedMovement, isLoading: $isLoading, isRecording: $isRecording, isTransferring: $isTransferring, isLoadingStatistics: $isLoadingStatistics, isLoadingBalance: $isLoadingBalance, isWatching: $isWatching, activeWatch: $activeWatch, totalMovements: $totalMovements, incomingCount: $incomingCount, outgoingCount: $outgoingCount, adjustmentCount: $adjustmentCount, transferCount: $transferCount, storeMovementCount: $storeMovementCount, productMovementCount: $productMovementCount, typeMovementCount: $typeMovementCount, currentStock: $currentStock, availableStock: $availableStock, averageCost: $averageCost, selectedStoreId: $selectedStoreId, selectedProductId: $selectedProductId, selectedMovementType: $selectedMovementType, startDate: $startDate, endDate: $endDate, currentPage: $currentPage, pageSize: $pageSize, hasMore: $hasMore, lastCreatedMovementId: $lastCreatedMovementId, operationSuccess: $operationSuccess, successMessage: $successMessage, errorMessage: $errorMessage, recordError: $recordError, transferError: $transferError, statisticsError: $statisticsError, balanceError: $balanceError)';
  }
}

/// @nodoc
abstract mixin class _$StockMovementsStateCopyWith<$Res>
    implements $StockMovementsStateCopyWith<$Res> {
  factory _$StockMovementsStateCopyWith(_StockMovementsState value,
          $Res Function(_StockMovementsState) _then) =
      __$StockMovementsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<StockMovement> movements,
      StockMovement? selectedMovement,
      bool isLoading,
      bool isRecording,
      bool isTransferring,
      bool isLoadingStatistics,
      bool isLoadingBalance,
      bool isWatching,
      StockMovementsWatchList? activeWatch,
      int totalMovements,
      int incomingCount,
      int outgoingCount,
      int adjustmentCount,
      int transferCount,
      int? storeMovementCount,
      int? productMovementCount,
      int? typeMovementCount,
      double? currentStock,
      double? availableStock,
      double? averageCost,
      int? selectedStoreId,
      int? selectedProductId,
      String? selectedMovementType,
      DateTime? startDate,
      DateTime? endDate,
      int currentPage,
      int pageSize,
      bool hasMore,
      int? lastCreatedMovementId,
      bool operationSuccess,
      String? successMessage,
      String? errorMessage,
      String? recordError,
      String? transferError,
      String? statisticsError,
      String? balanceError});
}

/// @nodoc
class __$StockMovementsStateCopyWithImpl<$Res>
    implements _$StockMovementsStateCopyWith<$Res> {
  __$StockMovementsStateCopyWithImpl(this._self, this._then);

  final _StockMovementsState _self;
  final $Res Function(_StockMovementsState) _then;

  /// Create a copy of StockMovementsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? movements = null,
    Object? selectedMovement = freezed,
    Object? isLoading = null,
    Object? isRecording = null,
    Object? isTransferring = null,
    Object? isLoadingStatistics = null,
    Object? isLoadingBalance = null,
    Object? isWatching = null,
    Object? activeWatch = freezed,
    Object? totalMovements = null,
    Object? incomingCount = null,
    Object? outgoingCount = null,
    Object? adjustmentCount = null,
    Object? transferCount = null,
    Object? storeMovementCount = freezed,
    Object? productMovementCount = freezed,
    Object? typeMovementCount = freezed,
    Object? currentStock = freezed,
    Object? availableStock = freezed,
    Object? averageCost = freezed,
    Object? selectedStoreId = freezed,
    Object? selectedProductId = freezed,
    Object? selectedMovementType = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? currentPage = null,
    Object? pageSize = null,
    Object? hasMore = null,
    Object? lastCreatedMovementId = freezed,
    Object? operationSuccess = null,
    Object? successMessage = freezed,
    Object? errorMessage = freezed,
    Object? recordError = freezed,
    Object? transferError = freezed,
    Object? statisticsError = freezed,
    Object? balanceError = freezed,
  }) {
    return _then(_StockMovementsState(
      movements: null == movements
          ? _self._movements
          : movements // ignore: cast_nullable_to_non_nullable
              as List<StockMovement>,
      selectedMovement: freezed == selectedMovement
          ? _self.selectedMovement
          : selectedMovement // ignore: cast_nullable_to_non_nullable
              as StockMovement?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isRecording: null == isRecording
          ? _self.isRecording
          : isRecording // ignore: cast_nullable_to_non_nullable
              as bool,
      isTransferring: null == isTransferring
          ? _self.isTransferring
          : isTransferring // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingStatistics: null == isLoadingStatistics
          ? _self.isLoadingStatistics
          : isLoadingStatistics // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingBalance: null == isLoadingBalance
          ? _self.isLoadingBalance
          : isLoadingBalance // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      activeWatch: freezed == activeWatch
          ? _self.activeWatch
          : activeWatch // ignore: cast_nullable_to_non_nullable
              as StockMovementsWatchList?,
      totalMovements: null == totalMovements
          ? _self.totalMovements
          : totalMovements // ignore: cast_nullable_to_non_nullable
              as int,
      incomingCount: null == incomingCount
          ? _self.incomingCount
          : incomingCount // ignore: cast_nullable_to_non_nullable
              as int,
      outgoingCount: null == outgoingCount
          ? _self.outgoingCount
          : outgoingCount // ignore: cast_nullable_to_non_nullable
              as int,
      adjustmentCount: null == adjustmentCount
          ? _self.adjustmentCount
          : adjustmentCount // ignore: cast_nullable_to_non_nullable
              as int,
      transferCount: null == transferCount
          ? _self.transferCount
          : transferCount // ignore: cast_nullable_to_non_nullable
              as int,
      storeMovementCount: freezed == storeMovementCount
          ? _self.storeMovementCount
          : storeMovementCount // ignore: cast_nullable_to_non_nullable
              as int?,
      productMovementCount: freezed == productMovementCount
          ? _self.productMovementCount
          : productMovementCount // ignore: cast_nullable_to_non_nullable
              as int?,
      typeMovementCount: freezed == typeMovementCount
          ? _self.typeMovementCount
          : typeMovementCount // ignore: cast_nullable_to_non_nullable
              as int?,
      currentStock: freezed == currentStock
          ? _self.currentStock
          : currentStock // ignore: cast_nullable_to_non_nullable
              as double?,
      availableStock: freezed == availableStock
          ? _self.availableStock
          : availableStock // ignore: cast_nullable_to_non_nullable
              as double?,
      averageCost: freezed == averageCost
          ? _self.averageCost
          : averageCost // ignore: cast_nullable_to_non_nullable
              as double?,
      selectedStoreId: freezed == selectedStoreId
          ? _self.selectedStoreId
          : selectedStoreId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedProductId: freezed == selectedProductId
          ? _self.selectedProductId
          : selectedProductId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedMovementType: freezed == selectedMovementType
          ? _self.selectedMovementType
          : selectedMovementType // ignore: cast_nullable_to_non_nullable
              as String?,
      startDate: freezed == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      currentPage: null == currentPage
          ? _self.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _self.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
      hasMore: null == hasMore
          ? _self.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      lastCreatedMovementId: freezed == lastCreatedMovementId
          ? _self.lastCreatedMovementId
          : lastCreatedMovementId // ignore: cast_nullable_to_non_nullable
              as int?,
      operationSuccess: null == operationSuccess
          ? _self.operationSuccess
          : operationSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      recordError: freezed == recordError
          ? _self.recordError
          : recordError // ignore: cast_nullable_to_non_nullable
              as String?,
      transferError: freezed == transferError
          ? _self.transferError
          : transferError // ignore: cast_nullable_to_non_nullable
              as String?,
      statisticsError: freezed == statisticsError
          ? _self.statisticsError
          : statisticsError // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceError: freezed == balanceError
          ? _self.balanceError
          : balanceError // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
