// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_stocks_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductStocksState {
// Data
  List<ProductStock> get stocks;
  ProductStock? get selectedStock;
  ProductStock? get productStock;
  List<ProductStock> get lowStocks;
  List<ProductStock> get outOfStock; // Statistics
  int get totalProducts;
  int get lowStockCount;
  int get outOfStockCount; // Loading
  bool get isLoading;
  bool get isSaving;
  bool get isLoadingStatistics; // Streams
  bool get isWatching; // Operation Status
  bool get isSuccess; // Errors
  String? get errorMessage;
  String? get successMessage; // Filter
  int? get currentStoreId;
  int? get currentProductId;
  bool get activeOnly;

  /// Create a copy of ProductStocksState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductStocksStateCopyWith<ProductStocksState> get copyWith =>
      _$ProductStocksStateCopyWithImpl<ProductStocksState>(
          this as ProductStocksState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductStocksState &&
            const DeepCollectionEquality().equals(other.stocks, stocks) &&
            (identical(other.selectedStock, selectedStock) ||
                other.selectedStock == selectedStock) &&
            (identical(other.productStock, productStock) ||
                other.productStock == productStock) &&
            const DeepCollectionEquality().equals(other.lowStocks, lowStocks) &&
            const DeepCollectionEquality()
                .equals(other.outOfStock, outOfStock) &&
            (identical(other.totalProducts, totalProducts) ||
                other.totalProducts == totalProducts) &&
            (identical(other.lowStockCount, lowStockCount) ||
                other.lowStockCount == lowStockCount) &&
            (identical(other.outOfStockCount, outOfStockCount) ||
                other.outOfStockCount == outOfStockCount) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isLoadingStatistics, isLoadingStatistics) ||
                other.isLoadingStatistics == isLoadingStatistics) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.currentStoreId, currentStoreId) ||
                other.currentStoreId == currentStoreId) &&
            (identical(other.currentProductId, currentProductId) ||
                other.currentProductId == currentProductId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(stocks),
      selectedStock,
      productStock,
      const DeepCollectionEquality().hash(lowStocks),
      const DeepCollectionEquality().hash(outOfStock),
      totalProducts,
      lowStockCount,
      outOfStockCount,
      isLoading,
      isSaving,
      isLoadingStatistics,
      isWatching,
      isSuccess,
      errorMessage,
      successMessage,
      currentStoreId,
      currentProductId,
      activeOnly);

  @override
  String toString() {
    return 'ProductStocksState(stocks: $stocks, selectedStock: $selectedStock, productStock: $productStock, lowStocks: $lowStocks, outOfStock: $outOfStock, totalProducts: $totalProducts, lowStockCount: $lowStockCount, outOfStockCount: $outOfStockCount, isLoading: $isLoading, isSaving: $isSaving, isLoadingStatistics: $isLoadingStatistics, isWatching: $isWatching, isSuccess: $isSuccess, errorMessage: $errorMessage, successMessage: $successMessage, currentStoreId: $currentStoreId, currentProductId: $currentProductId, activeOnly: $activeOnly)';
  }
}

/// @nodoc
abstract mixin class $ProductStocksStateCopyWith<$Res> {
  factory $ProductStocksStateCopyWith(
          ProductStocksState value, $Res Function(ProductStocksState) _then) =
      _$ProductStocksStateCopyWithImpl;
  @useResult
  $Res call(
      {List<ProductStock> stocks,
      ProductStock? selectedStock,
      ProductStock? productStock,
      List<ProductStock> lowStocks,
      List<ProductStock> outOfStock,
      int totalProducts,
      int lowStockCount,
      int outOfStockCount,
      bool isLoading,
      bool isSaving,
      bool isLoadingStatistics,
      bool isWatching,
      bool isSuccess,
      String? errorMessage,
      String? successMessage,
      int? currentStoreId,
      int? currentProductId,
      bool activeOnly});
}

/// @nodoc
class _$ProductStocksStateCopyWithImpl<$Res>
    implements $ProductStocksStateCopyWith<$Res> {
  _$ProductStocksStateCopyWithImpl(this._self, this._then);

  final ProductStocksState _self;
  final $Res Function(ProductStocksState) _then;

  /// Create a copy of ProductStocksState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stocks = null,
    Object? selectedStock = freezed,
    Object? productStock = freezed,
    Object? lowStocks = null,
    Object? outOfStock = null,
    Object? totalProducts = null,
    Object? lowStockCount = null,
    Object? outOfStockCount = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isLoadingStatistics = null,
    Object? isWatching = null,
    Object? isSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? currentStoreId = freezed,
    Object? currentProductId = freezed,
    Object? activeOnly = null,
  }) {
    return _then(_self.copyWith(
      stocks: null == stocks
          ? _self.stocks
          : stocks // ignore: cast_nullable_to_non_nullable
              as List<ProductStock>,
      selectedStock: freezed == selectedStock
          ? _self.selectedStock
          : selectedStock // ignore: cast_nullable_to_non_nullable
              as ProductStock?,
      productStock: freezed == productStock
          ? _self.productStock
          : productStock // ignore: cast_nullable_to_non_nullable
              as ProductStock?,
      lowStocks: null == lowStocks
          ? _self.lowStocks
          : lowStocks // ignore: cast_nullable_to_non_nullable
              as List<ProductStock>,
      outOfStock: null == outOfStock
          ? _self.outOfStock
          : outOfStock // ignore: cast_nullable_to_non_nullable
              as List<ProductStock>,
      totalProducts: null == totalProducts
          ? _self.totalProducts
          : totalProducts // ignore: cast_nullable_to_non_nullable
              as int,
      lowStockCount: null == lowStockCount
          ? _self.lowStockCount
          : lowStockCount // ignore: cast_nullable_to_non_nullable
              as int,
      outOfStockCount: null == outOfStockCount
          ? _self.outOfStockCount
          : outOfStockCount // ignore: cast_nullable_to_non_nullable
              as int,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingStatistics: null == isLoadingStatistics
          ? _self.isLoadingStatistics
          : isLoadingStatistics // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      currentStoreId: freezed == currentStoreId
          ? _self.currentStoreId
          : currentStoreId // ignore: cast_nullable_to_non_nullable
              as int?,
      currentProductId: freezed == currentProductId
          ? _self.currentProductId
          : currentProductId // ignore: cast_nullable_to_non_nullable
              as int?,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProductStocksState].
extension ProductStocksStatePatterns on ProductStocksState {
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
    TResult Function(_ProductStocksState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductStocksState() when $default != null:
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
    TResult Function(_ProductStocksState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductStocksState():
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
    TResult? Function(_ProductStocksState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductStocksState() when $default != null:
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
            List<ProductStock> stocks,
            ProductStock? selectedStock,
            ProductStock? productStock,
            List<ProductStock> lowStocks,
            List<ProductStock> outOfStock,
            int totalProducts,
            int lowStockCount,
            int outOfStockCount,
            bool isLoading,
            bool isSaving,
            bool isLoadingStatistics,
            bool isWatching,
            bool isSuccess,
            String? errorMessage,
            String? successMessage,
            int? currentStoreId,
            int? currentProductId,
            bool activeOnly)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductStocksState() when $default != null:
        return $default(
            _that.stocks,
            _that.selectedStock,
            _that.productStock,
            _that.lowStocks,
            _that.outOfStock,
            _that.totalProducts,
            _that.lowStockCount,
            _that.outOfStockCount,
            _that.isLoading,
            _that.isSaving,
            _that.isLoadingStatistics,
            _that.isWatching,
            _that.isSuccess,
            _that.errorMessage,
            _that.successMessage,
            _that.currentStoreId,
            _that.currentProductId,
            _that.activeOnly);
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
            List<ProductStock> stocks,
            ProductStock? selectedStock,
            ProductStock? productStock,
            List<ProductStock> lowStocks,
            List<ProductStock> outOfStock,
            int totalProducts,
            int lowStockCount,
            int outOfStockCount,
            bool isLoading,
            bool isSaving,
            bool isLoadingStatistics,
            bool isWatching,
            bool isSuccess,
            String? errorMessage,
            String? successMessage,
            int? currentStoreId,
            int? currentProductId,
            bool activeOnly)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductStocksState():
        return $default(
            _that.stocks,
            _that.selectedStock,
            _that.productStock,
            _that.lowStocks,
            _that.outOfStock,
            _that.totalProducts,
            _that.lowStockCount,
            _that.outOfStockCount,
            _that.isLoading,
            _that.isSaving,
            _that.isLoadingStatistics,
            _that.isWatching,
            _that.isSuccess,
            _that.errorMessage,
            _that.successMessage,
            _that.currentStoreId,
            _that.currentProductId,
            _that.activeOnly);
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
            List<ProductStock> stocks,
            ProductStock? selectedStock,
            ProductStock? productStock,
            List<ProductStock> lowStocks,
            List<ProductStock> outOfStock,
            int totalProducts,
            int lowStockCount,
            int outOfStockCount,
            bool isLoading,
            bool isSaving,
            bool isLoadingStatistics,
            bool isWatching,
            bool isSuccess,
            String? errorMessage,
            String? successMessage,
            int? currentStoreId,
            int? currentProductId,
            bool activeOnly)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductStocksState() when $default != null:
        return $default(
            _that.stocks,
            _that.selectedStock,
            _that.productStock,
            _that.lowStocks,
            _that.outOfStock,
            _that.totalProducts,
            _that.lowStockCount,
            _that.outOfStockCount,
            _that.isLoading,
            _that.isSaving,
            _that.isLoadingStatistics,
            _that.isWatching,
            _that.isSuccess,
            _that.errorMessage,
            _that.successMessage,
            _that.currentStoreId,
            _that.currentProductId,
            _that.activeOnly);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProductStocksState implements ProductStocksState {
  const _ProductStocksState(
      {final List<ProductStock> stocks = const [],
      this.selectedStock,
      this.productStock,
      final List<ProductStock> lowStocks = const [],
      final List<ProductStock> outOfStock = const [],
      this.totalProducts = 0,
      this.lowStockCount = 0,
      this.outOfStockCount = 0,
      this.isLoading = false,
      this.isSaving = false,
      this.isLoadingStatistics = false,
      this.isWatching = false,
      this.isSuccess = false,
      this.errorMessage,
      this.successMessage,
      this.currentStoreId,
      this.currentProductId,
      this.activeOnly = false})
      : _stocks = stocks,
        _lowStocks = lowStocks,
        _outOfStock = outOfStock;

// Data
  final List<ProductStock> _stocks;
// Data
  @override
  @JsonKey()
  List<ProductStock> get stocks {
    if (_stocks is EqualUnmodifiableListView) return _stocks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stocks);
  }

  @override
  final ProductStock? selectedStock;
  @override
  final ProductStock? productStock;
  final List<ProductStock> _lowStocks;
  @override
  @JsonKey()
  List<ProductStock> get lowStocks {
    if (_lowStocks is EqualUnmodifiableListView) return _lowStocks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lowStocks);
  }

  final List<ProductStock> _outOfStock;
  @override
  @JsonKey()
  List<ProductStock> get outOfStock {
    if (_outOfStock is EqualUnmodifiableListView) return _outOfStock;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_outOfStock);
  }

// Statistics
  @override
  @JsonKey()
  final int totalProducts;
  @override
  @JsonKey()
  final int lowStockCount;
  @override
  @JsonKey()
  final int outOfStockCount;
// Loading
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSaving;
  @override
  @JsonKey()
  final bool isLoadingStatistics;
// Streams
  @override
  @JsonKey()
  final bool isWatching;
// Operation Status
  @override
  @JsonKey()
  final bool isSuccess;
// Errors
  @override
  final String? errorMessage;
  @override
  final String? successMessage;
// Filter
  @override
  final int? currentStoreId;
  @override
  final int? currentProductId;
  @override
  @JsonKey()
  final bool activeOnly;

  /// Create a copy of ProductStocksState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProductStocksStateCopyWith<_ProductStocksState> get copyWith =>
      __$ProductStocksStateCopyWithImpl<_ProductStocksState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProductStocksState &&
            const DeepCollectionEquality().equals(other._stocks, _stocks) &&
            (identical(other.selectedStock, selectedStock) ||
                other.selectedStock == selectedStock) &&
            (identical(other.productStock, productStock) ||
                other.productStock == productStock) &&
            const DeepCollectionEquality()
                .equals(other._lowStocks, _lowStocks) &&
            const DeepCollectionEquality()
                .equals(other._outOfStock, _outOfStock) &&
            (identical(other.totalProducts, totalProducts) ||
                other.totalProducts == totalProducts) &&
            (identical(other.lowStockCount, lowStockCount) ||
                other.lowStockCount == lowStockCount) &&
            (identical(other.outOfStockCount, outOfStockCount) ||
                other.outOfStockCount == outOfStockCount) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isLoadingStatistics, isLoadingStatistics) ||
                other.isLoadingStatistics == isLoadingStatistics) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.currentStoreId, currentStoreId) ||
                other.currentStoreId == currentStoreId) &&
            (identical(other.currentProductId, currentProductId) ||
                other.currentProductId == currentProductId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_stocks),
      selectedStock,
      productStock,
      const DeepCollectionEquality().hash(_lowStocks),
      const DeepCollectionEquality().hash(_outOfStock),
      totalProducts,
      lowStockCount,
      outOfStockCount,
      isLoading,
      isSaving,
      isLoadingStatistics,
      isWatching,
      isSuccess,
      errorMessage,
      successMessage,
      currentStoreId,
      currentProductId,
      activeOnly);

  @override
  String toString() {
    return 'ProductStocksState(stocks: $stocks, selectedStock: $selectedStock, productStock: $productStock, lowStocks: $lowStocks, outOfStock: $outOfStock, totalProducts: $totalProducts, lowStockCount: $lowStockCount, outOfStockCount: $outOfStockCount, isLoading: $isLoading, isSaving: $isSaving, isLoadingStatistics: $isLoadingStatistics, isWatching: $isWatching, isSuccess: $isSuccess, errorMessage: $errorMessage, successMessage: $successMessage, currentStoreId: $currentStoreId, currentProductId: $currentProductId, activeOnly: $activeOnly)';
  }
}

/// @nodoc
abstract mixin class _$ProductStocksStateCopyWith<$Res>
    implements $ProductStocksStateCopyWith<$Res> {
  factory _$ProductStocksStateCopyWith(
          _ProductStocksState value, $Res Function(_ProductStocksState) _then) =
      __$ProductStocksStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<ProductStock> stocks,
      ProductStock? selectedStock,
      ProductStock? productStock,
      List<ProductStock> lowStocks,
      List<ProductStock> outOfStock,
      int totalProducts,
      int lowStockCount,
      int outOfStockCount,
      bool isLoading,
      bool isSaving,
      bool isLoadingStatistics,
      bool isWatching,
      bool isSuccess,
      String? errorMessage,
      String? successMessage,
      int? currentStoreId,
      int? currentProductId,
      bool activeOnly});
}

/// @nodoc
class __$ProductStocksStateCopyWithImpl<$Res>
    implements _$ProductStocksStateCopyWith<$Res> {
  __$ProductStocksStateCopyWithImpl(this._self, this._then);

  final _ProductStocksState _self;
  final $Res Function(_ProductStocksState) _then;

  /// Create a copy of ProductStocksState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? stocks = null,
    Object? selectedStock = freezed,
    Object? productStock = freezed,
    Object? lowStocks = null,
    Object? outOfStock = null,
    Object? totalProducts = null,
    Object? lowStockCount = null,
    Object? outOfStockCount = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isLoadingStatistics = null,
    Object? isWatching = null,
    Object? isSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? currentStoreId = freezed,
    Object? currentProductId = freezed,
    Object? activeOnly = null,
  }) {
    return _then(_ProductStocksState(
      stocks: null == stocks
          ? _self._stocks
          : stocks // ignore: cast_nullable_to_non_nullable
              as List<ProductStock>,
      selectedStock: freezed == selectedStock
          ? _self.selectedStock
          : selectedStock // ignore: cast_nullable_to_non_nullable
              as ProductStock?,
      productStock: freezed == productStock
          ? _self.productStock
          : productStock // ignore: cast_nullable_to_non_nullable
              as ProductStock?,
      lowStocks: null == lowStocks
          ? _self._lowStocks
          : lowStocks // ignore: cast_nullable_to_non_nullable
              as List<ProductStock>,
      outOfStock: null == outOfStock
          ? _self._outOfStock
          : outOfStock // ignore: cast_nullable_to_non_nullable
              as List<ProductStock>,
      totalProducts: null == totalProducts
          ? _self.totalProducts
          : totalProducts // ignore: cast_nullable_to_non_nullable
              as int,
      lowStockCount: null == lowStockCount
          ? _self.lowStockCount
          : lowStockCount // ignore: cast_nullable_to_non_nullable
              as int,
      outOfStockCount: null == outOfStockCount
          ? _self.outOfStockCount
          : outOfStockCount // ignore: cast_nullable_to_non_nullable
              as int,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingStatistics: null == isLoadingStatistics
          ? _self.isLoadingStatistics
          : isLoadingStatistics // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      currentStoreId: freezed == currentStoreId
          ? _self.currentStoreId
          : currentStoreId // ignore: cast_nullable_to_non_nullable
              as int?,
      currentProductId: freezed == currentProductId
          ? _self.currentProductId
          : currentProductId // ignore: cast_nullable_to_non_nullable
              as int?,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
