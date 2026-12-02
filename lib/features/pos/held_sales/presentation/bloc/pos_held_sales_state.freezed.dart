// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_held_sales_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosHeldSalesState {
// Main data
  List<PosHeldSale> get sales; // Selected sale
  PosHeldSale? get selectedSale; // Sale details
  PosHeldSaleDetails? get details; // Sale items
  List<PosHeldSaleItem> get items; // Filters
  int? get terminalId;
  int? get registerId;
  int? get cashierId;
  String get status; // Loading
  bool get isLoading;
  bool get isActionLoading;
  bool get isItemsLoading; // Streams
  bool get isWatching; // Operation results
  int? get createdSaleId;
  PosHeldSale? get resumedSale; // Messages
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of PosHeldSalesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PosHeldSalesStateCopyWith<PosHeldSalesState> get copyWith =>
      _$PosHeldSalesStateCopyWithImpl<PosHeldSalesState>(
          this as PosHeldSalesState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PosHeldSalesState &&
            const DeepCollectionEquality().equals(other.sales, sales) &&
            (identical(other.selectedSale, selectedSale) ||
                other.selectedSale == selectedSale) &&
            (identical(other.details, details) || other.details == details) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isActionLoading, isActionLoading) ||
                other.isActionLoading == isActionLoading) &&
            (identical(other.isItemsLoading, isItemsLoading) ||
                other.isItemsLoading == isItemsLoading) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.createdSaleId, createdSaleId) ||
                other.createdSaleId == createdSaleId) &&
            (identical(other.resumedSale, resumedSale) ||
                other.resumedSale == resumedSale) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(sales),
      selectedSale,
      details,
      const DeepCollectionEquality().hash(items),
      terminalId,
      registerId,
      cashierId,
      status,
      isLoading,
      isActionLoading,
      isItemsLoading,
      isWatching,
      createdSaleId,
      resumedSale,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PosHeldSalesState(sales: $sales, selectedSale: $selectedSale, details: $details, items: $items, terminalId: $terminalId, registerId: $registerId, cashierId: $cashierId, status: $status, isLoading: $isLoading, isActionLoading: $isActionLoading, isItemsLoading: $isItemsLoading, isWatching: $isWatching, createdSaleId: $createdSaleId, resumedSale: $resumedSale, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $PosHeldSalesStateCopyWith<$Res> {
  factory $PosHeldSalesStateCopyWith(
          PosHeldSalesState value, $Res Function(PosHeldSalesState) _then) =
      _$PosHeldSalesStateCopyWithImpl;
  @useResult
  $Res call(
      {List<PosHeldSale> sales,
      PosHeldSale? selectedSale,
      PosHeldSaleDetails? details,
      List<PosHeldSaleItem> items,
      int? terminalId,
      int? registerId,
      int? cashierId,
      String status,
      bool isLoading,
      bool isActionLoading,
      bool isItemsLoading,
      bool isWatching,
      int? createdSaleId,
      PosHeldSale? resumedSale,
      String? errorMessage,
      String? successMessage});

  $PosHeldSaleCopyWith<$Res>? get selectedSale;
  $PosHeldSaleDetailsCopyWith<$Res>? get details;
  $PosHeldSaleCopyWith<$Res>? get resumedSale;
}

/// @nodoc
class _$PosHeldSalesStateCopyWithImpl<$Res>
    implements $PosHeldSalesStateCopyWith<$Res> {
  _$PosHeldSalesStateCopyWithImpl(this._self, this._then);

  final PosHeldSalesState _self;
  final $Res Function(PosHeldSalesState) _then;

  /// Create a copy of PosHeldSalesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sales = null,
    Object? selectedSale = freezed,
    Object? details = freezed,
    Object? items = null,
    Object? terminalId = freezed,
    Object? registerId = freezed,
    Object? cashierId = freezed,
    Object? status = null,
    Object? isLoading = null,
    Object? isActionLoading = null,
    Object? isItemsLoading = null,
    Object? isWatching = null,
    Object? createdSaleId = freezed,
    Object? resumedSale = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      sales: null == sales
          ? _self.sales
          : sales // ignore: cast_nullable_to_non_nullable
              as List<PosHeldSale>,
      selectedSale: freezed == selectedSale
          ? _self.selectedSale
          : selectedSale // ignore: cast_nullable_to_non_nullable
              as PosHeldSale?,
      details: freezed == details
          ? _self.details
          : details // ignore: cast_nullable_to_non_nullable
              as PosHeldSaleDetails?,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PosHeldSaleItem>,
      terminalId: freezed == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int?,
      registerId: freezed == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int?,
      cashierId: freezed == cashierId
          ? _self.cashierId
          : cashierId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isActionLoading: null == isActionLoading
          ? _self.isActionLoading
          : isActionLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isItemsLoading: null == isItemsLoading
          ? _self.isItemsLoading
          : isItemsLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      createdSaleId: freezed == createdSaleId
          ? _self.createdSaleId
          : createdSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      resumedSale: freezed == resumedSale
          ? _self.resumedSale
          : resumedSale // ignore: cast_nullable_to_non_nullable
              as PosHeldSale?,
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

  /// Create a copy of PosHeldSalesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleCopyWith<$Res>? get selectedSale {
    if (_self.selectedSale == null) {
      return null;
    }

    return $PosHeldSaleCopyWith<$Res>(_self.selectedSale!, (value) {
      return _then(_self.copyWith(selectedSale: value));
    });
  }

  /// Create a copy of PosHeldSalesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleDetailsCopyWith<$Res>? get details {
    if (_self.details == null) {
      return null;
    }

    return $PosHeldSaleDetailsCopyWith<$Res>(_self.details!, (value) {
      return _then(_self.copyWith(details: value));
    });
  }

  /// Create a copy of PosHeldSalesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleCopyWith<$Res>? get resumedSale {
    if (_self.resumedSale == null) {
      return null;
    }

    return $PosHeldSaleCopyWith<$Res>(_self.resumedSale!, (value) {
      return _then(_self.copyWith(resumedSale: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PosHeldSalesState].
extension PosHeldSalesStatePatterns on PosHeldSalesState {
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
    TResult Function(_PosHeldSalesState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosHeldSalesState() when $default != null:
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
    TResult Function(_PosHeldSalesState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSalesState():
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
    TResult? Function(_PosHeldSalesState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSalesState() when $default != null:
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
            List<PosHeldSale> sales,
            PosHeldSale? selectedSale,
            PosHeldSaleDetails? details,
            List<PosHeldSaleItem> items,
            int? terminalId,
            int? registerId,
            int? cashierId,
            String status,
            bool isLoading,
            bool isActionLoading,
            bool isItemsLoading,
            bool isWatching,
            int? createdSaleId,
            PosHeldSale? resumedSale,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosHeldSalesState() when $default != null:
        return $default(
            _that.sales,
            _that.selectedSale,
            _that.details,
            _that.items,
            _that.terminalId,
            _that.registerId,
            _that.cashierId,
            _that.status,
            _that.isLoading,
            _that.isActionLoading,
            _that.isItemsLoading,
            _that.isWatching,
            _that.createdSaleId,
            _that.resumedSale,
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
            List<PosHeldSale> sales,
            PosHeldSale? selectedSale,
            PosHeldSaleDetails? details,
            List<PosHeldSaleItem> items,
            int? terminalId,
            int? registerId,
            int? cashierId,
            String status,
            bool isLoading,
            bool isActionLoading,
            bool isItemsLoading,
            bool isWatching,
            int? createdSaleId,
            PosHeldSale? resumedSale,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSalesState():
        return $default(
            _that.sales,
            _that.selectedSale,
            _that.details,
            _that.items,
            _that.terminalId,
            _that.registerId,
            _that.cashierId,
            _that.status,
            _that.isLoading,
            _that.isActionLoading,
            _that.isItemsLoading,
            _that.isWatching,
            _that.createdSaleId,
            _that.resumedSale,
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
            List<PosHeldSale> sales,
            PosHeldSale? selectedSale,
            PosHeldSaleDetails? details,
            List<PosHeldSaleItem> items,
            int? terminalId,
            int? registerId,
            int? cashierId,
            String status,
            bool isLoading,
            bool isActionLoading,
            bool isItemsLoading,
            bool isWatching,
            int? createdSaleId,
            PosHeldSale? resumedSale,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSalesState() when $default != null:
        return $default(
            _that.sales,
            _that.selectedSale,
            _that.details,
            _that.items,
            _that.terminalId,
            _that.registerId,
            _that.cashierId,
            _that.status,
            _that.isLoading,
            _that.isActionLoading,
            _that.isItemsLoading,
            _that.isWatching,
            _that.createdSaleId,
            _that.resumedSale,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PosHeldSalesState implements PosHeldSalesState {
  const _PosHeldSalesState(
      {final List<PosHeldSale> sales = const [],
      this.selectedSale,
      this.details,
      final List<PosHeldSaleItem> items = const [],
      this.terminalId,
      this.registerId,
      this.cashierId,
      this.status = 'held',
      this.isLoading = false,
      this.isActionLoading = false,
      this.isItemsLoading = false,
      this.isWatching = false,
      this.createdSaleId,
      this.resumedSale,
      this.errorMessage,
      this.successMessage})
      : _sales = sales,
        _items = items;

// Main data
  final List<PosHeldSale> _sales;
// Main data
  @override
  @JsonKey()
  List<PosHeldSale> get sales {
    if (_sales is EqualUnmodifiableListView) return _sales;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sales);
  }

// Selected sale
  @override
  final PosHeldSale? selectedSale;
// Sale details
  @override
  final PosHeldSaleDetails? details;
// Sale items
  final List<PosHeldSaleItem> _items;
// Sale items
  @override
  @JsonKey()
  List<PosHeldSaleItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

// Filters
  @override
  final int? terminalId;
  @override
  final int? registerId;
  @override
  final int? cashierId;
  @override
  @JsonKey()
  final String status;
// Loading
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isActionLoading;
  @override
  @JsonKey()
  final bool isItemsLoading;
// Streams
  @override
  @JsonKey()
  final bool isWatching;
// Operation results
  @override
  final int? createdSaleId;
  @override
  final PosHeldSale? resumedSale;
// Messages
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of PosHeldSalesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PosHeldSalesStateCopyWith<_PosHeldSalesState> get copyWith =>
      __$PosHeldSalesStateCopyWithImpl<_PosHeldSalesState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PosHeldSalesState &&
            const DeepCollectionEquality().equals(other._sales, _sales) &&
            (identical(other.selectedSale, selectedSale) ||
                other.selectedSale == selectedSale) &&
            (identical(other.details, details) || other.details == details) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isActionLoading, isActionLoading) ||
                other.isActionLoading == isActionLoading) &&
            (identical(other.isItemsLoading, isItemsLoading) ||
                other.isItemsLoading == isItemsLoading) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.createdSaleId, createdSaleId) ||
                other.createdSaleId == createdSaleId) &&
            (identical(other.resumedSale, resumedSale) ||
                other.resumedSale == resumedSale) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_sales),
      selectedSale,
      details,
      const DeepCollectionEquality().hash(_items),
      terminalId,
      registerId,
      cashierId,
      status,
      isLoading,
      isActionLoading,
      isItemsLoading,
      isWatching,
      createdSaleId,
      resumedSale,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PosHeldSalesState(sales: $sales, selectedSale: $selectedSale, details: $details, items: $items, terminalId: $terminalId, registerId: $registerId, cashierId: $cashierId, status: $status, isLoading: $isLoading, isActionLoading: $isActionLoading, isItemsLoading: $isItemsLoading, isWatching: $isWatching, createdSaleId: $createdSaleId, resumedSale: $resumedSale, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$PosHeldSalesStateCopyWith<$Res>
    implements $PosHeldSalesStateCopyWith<$Res> {
  factory _$PosHeldSalesStateCopyWith(
          _PosHeldSalesState value, $Res Function(_PosHeldSalesState) _then) =
      __$PosHeldSalesStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<PosHeldSale> sales,
      PosHeldSale? selectedSale,
      PosHeldSaleDetails? details,
      List<PosHeldSaleItem> items,
      int? terminalId,
      int? registerId,
      int? cashierId,
      String status,
      bool isLoading,
      bool isActionLoading,
      bool isItemsLoading,
      bool isWatching,
      int? createdSaleId,
      PosHeldSale? resumedSale,
      String? errorMessage,
      String? successMessage});

  @override
  $PosHeldSaleCopyWith<$Res>? get selectedSale;
  @override
  $PosHeldSaleDetailsCopyWith<$Res>? get details;
  @override
  $PosHeldSaleCopyWith<$Res>? get resumedSale;
}

/// @nodoc
class __$PosHeldSalesStateCopyWithImpl<$Res>
    implements _$PosHeldSalesStateCopyWith<$Res> {
  __$PosHeldSalesStateCopyWithImpl(this._self, this._then);

  final _PosHeldSalesState _self;
  final $Res Function(_PosHeldSalesState) _then;

  /// Create a copy of PosHeldSalesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? sales = null,
    Object? selectedSale = freezed,
    Object? details = freezed,
    Object? items = null,
    Object? terminalId = freezed,
    Object? registerId = freezed,
    Object? cashierId = freezed,
    Object? status = null,
    Object? isLoading = null,
    Object? isActionLoading = null,
    Object? isItemsLoading = null,
    Object? isWatching = null,
    Object? createdSaleId = freezed,
    Object? resumedSale = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_PosHeldSalesState(
      sales: null == sales
          ? _self._sales
          : sales // ignore: cast_nullable_to_non_nullable
              as List<PosHeldSale>,
      selectedSale: freezed == selectedSale
          ? _self.selectedSale
          : selectedSale // ignore: cast_nullable_to_non_nullable
              as PosHeldSale?,
      details: freezed == details
          ? _self.details
          : details // ignore: cast_nullable_to_non_nullable
              as PosHeldSaleDetails?,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PosHeldSaleItem>,
      terminalId: freezed == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int?,
      registerId: freezed == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int?,
      cashierId: freezed == cashierId
          ? _self.cashierId
          : cashierId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isActionLoading: null == isActionLoading
          ? _self.isActionLoading
          : isActionLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isItemsLoading: null == isItemsLoading
          ? _self.isItemsLoading
          : isItemsLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      createdSaleId: freezed == createdSaleId
          ? _self.createdSaleId
          : createdSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      resumedSale: freezed == resumedSale
          ? _self.resumedSale
          : resumedSale // ignore: cast_nullable_to_non_nullable
              as PosHeldSale?,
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

  /// Create a copy of PosHeldSalesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleCopyWith<$Res>? get selectedSale {
    if (_self.selectedSale == null) {
      return null;
    }

    return $PosHeldSaleCopyWith<$Res>(_self.selectedSale!, (value) {
      return _then(_self.copyWith(selectedSale: value));
    });
  }

  /// Create a copy of PosHeldSalesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleDetailsCopyWith<$Res>? get details {
    if (_self.details == null) {
      return null;
    }

    return $PosHeldSaleDetailsCopyWith<$Res>(_self.details!, (value) {
      return _then(_self.copyWith(details: value));
    });
  }

  /// Create a copy of PosHeldSalesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleCopyWith<$Res>? get resumedSale {
    if (_self.resumedSale == null) {
      return null;
    }

    return $PosHeldSaleCopyWith<$Res>(_self.resumedSale!, (value) {
      return _then(_self.copyWith(resumedSale: value));
    });
  }
}

// dart format on
