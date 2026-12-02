// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_terminals_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosTerminalsState {
  List<PosTerminal> get terminals;
  PosTerminal? get selectedTerminal;
  bool get isLoading;
  bool get isWatching;
  bool get isSaving;
  bool get isDeleting;
  int? get storeId;
  bool get activeOnly;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of PosTerminalsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PosTerminalsStateCopyWith<PosTerminalsState> get copyWith =>
      _$PosTerminalsStateCopyWithImpl<PosTerminalsState>(
          this as PosTerminalsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PosTerminalsState &&
            const DeepCollectionEquality().equals(other.terminals, terminals) &&
            (identical(other.selectedTerminal, selectedTerminal) ||
                other.selectedTerminal == selectedTerminal) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(terminals),
      selectedTerminal,
      isLoading,
      isWatching,
      isSaving,
      isDeleting,
      storeId,
      activeOnly,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PosTerminalsState(terminals: $terminals, selectedTerminal: $selectedTerminal, isLoading: $isLoading, isWatching: $isWatching, isSaving: $isSaving, isDeleting: $isDeleting, storeId: $storeId, activeOnly: $activeOnly, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $PosTerminalsStateCopyWith<$Res> {
  factory $PosTerminalsStateCopyWith(
          PosTerminalsState value, $Res Function(PosTerminalsState) _then) =
      _$PosTerminalsStateCopyWithImpl;
  @useResult
  $Res call(
      {List<PosTerminal> terminals,
      PosTerminal? selectedTerminal,
      bool isLoading,
      bool isWatching,
      bool isSaving,
      bool isDeleting,
      int? storeId,
      bool activeOnly,
      String? errorMessage,
      String? successMessage});

  $PosTerminalCopyWith<$Res>? get selectedTerminal;
}

/// @nodoc
class _$PosTerminalsStateCopyWithImpl<$Res>
    implements $PosTerminalsStateCopyWith<$Res> {
  _$PosTerminalsStateCopyWithImpl(this._self, this._then);

  final PosTerminalsState _self;
  final $Res Function(PosTerminalsState) _then;

  /// Create a copy of PosTerminalsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? terminals = null,
    Object? selectedTerminal = freezed,
    Object? isLoading = null,
    Object? isWatching = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? storeId = freezed,
    Object? activeOnly = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      terminals: null == terminals
          ? _self.terminals
          : terminals // ignore: cast_nullable_to_non_nullable
              as List<PosTerminal>,
      selectedTerminal: freezed == selectedTerminal
          ? _self.selectedTerminal
          : selectedTerminal // ignore: cast_nullable_to_non_nullable
              as PosTerminal?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleting: null == isDeleting
          ? _self.isDeleting
          : isDeleting // ignore: cast_nullable_to_non_nullable
              as bool,
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of PosTerminalsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosTerminalCopyWith<$Res>? get selectedTerminal {
    if (_self.selectedTerminal == null) {
      return null;
    }

    return $PosTerminalCopyWith<$Res>(_self.selectedTerminal!, (value) {
      return _then(_self.copyWith(selectedTerminal: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PosTerminalsState].
extension PosTerminalsStatePatterns on PosTerminalsState {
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
    TResult Function(_PosTerminalsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosTerminalsState() when $default != null:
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
    TResult Function(_PosTerminalsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosTerminalsState():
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
    TResult? Function(_PosTerminalsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosTerminalsState() when $default != null:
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
            List<PosTerminal> terminals,
            PosTerminal? selectedTerminal,
            bool isLoading,
            bool isWatching,
            bool isSaving,
            bool isDeleting,
            int? storeId,
            bool activeOnly,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosTerminalsState() when $default != null:
        return $default(
            _that.terminals,
            _that.selectedTerminal,
            _that.isLoading,
            _that.isWatching,
            _that.isSaving,
            _that.isDeleting,
            _that.storeId,
            _that.activeOnly,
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
            List<PosTerminal> terminals,
            PosTerminal? selectedTerminal,
            bool isLoading,
            bool isWatching,
            bool isSaving,
            bool isDeleting,
            int? storeId,
            bool activeOnly,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosTerminalsState():
        return $default(
            _that.terminals,
            _that.selectedTerminal,
            _that.isLoading,
            _that.isWatching,
            _that.isSaving,
            _that.isDeleting,
            _that.storeId,
            _that.activeOnly,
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
            List<PosTerminal> terminals,
            PosTerminal? selectedTerminal,
            bool isLoading,
            bool isWatching,
            bool isSaving,
            bool isDeleting,
            int? storeId,
            bool activeOnly,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosTerminalsState() when $default != null:
        return $default(
            _that.terminals,
            _that.selectedTerminal,
            _that.isLoading,
            _that.isWatching,
            _that.isSaving,
            _that.isDeleting,
            _that.storeId,
            _that.activeOnly,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PosTerminalsState implements PosTerminalsState {
  const _PosTerminalsState(
      {final List<PosTerminal> terminals = const [],
      this.selectedTerminal,
      this.isLoading = false,
      this.isWatching = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.storeId,
      this.activeOnly = false,
      this.errorMessage,
      this.successMessage})
      : _terminals = terminals;

  final List<PosTerminal> _terminals;
  @override
  @JsonKey()
  List<PosTerminal> get terminals {
    if (_terminals is EqualUnmodifiableListView) return _terminals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_terminals);
  }

  @override
  final PosTerminal? selectedTerminal;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isWatching;
  @override
  @JsonKey()
  final bool isSaving;
  @override
  @JsonKey()
  final bool isDeleting;
  @override
  final int? storeId;
  @override
  @JsonKey()
  final bool activeOnly;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of PosTerminalsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PosTerminalsStateCopyWith<_PosTerminalsState> get copyWith =>
      __$PosTerminalsStateCopyWithImpl<_PosTerminalsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PosTerminalsState &&
            const DeepCollectionEquality()
                .equals(other._terminals, _terminals) &&
            (identical(other.selectedTerminal, selectedTerminal) ||
                other.selectedTerminal == selectedTerminal) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_terminals),
      selectedTerminal,
      isLoading,
      isWatching,
      isSaving,
      isDeleting,
      storeId,
      activeOnly,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PosTerminalsState(terminals: $terminals, selectedTerminal: $selectedTerminal, isLoading: $isLoading, isWatching: $isWatching, isSaving: $isSaving, isDeleting: $isDeleting, storeId: $storeId, activeOnly: $activeOnly, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$PosTerminalsStateCopyWith<$Res>
    implements $PosTerminalsStateCopyWith<$Res> {
  factory _$PosTerminalsStateCopyWith(
          _PosTerminalsState value, $Res Function(_PosTerminalsState) _then) =
      __$PosTerminalsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<PosTerminal> terminals,
      PosTerminal? selectedTerminal,
      bool isLoading,
      bool isWatching,
      bool isSaving,
      bool isDeleting,
      int? storeId,
      bool activeOnly,
      String? errorMessage,
      String? successMessage});

  @override
  $PosTerminalCopyWith<$Res>? get selectedTerminal;
}

/// @nodoc
class __$PosTerminalsStateCopyWithImpl<$Res>
    implements _$PosTerminalsStateCopyWith<$Res> {
  __$PosTerminalsStateCopyWithImpl(this._self, this._then);

  final _PosTerminalsState _self;
  final $Res Function(_PosTerminalsState) _then;

  /// Create a copy of PosTerminalsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? terminals = null,
    Object? selectedTerminal = freezed,
    Object? isLoading = null,
    Object? isWatching = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? storeId = freezed,
    Object? activeOnly = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_PosTerminalsState(
      terminals: null == terminals
          ? _self._terminals
          : terminals // ignore: cast_nullable_to_non_nullable
              as List<PosTerminal>,
      selectedTerminal: freezed == selectedTerminal
          ? _self.selectedTerminal
          : selectedTerminal // ignore: cast_nullable_to_non_nullable
              as PosTerminal?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleting: null == isDeleting
          ? _self.isDeleting
          : isDeleting // ignore: cast_nullable_to_non_nullable
              as bool,
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of PosTerminalsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosTerminalCopyWith<$Res>? get selectedTerminal {
    if (_self.selectedTerminal == null) {
      return null;
    }

    return $PosTerminalCopyWith<$Res>(_self.selectedTerminal!, (value) {
      return _then(_self.copyWith(selectedTerminal: value));
    });
  }
}

// dart format on
