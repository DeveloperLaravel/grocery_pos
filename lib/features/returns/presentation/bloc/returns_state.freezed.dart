// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'returns_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnsState {
  List<ReturnEntity> get returns;
  ReturnEntity? get selectedReturn;
  bool get isLoading;
  bool get isSaving;
  bool get isDeleting;
  bool get isProcessing;
  int get returnsCount;
  double get totalReturnedAmount;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of ReturnsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnsStateCopyWith<ReturnsState> get copyWith =>
      _$ReturnsStateCopyWithImpl<ReturnsState>(
          this as ReturnsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnsState &&
            const DeepCollectionEquality().equals(other.returns, returns) &&
            (identical(other.selectedReturn, selectedReturn) ||
                other.selectedReturn == selectedReturn) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isProcessing, isProcessing) ||
                other.isProcessing == isProcessing) &&
            (identical(other.returnsCount, returnsCount) ||
                other.returnsCount == returnsCount) &&
            (identical(other.totalReturnedAmount, totalReturnedAmount) ||
                other.totalReturnedAmount == totalReturnedAmount) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(returns),
      selectedReturn,
      isLoading,
      isSaving,
      isDeleting,
      isProcessing,
      returnsCount,
      totalReturnedAmount,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'ReturnsState(returns: $returns, selectedReturn: $selectedReturn, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isProcessing: $isProcessing, returnsCount: $returnsCount, totalReturnedAmount: $totalReturnedAmount, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $ReturnsStateCopyWith<$Res> {
  factory $ReturnsStateCopyWith(
          ReturnsState value, $Res Function(ReturnsState) _then) =
      _$ReturnsStateCopyWithImpl;
  @useResult
  $Res call(
      {List<ReturnEntity> returns,
      ReturnEntity? selectedReturn,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isProcessing,
      int returnsCount,
      double totalReturnedAmount,
      String? errorMessage,
      String? successMessage});

  $ReturnEntityCopyWith<$Res>? get selectedReturn;
}

/// @nodoc
class _$ReturnsStateCopyWithImpl<$Res> implements $ReturnsStateCopyWith<$Res> {
  _$ReturnsStateCopyWithImpl(this._self, this._then);

  final ReturnsState _self;
  final $Res Function(ReturnsState) _then;

  /// Create a copy of ReturnsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? returns = null,
    Object? selectedReturn = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isProcessing = null,
    Object? returnsCount = null,
    Object? totalReturnedAmount = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      returns: null == returns
          ? _self.returns
          : returns // ignore: cast_nullable_to_non_nullable
              as List<ReturnEntity>,
      selectedReturn: freezed == selectedReturn
          ? _self.selectedReturn
          : selectedReturn // ignore: cast_nullable_to_non_nullable
              as ReturnEntity?,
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
      returnsCount: null == returnsCount
          ? _self.returnsCount
          : returnsCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalReturnedAmount: null == totalReturnedAmount
          ? _self.totalReturnedAmount
          : totalReturnedAmount // ignore: cast_nullable_to_non_nullable
              as double,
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

  /// Create a copy of ReturnsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReturnEntityCopyWith<$Res>? get selectedReturn {
    if (_self.selectedReturn == null) {
      return null;
    }

    return $ReturnEntityCopyWith<$Res>(_self.selectedReturn!, (value) {
      return _then(_self.copyWith(selectedReturn: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ReturnsState].
extension ReturnsStatePatterns on ReturnsState {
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
    TResult Function(_ReturnsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReturnsState() when $default != null:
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
    TResult Function(_ReturnsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnsState():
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
    TResult? Function(_ReturnsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnsState() when $default != null:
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
            List<ReturnEntity> returns,
            ReturnEntity? selectedReturn,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isProcessing,
            int returnsCount,
            double totalReturnedAmount,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReturnsState() when $default != null:
        return $default(
            _that.returns,
            _that.selectedReturn,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isProcessing,
            _that.returnsCount,
            _that.totalReturnedAmount,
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
            List<ReturnEntity> returns,
            ReturnEntity? selectedReturn,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isProcessing,
            int returnsCount,
            double totalReturnedAmount,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnsState():
        return $default(
            _that.returns,
            _that.selectedReturn,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isProcessing,
            _that.returnsCount,
            _that.totalReturnedAmount,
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
            List<ReturnEntity> returns,
            ReturnEntity? selectedReturn,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isProcessing,
            int returnsCount,
            double totalReturnedAmount,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnsState() when $default != null:
        return $default(
            _that.returns,
            _that.selectedReturn,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isProcessing,
            _that.returnsCount,
            _that.totalReturnedAmount,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReturnsState implements ReturnsState {
  const _ReturnsState(
      {final List<ReturnEntity> returns = const [],
      this.selectedReturn,
      this.isLoading = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.isProcessing = false,
      this.returnsCount = 0,
      this.totalReturnedAmount = 0.0,
      this.errorMessage,
      this.successMessage})
      : _returns = returns;

  final List<ReturnEntity> _returns;
  @override
  @JsonKey()
  List<ReturnEntity> get returns {
    if (_returns is EqualUnmodifiableListView) return _returns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_returns);
  }

  @override
  final ReturnEntity? selectedReturn;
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
  @override
  @JsonKey()
  final int returnsCount;
  @override
  @JsonKey()
  final double totalReturnedAmount;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of ReturnsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReturnsStateCopyWith<_ReturnsState> get copyWith =>
      __$ReturnsStateCopyWithImpl<_ReturnsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReturnsState &&
            const DeepCollectionEquality().equals(other._returns, _returns) &&
            (identical(other.selectedReturn, selectedReturn) ||
                other.selectedReturn == selectedReturn) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isProcessing, isProcessing) ||
                other.isProcessing == isProcessing) &&
            (identical(other.returnsCount, returnsCount) ||
                other.returnsCount == returnsCount) &&
            (identical(other.totalReturnedAmount, totalReturnedAmount) ||
                other.totalReturnedAmount == totalReturnedAmount) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_returns),
      selectedReturn,
      isLoading,
      isSaving,
      isDeleting,
      isProcessing,
      returnsCount,
      totalReturnedAmount,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'ReturnsState(returns: $returns, selectedReturn: $selectedReturn, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isProcessing: $isProcessing, returnsCount: $returnsCount, totalReturnedAmount: $totalReturnedAmount, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$ReturnsStateCopyWith<$Res>
    implements $ReturnsStateCopyWith<$Res> {
  factory _$ReturnsStateCopyWith(
          _ReturnsState value, $Res Function(_ReturnsState) _then) =
      __$ReturnsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<ReturnEntity> returns,
      ReturnEntity? selectedReturn,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isProcessing,
      int returnsCount,
      double totalReturnedAmount,
      String? errorMessage,
      String? successMessage});

  @override
  $ReturnEntityCopyWith<$Res>? get selectedReturn;
}

/// @nodoc
class __$ReturnsStateCopyWithImpl<$Res>
    implements _$ReturnsStateCopyWith<$Res> {
  __$ReturnsStateCopyWithImpl(this._self, this._then);

  final _ReturnsState _self;
  final $Res Function(_ReturnsState) _then;

  /// Create a copy of ReturnsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returns = null,
    Object? selectedReturn = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isProcessing = null,
    Object? returnsCount = null,
    Object? totalReturnedAmount = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_ReturnsState(
      returns: null == returns
          ? _self._returns
          : returns // ignore: cast_nullable_to_non_nullable
              as List<ReturnEntity>,
      selectedReturn: freezed == selectedReturn
          ? _self.selectedReturn
          : selectedReturn // ignore: cast_nullable_to_non_nullable
              as ReturnEntity?,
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
      returnsCount: null == returnsCount
          ? _self.returnsCount
          : returnsCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalReturnedAmount: null == totalReturnedAmount
          ? _self.totalReturnedAmount
          : totalReturnedAmount // ignore: cast_nullable_to_non_nullable
              as double,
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

  /// Create a copy of ReturnsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReturnEntityCopyWith<$Res>? get selectedReturn {
    if (_self.selectedReturn == null) {
      return null;
    }

    return $ReturnEntityCopyWith<$Res>(_self.selectedReturn!, (value) {
      return _then(_self.copyWith(selectedReturn: value));
    });
  }
}

// dart format on
