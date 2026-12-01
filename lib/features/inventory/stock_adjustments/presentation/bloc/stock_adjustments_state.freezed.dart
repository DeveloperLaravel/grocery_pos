// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_adjustments_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockAdjustmentsState {
// Loading
  bool get isLoading;
  bool get isSaving;
  bool get isDeleting;
  bool get isProcessing; // Adjustments
  List<StockAdjustment> get adjustments; // Selected Adjustment
  StockAdjustment? get selectedAdjustment; // Items
  List<StockAdjustmentItem> get items; // Messages
  String? get errorMessage;
  String? get successMessage; // Stream
  bool get isWatching;

  /// Create a copy of StockAdjustmentsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockAdjustmentsStateCopyWith<StockAdjustmentsState> get copyWith =>
      _$StockAdjustmentsStateCopyWithImpl<StockAdjustmentsState>(
          this as StockAdjustmentsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockAdjustmentsState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isProcessing, isProcessing) ||
                other.isProcessing == isProcessing) &&
            const DeepCollectionEquality()
                .equals(other.adjustments, adjustments) &&
            (identical(other.selectedAdjustment, selectedAdjustment) ||
                other.selectedAdjustment == selectedAdjustment) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isSaving,
      isDeleting,
      isProcessing,
      const DeepCollectionEquality().hash(adjustments),
      selectedAdjustment,
      const DeepCollectionEquality().hash(items),
      errorMessage,
      successMessage,
      isWatching);

  @override
  String toString() {
    return 'StockAdjustmentsState(isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isProcessing: $isProcessing, adjustments: $adjustments, selectedAdjustment: $selectedAdjustment, items: $items, errorMessage: $errorMessage, successMessage: $successMessage, isWatching: $isWatching)';
  }
}

/// @nodoc
abstract mixin class $StockAdjustmentsStateCopyWith<$Res> {
  factory $StockAdjustmentsStateCopyWith(StockAdjustmentsState value,
          $Res Function(StockAdjustmentsState) _then) =
      _$StockAdjustmentsStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isProcessing,
      List<StockAdjustment> adjustments,
      StockAdjustment? selectedAdjustment,
      List<StockAdjustmentItem> items,
      String? errorMessage,
      String? successMessage,
      bool isWatching});

  $StockAdjustmentCopyWith<$Res>? get selectedAdjustment;
}

/// @nodoc
class _$StockAdjustmentsStateCopyWithImpl<$Res>
    implements $StockAdjustmentsStateCopyWith<$Res> {
  _$StockAdjustmentsStateCopyWithImpl(this._self, this._then);

  final StockAdjustmentsState _self;
  final $Res Function(StockAdjustmentsState) _then;

  /// Create a copy of StockAdjustmentsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isProcessing = null,
    Object? adjustments = null,
    Object? selectedAdjustment = freezed,
    Object? items = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? isWatching = null,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleting: null == isDeleting
          ? _self.isDeleting
          : isDeleting // ignore: cast_nullable_to_non_nullable
              as bool,
      isProcessing: null == isProcessing
          ? _self.isProcessing
          : isProcessing // ignore: cast_nullable_to_non_nullable
              as bool,
      adjustments: null == adjustments
          ? _self.adjustments
          : adjustments // ignore: cast_nullable_to_non_nullable
              as List<StockAdjustment>,
      selectedAdjustment: freezed == selectedAdjustment
          ? _self.selectedAdjustment
          : selectedAdjustment // ignore: cast_nullable_to_non_nullable
              as StockAdjustment?,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<StockAdjustmentItem>,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of StockAdjustmentsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockAdjustmentCopyWith<$Res>? get selectedAdjustment {
    if (_self.selectedAdjustment == null) {
      return null;
    }

    return $StockAdjustmentCopyWith<$Res>(_self.selectedAdjustment!, (value) {
      return _then(_self.copyWith(selectedAdjustment: value));
    });
  }
}

/// Adds pattern-matching-related methods to [StockAdjustmentsState].
extension StockAdjustmentsStatePatterns on StockAdjustmentsState {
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
    TResult Function(_StockAdjustmentsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentsState() when $default != null:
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
    TResult Function(_StockAdjustmentsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentsState():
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
    TResult? Function(_StockAdjustmentsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentsState() when $default != null:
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
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isProcessing,
            List<StockAdjustment> adjustments,
            StockAdjustment? selectedAdjustment,
            List<StockAdjustmentItem> items,
            String? errorMessage,
            String? successMessage,
            bool isWatching)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentsState() when $default != null:
        return $default(
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isProcessing,
            _that.adjustments,
            _that.selectedAdjustment,
            _that.items,
            _that.errorMessage,
            _that.successMessage,
            _that.isWatching);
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
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isProcessing,
            List<StockAdjustment> adjustments,
            StockAdjustment? selectedAdjustment,
            List<StockAdjustmentItem> items,
            String? errorMessage,
            String? successMessage,
            bool isWatching)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentsState():
        return $default(
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isProcessing,
            _that.adjustments,
            _that.selectedAdjustment,
            _that.items,
            _that.errorMessage,
            _that.successMessage,
            _that.isWatching);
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
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isProcessing,
            List<StockAdjustment> adjustments,
            StockAdjustment? selectedAdjustment,
            List<StockAdjustmentItem> items,
            String? errorMessage,
            String? successMessage,
            bool isWatching)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentsState() when $default != null:
        return $default(
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isProcessing,
            _that.adjustments,
            _that.selectedAdjustment,
            _that.items,
            _that.errorMessage,
            _that.successMessage,
            _that.isWatching);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StockAdjustmentsState implements StockAdjustmentsState {
  const _StockAdjustmentsState(
      {this.isLoading = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.isProcessing = false,
      final List<StockAdjustment> adjustments = const [],
      this.selectedAdjustment,
      final List<StockAdjustmentItem> items = const [],
      this.errorMessage,
      this.successMessage,
      this.isWatching = false})
      : _adjustments = adjustments,
        _items = items;

// Loading
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSaving;
  @override
  @JsonKey()
  final bool isDeleting;
  @override
  @JsonKey()
  final bool isProcessing;
// Adjustments
  final List<StockAdjustment> _adjustments;
// Adjustments
  @override
  @JsonKey()
  List<StockAdjustment> get adjustments {
    if (_adjustments is EqualUnmodifiableListView) return _adjustments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_adjustments);
  }

// Selected Adjustment
  @override
  final StockAdjustment? selectedAdjustment;
// Items
  final List<StockAdjustmentItem> _items;
// Items
  @override
  @JsonKey()
  List<StockAdjustmentItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

// Messages
  @override
  final String? errorMessage;
  @override
  final String? successMessage;
// Stream
  @override
  @JsonKey()
  final bool isWatching;

  /// Create a copy of StockAdjustmentsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockAdjustmentsStateCopyWith<_StockAdjustmentsState> get copyWith =>
      __$StockAdjustmentsStateCopyWithImpl<_StockAdjustmentsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockAdjustmentsState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isProcessing, isProcessing) ||
                other.isProcessing == isProcessing) &&
            const DeepCollectionEquality()
                .equals(other._adjustments, _adjustments) &&
            (identical(other.selectedAdjustment, selectedAdjustment) ||
                other.selectedAdjustment == selectedAdjustment) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isSaving,
      isDeleting,
      isProcessing,
      const DeepCollectionEquality().hash(_adjustments),
      selectedAdjustment,
      const DeepCollectionEquality().hash(_items),
      errorMessage,
      successMessage,
      isWatching);

  @override
  String toString() {
    return 'StockAdjustmentsState(isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isProcessing: $isProcessing, adjustments: $adjustments, selectedAdjustment: $selectedAdjustment, items: $items, errorMessage: $errorMessage, successMessage: $successMessage, isWatching: $isWatching)';
  }
}

/// @nodoc
abstract mixin class _$StockAdjustmentsStateCopyWith<$Res>
    implements $StockAdjustmentsStateCopyWith<$Res> {
  factory _$StockAdjustmentsStateCopyWith(_StockAdjustmentsState value,
          $Res Function(_StockAdjustmentsState) _then) =
      __$StockAdjustmentsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isProcessing,
      List<StockAdjustment> adjustments,
      StockAdjustment? selectedAdjustment,
      List<StockAdjustmentItem> items,
      String? errorMessage,
      String? successMessage,
      bool isWatching});

  @override
  $StockAdjustmentCopyWith<$Res>? get selectedAdjustment;
}

/// @nodoc
class __$StockAdjustmentsStateCopyWithImpl<$Res>
    implements _$StockAdjustmentsStateCopyWith<$Res> {
  __$StockAdjustmentsStateCopyWithImpl(this._self, this._then);

  final _StockAdjustmentsState _self;
  final $Res Function(_StockAdjustmentsState) _then;

  /// Create a copy of StockAdjustmentsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isProcessing = null,
    Object? adjustments = null,
    Object? selectedAdjustment = freezed,
    Object? items = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? isWatching = null,
  }) {
    return _then(_StockAdjustmentsState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleting: null == isDeleting
          ? _self.isDeleting
          : isDeleting // ignore: cast_nullable_to_non_nullable
              as bool,
      isProcessing: null == isProcessing
          ? _self.isProcessing
          : isProcessing // ignore: cast_nullable_to_non_nullable
              as bool,
      adjustments: null == adjustments
          ? _self._adjustments
          : adjustments // ignore: cast_nullable_to_non_nullable
              as List<StockAdjustment>,
      selectedAdjustment: freezed == selectedAdjustment
          ? _self.selectedAdjustment
          : selectedAdjustment // ignore: cast_nullable_to_non_nullable
              as StockAdjustment?,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<StockAdjustmentItem>,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of StockAdjustmentsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockAdjustmentCopyWith<$Res>? get selectedAdjustment {
    if (_self.selectedAdjustment == null) {
      return null;
    }

    return $StockAdjustmentCopyWith<$Res>(_self.selectedAdjustment!, (value) {
      return _then(_self.copyWith(selectedAdjustment: value));
    });
  }
}

// dart format on
