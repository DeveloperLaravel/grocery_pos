// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_movements_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashMovementsState {
  bool get isLoading;
  bool get isWatching;
  bool get isCreating;
  bool get isCancelling;
  bool get hasError;
  List<CashMovement> get movements;
  CashMovement? get selectedMovement;
  double get netCash;
  CashMovementFilter get filter;
  String? get successMessage;
  String? get errorMessage;

  /// Create a copy of CashMovementsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashMovementsStateCopyWith<CashMovementsState> get copyWith =>
      _$CashMovementsStateCopyWithImpl<CashMovementsState>(
          this as CashMovementsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashMovementsState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isCreating, isCreating) ||
                other.isCreating == isCreating) &&
            (identical(other.isCancelling, isCancelling) ||
                other.isCancelling == isCancelling) &&
            (identical(other.hasError, hasError) ||
                other.hasError == hasError) &&
            const DeepCollectionEquality().equals(other.movements, movements) &&
            (identical(other.selectedMovement, selectedMovement) ||
                other.selectedMovement == selectedMovement) &&
            (identical(other.netCash, netCash) || other.netCash == netCash) &&
            const DeepCollectionEquality().equals(other.filter, filter) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isWatching,
      isCreating,
      isCancelling,
      hasError,
      const DeepCollectionEquality().hash(movements),
      selectedMovement,
      netCash,
      const DeepCollectionEquality().hash(filter),
      successMessage,
      errorMessage);

  @override
  String toString() {
    return 'CashMovementsState(isLoading: $isLoading, isWatching: $isWatching, isCreating: $isCreating, isCancelling: $isCancelling, hasError: $hasError, movements: $movements, selectedMovement: $selectedMovement, netCash: $netCash, filter: $filter, successMessage: $successMessage, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class $CashMovementsStateCopyWith<$Res> {
  factory $CashMovementsStateCopyWith(
          CashMovementsState value, $Res Function(CashMovementsState) _then) =
      _$CashMovementsStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      bool isWatching,
      bool isCreating,
      bool isCancelling,
      bool hasError,
      List<CashMovement> movements,
      CashMovement? selectedMovement,
      double netCash,
      CashMovementFilter filter,
      String? successMessage,
      String? errorMessage});
}

/// @nodoc
class _$CashMovementsStateCopyWithImpl<$Res>
    implements $CashMovementsStateCopyWith<$Res> {
  _$CashMovementsStateCopyWithImpl(this._self, this._then);

  final CashMovementsState _self;
  final $Res Function(CashMovementsState) _then;

  /// Create a copy of CashMovementsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isWatching = null,
    Object? isCreating = null,
    Object? isCancelling = null,
    Object? hasError = null,
    Object? movements = null,
    Object? selectedMovement = freezed,
    Object? netCash = null,
    Object? filter = freezed,
    Object? successMessage = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isCreating: null == isCreating
          ? _self.isCreating
          : isCreating // ignore: cast_nullable_to_non_nullable
              as bool,
      isCancelling: null == isCancelling
          ? _self.isCancelling
          : isCancelling // ignore: cast_nullable_to_non_nullable
              as bool,
      hasError: null == hasError
          ? _self.hasError
          : hasError // ignore: cast_nullable_to_non_nullable
              as bool,
      movements: null == movements
          ? _self.movements
          : movements // ignore: cast_nullable_to_non_nullable
              as List<CashMovement>,
      selectedMovement: freezed == selectedMovement
          ? _self.selectedMovement
          : selectedMovement // ignore: cast_nullable_to_non_nullable
              as CashMovement?,
      netCash: null == netCash
          ? _self.netCash
          : netCash // ignore: cast_nullable_to_non_nullable
              as double,
      filter: freezed == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as CashMovementFilter,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CashMovementsState].
extension CashMovementsStatePatterns on CashMovementsState {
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
    TResult Function(_CashMovementsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashMovementsState() when $default != null:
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
    TResult Function(_CashMovementsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashMovementsState():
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
    TResult? Function(_CashMovementsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashMovementsState() when $default != null:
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
            bool isWatching,
            bool isCreating,
            bool isCancelling,
            bool hasError,
            List<CashMovement> movements,
            CashMovement? selectedMovement,
            double netCash,
            CashMovementFilter filter,
            String? successMessage,
            String? errorMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashMovementsState() when $default != null:
        return $default(
            _that.isLoading,
            _that.isWatching,
            _that.isCreating,
            _that.isCancelling,
            _that.hasError,
            _that.movements,
            _that.selectedMovement,
            _that.netCash,
            _that.filter,
            _that.successMessage,
            _that.errorMessage);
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
            bool isWatching,
            bool isCreating,
            bool isCancelling,
            bool hasError,
            List<CashMovement> movements,
            CashMovement? selectedMovement,
            double netCash,
            CashMovementFilter filter,
            String? successMessage,
            String? errorMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashMovementsState():
        return $default(
            _that.isLoading,
            _that.isWatching,
            _that.isCreating,
            _that.isCancelling,
            _that.hasError,
            _that.movements,
            _that.selectedMovement,
            _that.netCash,
            _that.filter,
            _that.successMessage,
            _that.errorMessage);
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
            bool isWatching,
            bool isCreating,
            bool isCancelling,
            bool hasError,
            List<CashMovement> movements,
            CashMovement? selectedMovement,
            double netCash,
            CashMovementFilter filter,
            String? successMessage,
            String? errorMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashMovementsState() when $default != null:
        return $default(
            _that.isLoading,
            _that.isWatching,
            _that.isCreating,
            _that.isCancelling,
            _that.hasError,
            _that.movements,
            _that.selectedMovement,
            _that.netCash,
            _that.filter,
            _that.successMessage,
            _that.errorMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CashMovementsState extends CashMovementsState {
  const _CashMovementsState(
      {this.isLoading = false,
      this.isWatching = false,
      this.isCreating = false,
      this.isCancelling = false,
      this.hasError = false,
      final List<CashMovement> movements = const [],
      this.selectedMovement,
      this.netCash = 0.0,
      this.filter = const CashMovementFilter(),
      this.successMessage,
      this.errorMessage})
      : _movements = movements,
        super._();

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isWatching;
  @override
  @JsonKey()
  final bool isCreating;
  @override
  @JsonKey()
  final bool isCancelling;
  @override
  @JsonKey()
  final bool hasError;
  final List<CashMovement> _movements;
  @override
  @JsonKey()
  List<CashMovement> get movements {
    if (_movements is EqualUnmodifiableListView) return _movements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_movements);
  }

  @override
  final CashMovement? selectedMovement;
  @override
  @JsonKey()
  final double netCash;
  @override
  @JsonKey()
  final CashMovementFilter filter;
  @override
  final String? successMessage;
  @override
  final String? errorMessage;

  /// Create a copy of CashMovementsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashMovementsStateCopyWith<_CashMovementsState> get copyWith =>
      __$CashMovementsStateCopyWithImpl<_CashMovementsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashMovementsState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isCreating, isCreating) ||
                other.isCreating == isCreating) &&
            (identical(other.isCancelling, isCancelling) ||
                other.isCancelling == isCancelling) &&
            (identical(other.hasError, hasError) ||
                other.hasError == hasError) &&
            const DeepCollectionEquality()
                .equals(other._movements, _movements) &&
            (identical(other.selectedMovement, selectedMovement) ||
                other.selectedMovement == selectedMovement) &&
            (identical(other.netCash, netCash) || other.netCash == netCash) &&
            const DeepCollectionEquality().equals(other.filter, filter) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isWatching,
      isCreating,
      isCancelling,
      hasError,
      const DeepCollectionEquality().hash(_movements),
      selectedMovement,
      netCash,
      const DeepCollectionEquality().hash(filter),
      successMessage,
      errorMessage);

  @override
  String toString() {
    return 'CashMovementsState(isLoading: $isLoading, isWatching: $isWatching, isCreating: $isCreating, isCancelling: $isCancelling, hasError: $hasError, movements: $movements, selectedMovement: $selectedMovement, netCash: $netCash, filter: $filter, successMessage: $successMessage, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class _$CashMovementsStateCopyWith<$Res>
    implements $CashMovementsStateCopyWith<$Res> {
  factory _$CashMovementsStateCopyWith(
          _CashMovementsState value, $Res Function(_CashMovementsState) _then) =
      __$CashMovementsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isWatching,
      bool isCreating,
      bool isCancelling,
      bool hasError,
      List<CashMovement> movements,
      CashMovement? selectedMovement,
      double netCash,
      CashMovementFilter filter,
      String? successMessage,
      String? errorMessage});
}

/// @nodoc
class __$CashMovementsStateCopyWithImpl<$Res>
    implements _$CashMovementsStateCopyWith<$Res> {
  __$CashMovementsStateCopyWithImpl(this._self, this._then);

  final _CashMovementsState _self;
  final $Res Function(_CashMovementsState) _then;

  /// Create a copy of CashMovementsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isWatching = null,
    Object? isCreating = null,
    Object? isCancelling = null,
    Object? hasError = null,
    Object? movements = null,
    Object? selectedMovement = freezed,
    Object? netCash = null,
    Object? filter = freezed,
    Object? successMessage = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_CashMovementsState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isCreating: null == isCreating
          ? _self.isCreating
          : isCreating // ignore: cast_nullable_to_non_nullable
              as bool,
      isCancelling: null == isCancelling
          ? _self.isCancelling
          : isCancelling // ignore: cast_nullable_to_non_nullable
              as bool,
      hasError: null == hasError
          ? _self.hasError
          : hasError // ignore: cast_nullable_to_non_nullable
              as bool,
      movements: null == movements
          ? _self._movements
          : movements // ignore: cast_nullable_to_non_nullable
              as List<CashMovement>,
      selectedMovement: freezed == selectedMovement
          ? _self.selectedMovement
          : selectedMovement // ignore: cast_nullable_to_non_nullable
              as CashMovement?,
      netCash: null == netCash
          ? _self.netCash
          : netCash // ignore: cast_nullable_to_non_nullable
              as double,
      filter: freezed == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as CashMovementFilter,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
