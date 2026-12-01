// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_transfers_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockTransfersState {
  List<StockTransfer> get transfers;
  List<StockTransferItem> get items;
  StockTransfer? get selectedTransfer;
  bool get isLoading;
  bool get isSubmitting;
  int get totalCount;
  int get statusCount;
  String? get selectedStatus;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of StockTransfersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockTransfersStateCopyWith<StockTransfersState> get copyWith =>
      _$StockTransfersStateCopyWithImpl<StockTransfersState>(
          this as StockTransfersState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockTransfersState &&
            const DeepCollectionEquality().equals(other.transfers, transfers) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.selectedTransfer, selectedTransfer) ||
                other.selectedTransfer == selectedTransfer) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSubmitting, isSubmitting) ||
                other.isSubmitting == isSubmitting) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.statusCount, statusCount) ||
                other.statusCount == statusCount) &&
            (identical(other.selectedStatus, selectedStatus) ||
                other.selectedStatus == selectedStatus) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(transfers),
      const DeepCollectionEquality().hash(items),
      selectedTransfer,
      isLoading,
      isSubmitting,
      totalCount,
      statusCount,
      selectedStatus,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'StockTransfersState(transfers: $transfers, items: $items, selectedTransfer: $selectedTransfer, isLoading: $isLoading, isSubmitting: $isSubmitting, totalCount: $totalCount, statusCount: $statusCount, selectedStatus: $selectedStatus, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $StockTransfersStateCopyWith<$Res> {
  factory $StockTransfersStateCopyWith(
          StockTransfersState value, $Res Function(StockTransfersState) _then) =
      _$StockTransfersStateCopyWithImpl;
  @useResult
  $Res call(
      {List<StockTransfer> transfers,
      List<StockTransferItem> items,
      StockTransfer? selectedTransfer,
      bool isLoading,
      bool isSubmitting,
      int totalCount,
      int statusCount,
      String? selectedStatus,
      String? errorMessage,
      String? successMessage});
}

/// @nodoc
class _$StockTransfersStateCopyWithImpl<$Res>
    implements $StockTransfersStateCopyWith<$Res> {
  _$StockTransfersStateCopyWithImpl(this._self, this._then);

  final StockTransfersState _self;
  final $Res Function(StockTransfersState) _then;

  /// Create a copy of StockTransfersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transfers = null,
    Object? items = null,
    Object? selectedTransfer = freezed,
    Object? isLoading = null,
    Object? isSubmitting = null,
    Object? totalCount = null,
    Object? statusCount = null,
    Object? selectedStatus = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      transfers: null == transfers
          ? _self.transfers
          : transfers // ignore: cast_nullable_to_non_nullable
              as List<StockTransfer>,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<StockTransferItem>,
      selectedTransfer: freezed == selectedTransfer
          ? _self.selectedTransfer
          : selectedTransfer // ignore: cast_nullable_to_non_nullable
              as StockTransfer?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSubmitting: null == isSubmitting
          ? _self.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
              as bool,
      totalCount: null == totalCount
          ? _self.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      statusCount: null == statusCount
          ? _self.statusCount
          : statusCount // ignore: cast_nullable_to_non_nullable
              as int,
      selectedStatus: freezed == selectedStatus
          ? _self.selectedStatus
          : selectedStatus // ignore: cast_nullable_to_non_nullable
              as String?,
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

/// Adds pattern-matching-related methods to [StockTransfersState].
extension StockTransfersStatePatterns on StockTransfersState {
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
    TResult Function(_StockTransfersState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockTransfersState() when $default != null:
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
    TResult Function(_StockTransfersState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockTransfersState():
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
    TResult? Function(_StockTransfersState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockTransfersState() when $default != null:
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
            List<StockTransfer> transfers,
            List<StockTransferItem> items,
            StockTransfer? selectedTransfer,
            bool isLoading,
            bool isSubmitting,
            int totalCount,
            int statusCount,
            String? selectedStatus,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockTransfersState() when $default != null:
        return $default(
            _that.transfers,
            _that.items,
            _that.selectedTransfer,
            _that.isLoading,
            _that.isSubmitting,
            _that.totalCount,
            _that.statusCount,
            _that.selectedStatus,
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
            List<StockTransfer> transfers,
            List<StockTransferItem> items,
            StockTransfer? selectedTransfer,
            bool isLoading,
            bool isSubmitting,
            int totalCount,
            int statusCount,
            String? selectedStatus,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockTransfersState():
        return $default(
            _that.transfers,
            _that.items,
            _that.selectedTransfer,
            _that.isLoading,
            _that.isSubmitting,
            _that.totalCount,
            _that.statusCount,
            _that.selectedStatus,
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
            List<StockTransfer> transfers,
            List<StockTransferItem> items,
            StockTransfer? selectedTransfer,
            bool isLoading,
            bool isSubmitting,
            int totalCount,
            int statusCount,
            String? selectedStatus,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockTransfersState() when $default != null:
        return $default(
            _that.transfers,
            _that.items,
            _that.selectedTransfer,
            _that.isLoading,
            _that.isSubmitting,
            _that.totalCount,
            _that.statusCount,
            _that.selectedStatus,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StockTransfersState implements StockTransfersState {
  const _StockTransfersState(
      {final List<StockTransfer> transfers = const [],
      final List<StockTransferItem> items = const [],
      this.selectedTransfer,
      this.isLoading = false,
      this.isSubmitting = false,
      this.totalCount = 0,
      this.statusCount = 0,
      this.selectedStatus,
      this.errorMessage,
      this.successMessage})
      : _transfers = transfers,
        _items = items;

  final List<StockTransfer> _transfers;
  @override
  @JsonKey()
  List<StockTransfer> get transfers {
    if (_transfers is EqualUnmodifiableListView) return _transfers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transfers);
  }

  final List<StockTransferItem> _items;
  @override
  @JsonKey()
  List<StockTransferItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final StockTransfer? selectedTransfer;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSubmitting;
  @override
  @JsonKey()
  final int totalCount;
  @override
  @JsonKey()
  final int statusCount;
  @override
  final String? selectedStatus;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of StockTransfersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockTransfersStateCopyWith<_StockTransfersState> get copyWith =>
      __$StockTransfersStateCopyWithImpl<_StockTransfersState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockTransfersState &&
            const DeepCollectionEquality()
                .equals(other._transfers, _transfers) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.selectedTransfer, selectedTransfer) ||
                other.selectedTransfer == selectedTransfer) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSubmitting, isSubmitting) ||
                other.isSubmitting == isSubmitting) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.statusCount, statusCount) ||
                other.statusCount == statusCount) &&
            (identical(other.selectedStatus, selectedStatus) ||
                other.selectedStatus == selectedStatus) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_transfers),
      const DeepCollectionEquality().hash(_items),
      selectedTransfer,
      isLoading,
      isSubmitting,
      totalCount,
      statusCount,
      selectedStatus,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'StockTransfersState(transfers: $transfers, items: $items, selectedTransfer: $selectedTransfer, isLoading: $isLoading, isSubmitting: $isSubmitting, totalCount: $totalCount, statusCount: $statusCount, selectedStatus: $selectedStatus, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$StockTransfersStateCopyWith<$Res>
    implements $StockTransfersStateCopyWith<$Res> {
  factory _$StockTransfersStateCopyWith(_StockTransfersState value,
          $Res Function(_StockTransfersState) _then) =
      __$StockTransfersStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<StockTransfer> transfers,
      List<StockTransferItem> items,
      StockTransfer? selectedTransfer,
      bool isLoading,
      bool isSubmitting,
      int totalCount,
      int statusCount,
      String? selectedStatus,
      String? errorMessage,
      String? successMessage});
}

/// @nodoc
class __$StockTransfersStateCopyWithImpl<$Res>
    implements _$StockTransfersStateCopyWith<$Res> {
  __$StockTransfersStateCopyWithImpl(this._self, this._then);

  final _StockTransfersState _self;
  final $Res Function(_StockTransfersState) _then;

  /// Create a copy of StockTransfersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transfers = null,
    Object? items = null,
    Object? selectedTransfer = freezed,
    Object? isLoading = null,
    Object? isSubmitting = null,
    Object? totalCount = null,
    Object? statusCount = null,
    Object? selectedStatus = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_StockTransfersState(
      transfers: null == transfers
          ? _self._transfers
          : transfers // ignore: cast_nullable_to_non_nullable
              as List<StockTransfer>,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<StockTransferItem>,
      selectedTransfer: freezed == selectedTransfer
          ? _self.selectedTransfer
          : selectedTransfer // ignore: cast_nullable_to_non_nullable
              as StockTransfer?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSubmitting: null == isSubmitting
          ? _self.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
              as bool,
      totalCount: null == totalCount
          ? _self.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      statusCount: null == statusCount
          ? _self.statusCount
          : statusCount // ignore: cast_nullable_to_non_nullable
              as int,
      selectedStatus: freezed == selectedStatus
          ? _self.selectedStatus
          : selectedStatus // ignore: cast_nullable_to_non_nullable
              as String?,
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
