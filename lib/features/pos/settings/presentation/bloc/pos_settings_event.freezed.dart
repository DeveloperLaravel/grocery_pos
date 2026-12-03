// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_settings_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosSettingsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PosSettingsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PosSettingsEvent()';
  }
}

/// @nodoc
class $PosSettingsEventCopyWith<$Res> {
  $PosSettingsEventCopyWith(
      PosSettingsEvent _, $Res Function(PosSettingsEvent) __);
}

/// Adds pattern-matching-related methods to [PosSettingsEvent].
extension PosSettingsEventPatterns on PosSettingsEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadPosSettings value)? load,
    TResult Function(WatchPosSettings value)? watch,
    TResult Function(PosSettingsStreamUpdated value)? streamUpdated,
    TResult Function(PosSettingsWatchFailed value)? watchFailed,
    TResult Function(SavePosSettingsRequested value)? save,
    TResult Function(UpdatePosSettingsRequested value)? update,
    TResult Function(DeletePosSettingsRequested value)? delete,
    TResult Function(StopWatchingPosSettings value)? stopWatching,
    TResult Function(ClearPosSettingsMessages value)? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadPosSettings() when load != null:
        return load(_that);
      case WatchPosSettings() when watch != null:
        return watch(_that);
      case PosSettingsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that);
      case PosSettingsWatchFailed() when watchFailed != null:
        return watchFailed(_that);
      case SavePosSettingsRequested() when save != null:
        return save(_that);
      case UpdatePosSettingsRequested() when update != null:
        return update(_that);
      case DeletePosSettingsRequested() when delete != null:
        return delete(_that);
      case StopWatchingPosSettings() when stopWatching != null:
        return stopWatching(_that);
      case ClearPosSettingsMessages() when clearMessages != null:
        return clearMessages(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(LoadPosSettings value) load,
    required TResult Function(WatchPosSettings value) watch,
    required TResult Function(PosSettingsStreamUpdated value) streamUpdated,
    required TResult Function(PosSettingsWatchFailed value) watchFailed,
    required TResult Function(SavePosSettingsRequested value) save,
    required TResult Function(UpdatePosSettingsRequested value) update,
    required TResult Function(DeletePosSettingsRequested value) delete,
    required TResult Function(StopWatchingPosSettings value) stopWatching,
    required TResult Function(ClearPosSettingsMessages value) clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPosSettings():
        return load(_that);
      case WatchPosSettings():
        return watch(_that);
      case PosSettingsStreamUpdated():
        return streamUpdated(_that);
      case PosSettingsWatchFailed():
        return watchFailed(_that);
      case SavePosSettingsRequested():
        return save(_that);
      case UpdatePosSettingsRequested():
        return update(_that);
      case DeletePosSettingsRequested():
        return delete(_that);
      case StopWatchingPosSettings():
        return stopWatching(_that);
      case ClearPosSettingsMessages():
        return clearMessages(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadPosSettings value)? load,
    TResult? Function(WatchPosSettings value)? watch,
    TResult? Function(PosSettingsStreamUpdated value)? streamUpdated,
    TResult? Function(PosSettingsWatchFailed value)? watchFailed,
    TResult? Function(SavePosSettingsRequested value)? save,
    TResult? Function(UpdatePosSettingsRequested value)? update,
    TResult? Function(DeletePosSettingsRequested value)? delete,
    TResult? Function(StopWatchingPosSettings value)? stopWatching,
    TResult? Function(ClearPosSettingsMessages value)? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPosSettings() when load != null:
        return load(_that);
      case WatchPosSettings() when watch != null:
        return watch(_that);
      case PosSettingsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that);
      case PosSettingsWatchFailed() when watchFailed != null:
        return watchFailed(_that);
      case SavePosSettingsRequested() when save != null:
        return save(_that);
      case UpdatePosSettingsRequested() when update != null:
        return update(_that);
      case DeletePosSettingsRequested() when delete != null:
        return delete(_that);
      case StopWatchingPosSettings() when stopWatching != null:
        return stopWatching(_that);
      case ClearPosSettingsMessages() when clearMessages != null:
        return clearMessages(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int terminalId)? load,
    TResult Function(int terminalId)? watch,
    TResult Function(PosSetting? settings)? streamUpdated,
    TResult Function(String message)? watchFailed,
    TResult Function(PosSetting settings)? save,
    TResult Function(PosSetting settings)? update,
    TResult Function(int terminalId)? delete,
    TResult Function()? stopWatching,
    TResult Function()? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadPosSettings() when load != null:
        return load(_that.terminalId);
      case WatchPosSettings() when watch != null:
        return watch(_that.terminalId);
      case PosSettingsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that.settings);
      case PosSettingsWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case SavePosSettingsRequested() when save != null:
        return save(_that.settings);
      case UpdatePosSettingsRequested() when update != null:
        return update(_that.settings);
      case DeletePosSettingsRequested() when delete != null:
        return delete(_that.terminalId);
      case StopWatchingPosSettings() when stopWatching != null:
        return stopWatching();
      case ClearPosSettingsMessages() when clearMessages != null:
        return clearMessages();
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
  TResult when<TResult extends Object?>({
    required TResult Function(int terminalId) load,
    required TResult Function(int terminalId) watch,
    required TResult Function(PosSetting? settings) streamUpdated,
    required TResult Function(String message) watchFailed,
    required TResult Function(PosSetting settings) save,
    required TResult Function(PosSetting settings) update,
    required TResult Function(int terminalId) delete,
    required TResult Function() stopWatching,
    required TResult Function() clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPosSettings():
        return load(_that.terminalId);
      case WatchPosSettings():
        return watch(_that.terminalId);
      case PosSettingsStreamUpdated():
        return streamUpdated(_that.settings);
      case PosSettingsWatchFailed():
        return watchFailed(_that.message);
      case SavePosSettingsRequested():
        return save(_that.settings);
      case UpdatePosSettingsRequested():
        return update(_that.settings);
      case DeletePosSettingsRequested():
        return delete(_that.terminalId);
      case StopWatchingPosSettings():
        return stopWatching();
      case ClearPosSettingsMessages():
        return clearMessages();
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int terminalId)? load,
    TResult? Function(int terminalId)? watch,
    TResult? Function(PosSetting? settings)? streamUpdated,
    TResult? Function(String message)? watchFailed,
    TResult? Function(PosSetting settings)? save,
    TResult? Function(PosSetting settings)? update,
    TResult? Function(int terminalId)? delete,
    TResult? Function()? stopWatching,
    TResult? Function()? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPosSettings() when load != null:
        return load(_that.terminalId);
      case WatchPosSettings() when watch != null:
        return watch(_that.terminalId);
      case PosSettingsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that.settings);
      case PosSettingsWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case SavePosSettingsRequested() when save != null:
        return save(_that.settings);
      case UpdatePosSettingsRequested() when update != null:
        return update(_that.settings);
      case DeletePosSettingsRequested() when delete != null:
        return delete(_that.terminalId);
      case StopWatchingPosSettings() when stopWatching != null:
        return stopWatching();
      case ClearPosSettingsMessages() when clearMessages != null:
        return clearMessages();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadPosSettings implements PosSettingsEvent {
  const LoadPosSettings({required this.terminalId});

  final int terminalId;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadPosSettingsCopyWith<LoadPosSettings> get copyWith =>
      _$LoadPosSettingsCopyWithImpl<LoadPosSettings>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadPosSettings &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, terminalId);

  @override
  String toString() {
    return 'PosSettingsEvent.load(terminalId: $terminalId)';
  }
}

/// @nodoc
abstract mixin class $LoadPosSettingsCopyWith<$Res>
    implements $PosSettingsEventCopyWith<$Res> {
  factory $LoadPosSettingsCopyWith(
          LoadPosSettings value, $Res Function(LoadPosSettings) _then) =
      _$LoadPosSettingsCopyWithImpl;
  @useResult
  $Res call({int terminalId});
}

/// @nodoc
class _$LoadPosSettingsCopyWithImpl<$Res>
    implements $LoadPosSettingsCopyWith<$Res> {
  _$LoadPosSettingsCopyWithImpl(this._self, this._then);

  final LoadPosSettings _self;
  final $Res Function(LoadPosSettings) _then;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? terminalId = null,
  }) {
    return _then(LoadPosSettings(
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchPosSettings implements PosSettingsEvent {
  const WatchPosSettings({required this.terminalId});

  final int terminalId;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchPosSettingsCopyWith<WatchPosSettings> get copyWith =>
      _$WatchPosSettingsCopyWithImpl<WatchPosSettings>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchPosSettings &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, terminalId);

  @override
  String toString() {
    return 'PosSettingsEvent.watch(terminalId: $terminalId)';
  }
}

/// @nodoc
abstract mixin class $WatchPosSettingsCopyWith<$Res>
    implements $PosSettingsEventCopyWith<$Res> {
  factory $WatchPosSettingsCopyWith(
          WatchPosSettings value, $Res Function(WatchPosSettings) _then) =
      _$WatchPosSettingsCopyWithImpl;
  @useResult
  $Res call({int terminalId});
}

/// @nodoc
class _$WatchPosSettingsCopyWithImpl<$Res>
    implements $WatchPosSettingsCopyWith<$Res> {
  _$WatchPosSettingsCopyWithImpl(this._self, this._then);

  final WatchPosSettings _self;
  final $Res Function(WatchPosSettings) _then;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? terminalId = null,
  }) {
    return _then(WatchPosSettings(
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PosSettingsStreamUpdated implements PosSettingsEvent {
  const PosSettingsStreamUpdated({required this.settings});

  final PosSetting? settings;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PosSettingsStreamUpdatedCopyWith<PosSettingsStreamUpdated> get copyWith =>
      _$PosSettingsStreamUpdatedCopyWithImpl<PosSettingsStreamUpdated>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PosSettingsStreamUpdated &&
            (identical(other.settings, settings) ||
                other.settings == settings));
  }

  @override
  int get hashCode => Object.hash(runtimeType, settings);

  @override
  String toString() {
    return 'PosSettingsEvent.streamUpdated(settings: $settings)';
  }
}

/// @nodoc
abstract mixin class $PosSettingsStreamUpdatedCopyWith<$Res>
    implements $PosSettingsEventCopyWith<$Res> {
  factory $PosSettingsStreamUpdatedCopyWith(PosSettingsStreamUpdated value,
          $Res Function(PosSettingsStreamUpdated) _then) =
      _$PosSettingsStreamUpdatedCopyWithImpl;
  @useResult
  $Res call({PosSetting? settings});

  $PosSettingCopyWith<$Res>? get settings;
}

/// @nodoc
class _$PosSettingsStreamUpdatedCopyWithImpl<$Res>
    implements $PosSettingsStreamUpdatedCopyWith<$Res> {
  _$PosSettingsStreamUpdatedCopyWithImpl(this._self, this._then);

  final PosSettingsStreamUpdated _self;
  final $Res Function(PosSettingsStreamUpdated) _then;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? settings = freezed,
  }) {
    return _then(PosSettingsStreamUpdated(
      settings: freezed == settings
          ? _self.settings
          : settings // ignore: cast_nullable_to_non_nullable
              as PosSetting?,
    ));
  }

  /// Create a copy of PosSettingsEvent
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

/// @nodoc

class PosSettingsWatchFailed implements PosSettingsEvent {
  const PosSettingsWatchFailed({required this.message});

  final String message;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PosSettingsWatchFailedCopyWith<PosSettingsWatchFailed> get copyWith =>
      _$PosSettingsWatchFailedCopyWithImpl<PosSettingsWatchFailed>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PosSettingsWatchFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'PosSettingsEvent.watchFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $PosSettingsWatchFailedCopyWith<$Res>
    implements $PosSettingsEventCopyWith<$Res> {
  factory $PosSettingsWatchFailedCopyWith(PosSettingsWatchFailed value,
          $Res Function(PosSettingsWatchFailed) _then) =
      _$PosSettingsWatchFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$PosSettingsWatchFailedCopyWithImpl<$Res>
    implements $PosSettingsWatchFailedCopyWith<$Res> {
  _$PosSettingsWatchFailedCopyWithImpl(this._self, this._then);

  final PosSettingsWatchFailed _self;
  final $Res Function(PosSettingsWatchFailed) _then;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(PosSettingsWatchFailed(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SavePosSettingsRequested implements PosSettingsEvent {
  const SavePosSettingsRequested({required this.settings});

  final PosSetting settings;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SavePosSettingsRequestedCopyWith<SavePosSettingsRequested> get copyWith =>
      _$SavePosSettingsRequestedCopyWithImpl<SavePosSettingsRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SavePosSettingsRequested &&
            (identical(other.settings, settings) ||
                other.settings == settings));
  }

  @override
  int get hashCode => Object.hash(runtimeType, settings);

  @override
  String toString() {
    return 'PosSettingsEvent.save(settings: $settings)';
  }
}

/// @nodoc
abstract mixin class $SavePosSettingsRequestedCopyWith<$Res>
    implements $PosSettingsEventCopyWith<$Res> {
  factory $SavePosSettingsRequestedCopyWith(SavePosSettingsRequested value,
          $Res Function(SavePosSettingsRequested) _then) =
      _$SavePosSettingsRequestedCopyWithImpl;
  @useResult
  $Res call({PosSetting settings});

  $PosSettingCopyWith<$Res> get settings;
}

/// @nodoc
class _$SavePosSettingsRequestedCopyWithImpl<$Res>
    implements $SavePosSettingsRequestedCopyWith<$Res> {
  _$SavePosSettingsRequestedCopyWithImpl(this._self, this._then);

  final SavePosSettingsRequested _self;
  final $Res Function(SavePosSettingsRequested) _then;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? settings = null,
  }) {
    return _then(SavePosSettingsRequested(
      settings: null == settings
          ? _self.settings
          : settings // ignore: cast_nullable_to_non_nullable
              as PosSetting,
    ));
  }

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosSettingCopyWith<$Res> get settings {
    return $PosSettingCopyWith<$Res>(_self.settings, (value) {
      return _then(_self.copyWith(settings: value));
    });
  }
}

/// @nodoc

class UpdatePosSettingsRequested implements PosSettingsEvent {
  const UpdatePosSettingsRequested({required this.settings});

  final PosSetting settings;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePosSettingsRequestedCopyWith<UpdatePosSettingsRequested>
      get copyWith =>
          _$UpdatePosSettingsRequestedCopyWithImpl<UpdatePosSettingsRequested>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePosSettingsRequested &&
            (identical(other.settings, settings) ||
                other.settings == settings));
  }

  @override
  int get hashCode => Object.hash(runtimeType, settings);

  @override
  String toString() {
    return 'PosSettingsEvent.update(settings: $settings)';
  }
}

/// @nodoc
abstract mixin class $UpdatePosSettingsRequestedCopyWith<$Res>
    implements $PosSettingsEventCopyWith<$Res> {
  factory $UpdatePosSettingsRequestedCopyWith(UpdatePosSettingsRequested value,
          $Res Function(UpdatePosSettingsRequested) _then) =
      _$UpdatePosSettingsRequestedCopyWithImpl;
  @useResult
  $Res call({PosSetting settings});

  $PosSettingCopyWith<$Res> get settings;
}

/// @nodoc
class _$UpdatePosSettingsRequestedCopyWithImpl<$Res>
    implements $UpdatePosSettingsRequestedCopyWith<$Res> {
  _$UpdatePosSettingsRequestedCopyWithImpl(this._self, this._then);

  final UpdatePosSettingsRequested _self;
  final $Res Function(UpdatePosSettingsRequested) _then;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? settings = null,
  }) {
    return _then(UpdatePosSettingsRequested(
      settings: null == settings
          ? _self.settings
          : settings // ignore: cast_nullable_to_non_nullable
              as PosSetting,
    ));
  }

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosSettingCopyWith<$Res> get settings {
    return $PosSettingCopyWith<$Res>(_self.settings, (value) {
      return _then(_self.copyWith(settings: value));
    });
  }
}

/// @nodoc

class DeletePosSettingsRequested implements PosSettingsEvent {
  const DeletePosSettingsRequested({required this.terminalId});

  final int terminalId;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeletePosSettingsRequestedCopyWith<DeletePosSettingsRequested>
      get copyWith =>
          _$DeletePosSettingsRequestedCopyWithImpl<DeletePosSettingsRequested>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeletePosSettingsRequested &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, terminalId);

  @override
  String toString() {
    return 'PosSettingsEvent.delete(terminalId: $terminalId)';
  }
}

/// @nodoc
abstract mixin class $DeletePosSettingsRequestedCopyWith<$Res>
    implements $PosSettingsEventCopyWith<$Res> {
  factory $DeletePosSettingsRequestedCopyWith(DeletePosSettingsRequested value,
          $Res Function(DeletePosSettingsRequested) _then) =
      _$DeletePosSettingsRequestedCopyWithImpl;
  @useResult
  $Res call({int terminalId});
}

/// @nodoc
class _$DeletePosSettingsRequestedCopyWithImpl<$Res>
    implements $DeletePosSettingsRequestedCopyWith<$Res> {
  _$DeletePosSettingsRequestedCopyWithImpl(this._self, this._then);

  final DeletePosSettingsRequested _self;
  final $Res Function(DeletePosSettingsRequested) _then;

  /// Create a copy of PosSettingsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? terminalId = null,
  }) {
    return _then(DeletePosSettingsRequested(
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class StopWatchingPosSettings implements PosSettingsEvent {
  const StopWatchingPosSettings();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StopWatchingPosSettings);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PosSettingsEvent.stopWatching()';
  }
}

/// @nodoc

class ClearPosSettingsMessages implements PosSettingsEvent {
  const ClearPosSettingsMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearPosSettingsMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PosSettingsEvent.clearMessages()';
  }
}

// dart format on
