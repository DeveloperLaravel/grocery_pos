// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'taxes_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaxesState {
  List<Tax> get taxes;
  Tax? get selectedTax;
  bool get isLoading;
  bool get isWatching;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of TaxesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TaxesStateCopyWith<TaxesState> get copyWith =>
      _$TaxesStateCopyWithImpl<TaxesState>(this as TaxesState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TaxesState &&
            const DeepCollectionEquality().equals(other.taxes, taxes) &&
            (identical(other.selectedTax, selectedTax) ||
                other.selectedTax == selectedTax) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(taxes),
      selectedTax,
      isLoading,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'TaxesState(taxes: $taxes, selectedTax: $selectedTax, isLoading: $isLoading, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $TaxesStateCopyWith<$Res> {
  factory $TaxesStateCopyWith(
          TaxesState value, $Res Function(TaxesState) _then) =
      _$TaxesStateCopyWithImpl;
  @useResult
  $Res call(
      {List<Tax> taxes,
      Tax? selectedTax,
      bool isLoading,
      bool isWatching,
      String? errorMessage,
      String? successMessage});

  $TaxCopyWith<$Res>? get selectedTax;
}

/// @nodoc
class _$TaxesStateCopyWithImpl<$Res> implements $TaxesStateCopyWith<$Res> {
  _$TaxesStateCopyWithImpl(this._self, this._then);

  final TaxesState _self;
  final $Res Function(TaxesState) _then;

  /// Create a copy of TaxesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? taxes = null,
    Object? selectedTax = freezed,
    Object? isLoading = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      taxes: null == taxes
          ? _self.taxes
          : taxes // ignore: cast_nullable_to_non_nullable
              as List<Tax>,
      selectedTax: freezed == selectedTax
          ? _self.selectedTax
          : selectedTax // ignore: cast_nullable_to_non_nullable
              as Tax?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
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

  /// Create a copy of TaxesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaxCopyWith<$Res>? get selectedTax {
    if (_self.selectedTax == null) {
      return null;
    }

    return $TaxCopyWith<$Res>(_self.selectedTax!, (value) {
      return _then(_self.copyWith(selectedTax: value));
    });
  }
}

/// Adds pattern-matching-related methods to [TaxesState].
extension TaxesStatePatterns on TaxesState {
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
    TResult Function(_TaxesState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaxesState() when $default != null:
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
    TResult Function(_TaxesState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxesState():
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
    TResult? Function(_TaxesState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxesState() when $default != null:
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
    TResult Function(List<Tax> taxes, Tax? selectedTax, bool isLoading,
            bool isWatching, String? errorMessage, String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaxesState() when $default != null:
        return $default(_that.taxes, _that.selectedTax, _that.isLoading,
            _that.isWatching, _that.errorMessage, _that.successMessage);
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
    TResult Function(List<Tax> taxes, Tax? selectedTax, bool isLoading,
            bool isWatching, String? errorMessage, String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxesState():
        return $default(_that.taxes, _that.selectedTax, _that.isLoading,
            _that.isWatching, _that.errorMessage, _that.successMessage);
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
    TResult? Function(List<Tax> taxes, Tax? selectedTax, bool isLoading,
            bool isWatching, String? errorMessage, String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaxesState() when $default != null:
        return $default(_that.taxes, _that.selectedTax, _that.isLoading,
            _that.isWatching, _that.errorMessage, _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TaxesState implements TaxesState {
  const _TaxesState(
      {final List<Tax> taxes = const [],
      this.selectedTax,
      this.isLoading = false,
      this.isWatching = false,
      this.errorMessage,
      this.successMessage})
      : _taxes = taxes;

  final List<Tax> _taxes;
  @override
  @JsonKey()
  List<Tax> get taxes {
    if (_taxes is EqualUnmodifiableListView) return _taxes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_taxes);
  }

  @override
  final Tax? selectedTax;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isWatching;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of TaxesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TaxesStateCopyWith<_TaxesState> get copyWith =>
      __$TaxesStateCopyWithImpl<_TaxesState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TaxesState &&
            const DeepCollectionEquality().equals(other._taxes, _taxes) &&
            (identical(other.selectedTax, selectedTax) ||
                other.selectedTax == selectedTax) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_taxes),
      selectedTax,
      isLoading,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'TaxesState(taxes: $taxes, selectedTax: $selectedTax, isLoading: $isLoading, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$TaxesStateCopyWith<$Res>
    implements $TaxesStateCopyWith<$Res> {
  factory _$TaxesStateCopyWith(
          _TaxesState value, $Res Function(_TaxesState) _then) =
      __$TaxesStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<Tax> taxes,
      Tax? selectedTax,
      bool isLoading,
      bool isWatching,
      String? errorMessage,
      String? successMessage});

  @override
  $TaxCopyWith<$Res>? get selectedTax;
}

/// @nodoc
class __$TaxesStateCopyWithImpl<$Res> implements _$TaxesStateCopyWith<$Res> {
  __$TaxesStateCopyWithImpl(this._self, this._then);

  final _TaxesState _self;
  final $Res Function(_TaxesState) _then;

  /// Create a copy of TaxesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? taxes = null,
    Object? selectedTax = freezed,
    Object? isLoading = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_TaxesState(
      taxes: null == taxes
          ? _self._taxes
          : taxes // ignore: cast_nullable_to_non_nullable
              as List<Tax>,
      selectedTax: freezed == selectedTax
          ? _self.selectedTax
          : selectedTax // ignore: cast_nullable_to_non_nullable
              as Tax?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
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

  /// Create a copy of TaxesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaxCopyWith<$Res>? get selectedTax {
    if (_self.selectedTax == null) {
      return null;
    }

    return $TaxCopyWith<$Res>(_self.selectedTax!, (value) {
      return _then(_self.copyWith(selectedTax: value));
    });
  }
}

// dart format on
