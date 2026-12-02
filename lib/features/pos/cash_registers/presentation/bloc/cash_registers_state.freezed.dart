// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_registers_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashRegistersState {
  bool get isLoading;
  List<CashRegister> get registers;
  CashRegister? get selectedRegister;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of CashRegistersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashRegistersStateCopyWith<CashRegistersState> get copyWith =>
      _$CashRegistersStateCopyWithImpl<CashRegistersState>(
          this as CashRegistersState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashRegistersState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality().equals(other.registers, registers) &&
            (identical(other.selectedRegister, selectedRegister) ||
                other.selectedRegister == selectedRegister) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      const DeepCollectionEquality().hash(registers),
      selectedRegister,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'CashRegistersState(isLoading: $isLoading, registers: $registers, selectedRegister: $selectedRegister, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $CashRegistersStateCopyWith<$Res> {
  factory $CashRegistersStateCopyWith(
          CashRegistersState value, $Res Function(CashRegistersState) _then) =
      _$CashRegistersStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      List<CashRegister> registers,
      CashRegister? selectedRegister,
      String? errorMessage,
      String? successMessage});

  $CashRegisterCopyWith<$Res>? get selectedRegister;
}

/// @nodoc
class _$CashRegistersStateCopyWithImpl<$Res>
    implements $CashRegistersStateCopyWith<$Res> {
  _$CashRegistersStateCopyWithImpl(this._self, this._then);

  final CashRegistersState _self;
  final $Res Function(CashRegistersState) _then;

  /// Create a copy of CashRegistersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? registers = null,
    Object? selectedRegister = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      registers: null == registers
          ? _self.registers
          : registers // ignore: cast_nullable_to_non_nullable
              as List<CashRegister>,
      selectedRegister: freezed == selectedRegister
          ? _self.selectedRegister
          : selectedRegister // ignore: cast_nullable_to_non_nullable
              as CashRegister?,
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

  /// Create a copy of CashRegistersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashRegisterCopyWith<$Res>? get selectedRegister {
    if (_self.selectedRegister == null) {
      return null;
    }

    return $CashRegisterCopyWith<$Res>(_self.selectedRegister!, (value) {
      return _then(_self.copyWith(selectedRegister: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CashRegistersState].
extension CashRegistersStatePatterns on CashRegistersState {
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
    TResult Function(_CashRegistersState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashRegistersState() when $default != null:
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
    TResult Function(_CashRegistersState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashRegistersState():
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
    TResult? Function(_CashRegistersState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashRegistersState() when $default != null:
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
            List<CashRegister> registers,
            CashRegister? selectedRegister,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashRegistersState() when $default != null:
        return $default(_that.isLoading, _that.registers,
            _that.selectedRegister, _that.errorMessage, _that.successMessage);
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
            List<CashRegister> registers,
            CashRegister? selectedRegister,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashRegistersState():
        return $default(_that.isLoading, _that.registers,
            _that.selectedRegister, _that.errorMessage, _that.successMessage);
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
            List<CashRegister> registers,
            CashRegister? selectedRegister,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashRegistersState() when $default != null:
        return $default(_that.isLoading, _that.registers,
            _that.selectedRegister, _that.errorMessage, _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CashRegistersState implements CashRegistersState {
  const _CashRegistersState(
      {this.isLoading = false,
      final List<CashRegister> registers = const [],
      this.selectedRegister,
      this.errorMessage,
      this.successMessage})
      : _registers = registers;

  @override
  @JsonKey()
  final bool isLoading;
  final List<CashRegister> _registers;
  @override
  @JsonKey()
  List<CashRegister> get registers {
    if (_registers is EqualUnmodifiableListView) return _registers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_registers);
  }

  @override
  final CashRegister? selectedRegister;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of CashRegistersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashRegistersStateCopyWith<_CashRegistersState> get copyWith =>
      __$CashRegistersStateCopyWithImpl<_CashRegistersState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashRegistersState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality()
                .equals(other._registers, _registers) &&
            (identical(other.selectedRegister, selectedRegister) ||
                other.selectedRegister == selectedRegister) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      const DeepCollectionEquality().hash(_registers),
      selectedRegister,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'CashRegistersState(isLoading: $isLoading, registers: $registers, selectedRegister: $selectedRegister, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$CashRegistersStateCopyWith<$Res>
    implements $CashRegistersStateCopyWith<$Res> {
  factory _$CashRegistersStateCopyWith(
          _CashRegistersState value, $Res Function(_CashRegistersState) _then) =
      __$CashRegistersStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      List<CashRegister> registers,
      CashRegister? selectedRegister,
      String? errorMessage,
      String? successMessage});

  @override
  $CashRegisterCopyWith<$Res>? get selectedRegister;
}

/// @nodoc
class __$CashRegistersStateCopyWithImpl<$Res>
    implements _$CashRegistersStateCopyWith<$Res> {
  __$CashRegistersStateCopyWithImpl(this._self, this._then);

  final _CashRegistersState _self;
  final $Res Function(_CashRegistersState) _then;

  /// Create a copy of CashRegistersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? registers = null,
    Object? selectedRegister = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_CashRegistersState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      registers: null == registers
          ? _self._registers
          : registers // ignore: cast_nullable_to_non_nullable
              as List<CashRegister>,
      selectedRegister: freezed == selectedRegister
          ? _self.selectedRegister
          : selectedRegister // ignore: cast_nullable_to_non_nullable
              as CashRegister?,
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

  /// Create a copy of CashRegistersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashRegisterCopyWith<$Res>? get selectedRegister {
    if (_self.selectedRegister == null) {
      return null;
    }

    return $CashRegisterCopyWith<$Res>(_self.selectedRegister!, (value) {
      return _then(_self.copyWith(selectedRegister: value));
    });
  }
}

// dart format on
