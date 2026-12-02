// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_settings_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosSettingsState {
// Current settings
  PosSetting? get settings; // Current terminal
  int? get terminalId; // Loading
  bool get isLoading; // Saving
  bool get isSaving; // Updating
  bool get isUpdating; // Deleting
  bool get isDeleting; // Watching
  bool get isWatching; // Error
  String? get errorMessage; // Success
  String? get successMessage;

  /// Create a copy of PosSettingsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PosSettingsStateCopyWith<PosSettingsState> get copyWith =>
      _$PosSettingsStateCopyWithImpl<PosSettingsState>(
          this as PosSettingsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PosSettingsState &&
            (identical(other.settings, settings) ||
                other.settings == settings) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isUpdating, isUpdating) ||
                other.isUpdating == isUpdating) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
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
      settings,
      terminalId,
      isLoading,
      isSaving,
      isUpdating,
      isDeleting,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PosSettingsState(settings: $settings, terminalId: $terminalId, isLoading: $isLoading, isSaving: $isSaving, isUpdating: $isUpdating, isDeleting: $isDeleting, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $PosSettingsStateCopyWith<$Res> {
  factory $PosSettingsStateCopyWith(
          PosSettingsState value, $Res Function(PosSettingsState) _then) =
      _$PosSettingsStateCopyWithImpl;
  @useResult
  $Res call(
      {PosSetting? settings,
      int? terminalId,
      bool isLoading,
      bool isSaving,
      bool isUpdating,
      bool isDeleting,
      bool isWatching,
      String? errorMessage,
      String? successMessage});

  $PosSettingCopyWith<$Res>? get settings;
}

/// @nodoc
class _$PosSettingsStateCopyWithImpl<$Res>
    implements $PosSettingsStateCopyWith<$Res> {
  _$PosSettingsStateCopyWithImpl(this._self, this._then);

  final PosSettingsState _self;
  final $Res Function(PosSettingsState) _then;

  /// Create a copy of PosSettingsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? settings = freezed,
    Object? terminalId = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isUpdating = null,
    Object? isDeleting = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      settings: freezed == settings
          ? _self.settings
          : settings // ignore: cast_nullable_to_non_nullable
              as PosSetting?,
      terminalId: freezed == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isUpdating: null == isUpdating
          ? _self.isUpdating
          : isUpdating // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleting: null == isDeleting
          ? _self.isDeleting
          : isDeleting // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of PosSettingsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosSettingCopyWith<$Res>? get settings {
    if (_self.settings == null) {
      return null;
    }

    return $PosSettingCopyWith<$Res>(_self.settings!, (value) {
      return _then(_self.copyWith(settings: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PosSettingsState].
extension PosSettingsStatePatterns on PosSettingsState {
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
    TResult Function(_PosSettingsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosSettingsState() when $default != null:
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
    TResult Function(_PosSettingsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosSettingsState():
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
    TResult? Function(_PosSettingsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosSettingsState() when $default != null:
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
            PosSetting? settings,
            int? terminalId,
            bool isLoading,
            bool isSaving,
            bool isUpdating,
            bool isDeleting,
            bool isWatching,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosSettingsState() when $default != null:
        return $default(
            _that.settings,
            _that.terminalId,
            _that.isLoading,
            _that.isSaving,
            _that.isUpdating,
            _that.isDeleting,
            _that.isWatching,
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
            PosSetting? settings,
            int? terminalId,
            bool isLoading,
            bool isSaving,
            bool isUpdating,
            bool isDeleting,
            bool isWatching,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosSettingsState():
        return $default(
            _that.settings,
            _that.terminalId,
            _that.isLoading,
            _that.isSaving,
            _that.isUpdating,
            _that.isDeleting,
            _that.isWatching,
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
            PosSetting? settings,
            int? terminalId,
            bool isLoading,
            bool isSaving,
            bool isUpdating,
            bool isDeleting,
            bool isWatching,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosSettingsState() when $default != null:
        return $default(
            _that.settings,
            _that.terminalId,
            _that.isLoading,
            _that.isSaving,
            _that.isUpdating,
            _that.isDeleting,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PosSettingsState implements PosSettingsState {
  const _PosSettingsState(
      {this.settings,
      this.terminalId,
      this.isLoading = false,
      this.isSaving = false,
      this.isUpdating = false,
      this.isDeleting = false,
      this.isWatching = false,
      this.errorMessage,
      this.successMessage});

// Current settings
  @override
  final PosSetting? settings;
// Current terminal
  @override
  final int? terminalId;
// Loading
  @override
  @JsonKey()
  final bool isLoading;
// Saving
  @override
  @JsonKey()
  final bool isSaving;
// Updating
  @override
  @JsonKey()
  final bool isUpdating;
// Deleting
  @override
  @JsonKey()
  final bool isDeleting;
// Watching
  @override
  @JsonKey()
  final bool isWatching;
// Error
  @override
  final String? errorMessage;
// Success
  @override
  final String? successMessage;

  /// Create a copy of PosSettingsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PosSettingsStateCopyWith<_PosSettingsState> get copyWith =>
      __$PosSettingsStateCopyWithImpl<_PosSettingsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PosSettingsState &&
            (identical(other.settings, settings) ||
                other.settings == settings) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isUpdating, isUpdating) ||
                other.isUpdating == isUpdating) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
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
      settings,
      terminalId,
      isLoading,
      isSaving,
      isUpdating,
      isDeleting,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PosSettingsState(settings: $settings, terminalId: $terminalId, isLoading: $isLoading, isSaving: $isSaving, isUpdating: $isUpdating, isDeleting: $isDeleting, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$PosSettingsStateCopyWith<$Res>
    implements $PosSettingsStateCopyWith<$Res> {
  factory _$PosSettingsStateCopyWith(
          _PosSettingsState value, $Res Function(_PosSettingsState) _then) =
      __$PosSettingsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {PosSetting? settings,
      int? terminalId,
      bool isLoading,
      bool isSaving,
      bool isUpdating,
      bool isDeleting,
      bool isWatching,
      String? errorMessage,
      String? successMessage});

  @override
  $PosSettingCopyWith<$Res>? get settings;
}

/// @nodoc
class __$PosSettingsStateCopyWithImpl<$Res>
    implements _$PosSettingsStateCopyWith<$Res> {
  __$PosSettingsStateCopyWithImpl(this._self, this._then);

  final _PosSettingsState _self;
  final $Res Function(_PosSettingsState) _then;

  /// Create a copy of PosSettingsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? settings = freezed,
    Object? terminalId = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isUpdating = null,
    Object? isDeleting = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_PosSettingsState(
      settings: freezed == settings
          ? _self.settings
          : settings // ignore: cast_nullable_to_non_nullable
              as PosSetting?,
      terminalId: freezed == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isUpdating: null == isUpdating
          ? _self.isUpdating
          : isUpdating // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleting: null == isDeleting
          ? _self.isDeleting
          : isDeleting // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of PosSettingsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosSettingCopyWith<$Res>? get settings {
    if (_self.settings == null) {
      return null;
    }

    return $PosSettingCopyWith<$Res>(_self.settings!, (value) {
      return _then(_self.copyWith(settings: value));
    });
  }
}

// dart format on
