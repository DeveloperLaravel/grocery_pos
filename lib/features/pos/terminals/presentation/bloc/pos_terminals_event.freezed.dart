// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_terminals_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosTerminalsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PosTerminalsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PosTerminalsEvent()';
  }
}

/// @nodoc
class $PosTerminalsEventCopyWith<$Res> {
  $PosTerminalsEventCopyWith(
      PosTerminalsEvent _, $Res Function(PosTerminalsEvent) __);
}

/// Adds pattern-matching-related methods to [PosTerminalsEvent].
extension PosTerminalsEventPatterns on PosTerminalsEvent {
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
    TResult Function(_Load value)? load,
    TResult Function(_Watch value)? watch,
    TResult Function(_StopWatching value)? stopWatching,
    TResult Function(_GetById value)? getById,
    TResult Function(_GetByCode value)? getByCode,
    TResult Function(_GetByDeviceId value)? getByDeviceId,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_SetActive value)? setActive,
    TResult Function(_SetDefault value)? setDefault,
    TResult Function(_Delete value)? delete,
    TResult Function(_WatchData value)? watchData,
    TResult Function(_WatchError value)? watchError,
    TResult Function(_ClearMessages value)? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Load() when load != null:
        return load(_that);
      case _Watch() when watch != null:
        return watch(_that);
      case _StopWatching() when stopWatching != null:
        return stopWatching(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _GetByCode() when getByCode != null:
        return getByCode(_that);
      case _GetByDeviceId() when getByDeviceId != null:
        return getByDeviceId(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _SetActive() when setActive != null:
        return setActive(_that);
      case _SetDefault() when setDefault != null:
        return setDefault(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _WatchData() when watchData != null:
        return watchData(_that);
      case _WatchError() when watchError != null:
        return watchError(_that);
      case _ClearMessages() when clearMessages != null:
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
    required TResult Function(_Load value) load,
    required TResult Function(_Watch value) watch,
    required TResult Function(_StopWatching value) stopWatching,
    required TResult Function(_GetById value) getById,
    required TResult Function(_GetByCode value) getByCode,
    required TResult Function(_GetByDeviceId value) getByDeviceId,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_SetActive value) setActive,
    required TResult Function(_SetDefault value) setDefault,
    required TResult Function(_Delete value) delete,
    required TResult Function(_WatchData value) watchData,
    required TResult Function(_WatchError value) watchError,
    required TResult Function(_ClearMessages value) clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case _Load():
        return load(_that);
      case _Watch():
        return watch(_that);
      case _StopWatching():
        return stopWatching(_that);
      case _GetById():
        return getById(_that);
      case _GetByCode():
        return getByCode(_that);
      case _GetByDeviceId():
        return getByDeviceId(_that);
      case _Create():
        return create(_that);
      case _Update():
        return update(_that);
      case _SetActive():
        return setActive(_that);
      case _SetDefault():
        return setDefault(_that);
      case _Delete():
        return delete(_that);
      case _WatchData():
        return watchData(_that);
      case _WatchError():
        return watchError(_that);
      case _ClearMessages():
        return clearMessages(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Load value)? load,
    TResult? Function(_Watch value)? watch,
    TResult? Function(_StopWatching value)? stopWatching,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_GetByCode value)? getByCode,
    TResult? Function(_GetByDeviceId value)? getByDeviceId,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_SetActive value)? setActive,
    TResult? Function(_SetDefault value)? setDefault,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_WatchData value)? watchData,
    TResult? Function(_WatchError value)? watchError,
    TResult? Function(_ClearMessages value)? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case _Load() when load != null:
        return load(_that);
      case _Watch() when watch != null:
        return watch(_that);
      case _StopWatching() when stopWatching != null:
        return stopWatching(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _GetByCode() when getByCode != null:
        return getByCode(_that);
      case _GetByDeviceId() when getByDeviceId != null:
        return getByDeviceId(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _SetActive() when setActive != null:
        return setActive(_that);
      case _SetDefault() when setDefault != null:
        return setDefault(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _WatchData() when watchData != null:
        return watchData(_that);
      case _WatchError() when watchError != null:
        return watchError(_that);
      case _ClearMessages() when clearMessages != null:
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
    TResult Function(int? storeId, bool activeOnly)? load,
    TResult Function(int? storeId, bool activeOnly)? watch,
    TResult Function()? stopWatching,
    TResult Function(int id)? getById,
    TResult Function(String code)? getByCode,
    TResult Function(String deviceId)? getByDeviceId,
    TResult Function(
            int storeId,
            String terminalCode,
            String name,
            String? deviceId,
            String? description,
            String? deviceName,
            String? operatingSystem,
            String? appVersion,
            bool isActive,
            bool isDefault,
            int? createdBy,
            String? notes)?
        create,
    TResult Function(PosTerminal terminal)? update,
    TResult Function(int id, bool isActive)? setActive,
    TResult Function(int storeId, int terminalId)? setDefault,
    TResult Function(int id)? delete,
    TResult Function(List<PosTerminal> terminals)? watchData,
    TResult Function(String message)? watchError,
    TResult Function()? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Load() when load != null:
        return load(_that.storeId, _that.activeOnly);
      case _Watch() when watch != null:
        return watch(_that.storeId, _that.activeOnly);
      case _StopWatching() when stopWatching != null:
        return stopWatching();
      case _GetById() when getById != null:
        return getById(_that.id);
      case _GetByCode() when getByCode != null:
        return getByCode(_that.code);
      case _GetByDeviceId() when getByDeviceId != null:
        return getByDeviceId(_that.deviceId);
      case _Create() when create != null:
        return create(
            _that.storeId,
            _that.terminalCode,
            _that.name,
            _that.deviceId,
            _that.description,
            _that.deviceName,
            _that.operatingSystem,
            _that.appVersion,
            _that.isActive,
            _that.isDefault,
            _that.createdBy,
            _that.notes);
      case _Update() when update != null:
        return update(_that.terminal);
      case _SetActive() when setActive != null:
        return setActive(_that.id, _that.isActive);
      case _SetDefault() when setDefault != null:
        return setDefault(_that.storeId, _that.terminalId);
      case _Delete() when delete != null:
        return delete(_that.id);
      case _WatchData() when watchData != null:
        return watchData(_that.terminals);
      case _WatchError() when watchError != null:
        return watchError(_that.message);
      case _ClearMessages() when clearMessages != null:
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
    required TResult Function(int? storeId, bool activeOnly) load,
    required TResult Function(int? storeId, bool activeOnly) watch,
    required TResult Function() stopWatching,
    required TResult Function(int id) getById,
    required TResult Function(String code) getByCode,
    required TResult Function(String deviceId) getByDeviceId,
    required TResult Function(
            int storeId,
            String terminalCode,
            String name,
            String? deviceId,
            String? description,
            String? deviceName,
            String? operatingSystem,
            String? appVersion,
            bool isActive,
            bool isDefault,
            int? createdBy,
            String? notes)
        create,
    required TResult Function(PosTerminal terminal) update,
    required TResult Function(int id, bool isActive) setActive,
    required TResult Function(int storeId, int terminalId) setDefault,
    required TResult Function(int id) delete,
    required TResult Function(List<PosTerminal> terminals) watchData,
    required TResult Function(String message) watchError,
    required TResult Function() clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case _Load():
        return load(_that.storeId, _that.activeOnly);
      case _Watch():
        return watch(_that.storeId, _that.activeOnly);
      case _StopWatching():
        return stopWatching();
      case _GetById():
        return getById(_that.id);
      case _GetByCode():
        return getByCode(_that.code);
      case _GetByDeviceId():
        return getByDeviceId(_that.deviceId);
      case _Create():
        return create(
            _that.storeId,
            _that.terminalCode,
            _that.name,
            _that.deviceId,
            _that.description,
            _that.deviceName,
            _that.operatingSystem,
            _that.appVersion,
            _that.isActive,
            _that.isDefault,
            _that.createdBy,
            _that.notes);
      case _Update():
        return update(_that.terminal);
      case _SetActive():
        return setActive(_that.id, _that.isActive);
      case _SetDefault():
        return setDefault(_that.storeId, _that.terminalId);
      case _Delete():
        return delete(_that.id);
      case _WatchData():
        return watchData(_that.terminals);
      case _WatchError():
        return watchError(_that.message);
      case _ClearMessages():
        return clearMessages();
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? storeId, bool activeOnly)? load,
    TResult? Function(int? storeId, bool activeOnly)? watch,
    TResult? Function()? stopWatching,
    TResult? Function(int id)? getById,
    TResult? Function(String code)? getByCode,
    TResult? Function(String deviceId)? getByDeviceId,
    TResult? Function(
            int storeId,
            String terminalCode,
            String name,
            String? deviceId,
            String? description,
            String? deviceName,
            String? operatingSystem,
            String? appVersion,
            bool isActive,
            bool isDefault,
            int? createdBy,
            String? notes)?
        create,
    TResult? Function(PosTerminal terminal)? update,
    TResult? Function(int id, bool isActive)? setActive,
    TResult? Function(int storeId, int terminalId)? setDefault,
    TResult? Function(int id)? delete,
    TResult? Function(List<PosTerminal> terminals)? watchData,
    TResult? Function(String message)? watchError,
    TResult? Function()? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case _Load() when load != null:
        return load(_that.storeId, _that.activeOnly);
      case _Watch() when watch != null:
        return watch(_that.storeId, _that.activeOnly);
      case _StopWatching() when stopWatching != null:
        return stopWatching();
      case _GetById() when getById != null:
        return getById(_that.id);
      case _GetByCode() when getByCode != null:
        return getByCode(_that.code);
      case _GetByDeviceId() when getByDeviceId != null:
        return getByDeviceId(_that.deviceId);
      case _Create() when create != null:
        return create(
            _that.storeId,
            _that.terminalCode,
            _that.name,
            _that.deviceId,
            _that.description,
            _that.deviceName,
            _that.operatingSystem,
            _that.appVersion,
            _that.isActive,
            _that.isDefault,
            _that.createdBy,
            _that.notes);
      case _Update() when update != null:
        return update(_that.terminal);
      case _SetActive() when setActive != null:
        return setActive(_that.id, _that.isActive);
      case _SetDefault() when setDefault != null:
        return setDefault(_that.storeId, _that.terminalId);
      case _Delete() when delete != null:
        return delete(_that.id);
      case _WatchData() when watchData != null:
        return watchData(_that.terminals);
      case _WatchError() when watchError != null:
        return watchError(_that.message);
      case _ClearMessages() when clearMessages != null:
        return clearMessages();
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Load implements PosTerminalsEvent {
  const _Load({this.storeId, this.activeOnly = false});

  final int? storeId;
  @JsonKey()
  final bool activeOnly;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoadCopyWith<_Load> get copyWith =>
      __$LoadCopyWithImpl<_Load>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Load &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, activeOnly);

  @override
  String toString() {
    return 'PosTerminalsEvent.load(storeId: $storeId, activeOnly: $activeOnly)';
  }
}

/// @nodoc
abstract mixin class _$LoadCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$LoadCopyWith(_Load value, $Res Function(_Load) _then) =
      __$LoadCopyWithImpl;
  @useResult
  $Res call({int? storeId, bool activeOnly});
}

/// @nodoc
class __$LoadCopyWithImpl<$Res> implements _$LoadCopyWith<$Res> {
  __$LoadCopyWithImpl(this._self, this._then);

  final _Load _self;
  final $Res Function(_Load) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = freezed,
    Object? activeOnly = null,
  }) {
    return _then(_Load(
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _Watch implements PosTerminalsEvent {
  const _Watch({this.storeId, this.activeOnly = false});

  final int? storeId;
  @JsonKey()
  final bool activeOnly;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WatchCopyWith<_Watch> get copyWith =>
      __$WatchCopyWithImpl<_Watch>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Watch &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, activeOnly);

  @override
  String toString() {
    return 'PosTerminalsEvent.watch(storeId: $storeId, activeOnly: $activeOnly)';
  }
}

/// @nodoc
abstract mixin class _$WatchCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$WatchCopyWith(_Watch value, $Res Function(_Watch) _then) =
      __$WatchCopyWithImpl;
  @useResult
  $Res call({int? storeId, bool activeOnly});
}

/// @nodoc
class __$WatchCopyWithImpl<$Res> implements _$WatchCopyWith<$Res> {
  __$WatchCopyWithImpl(this._self, this._then);

  final _Watch _self;
  final $Res Function(_Watch) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = freezed,
    Object? activeOnly = null,
  }) {
    return _then(_Watch(
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _StopWatching implements PosTerminalsEvent {
  const _StopWatching();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _StopWatching);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PosTerminalsEvent.stopWatching()';
  }
}

/// @nodoc

class _GetById implements PosTerminalsEvent {
  const _GetById({required this.id});

  final int id;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetByIdCopyWith<_GetById> get copyWith =>
      __$GetByIdCopyWithImpl<_GetById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PosTerminalsEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class _$GetByIdCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$GetByIdCopyWith(_GetById value, $Res Function(_GetById) _then) =
      __$GetByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$GetByIdCopyWithImpl<$Res> implements _$GetByIdCopyWith<$Res> {
  __$GetByIdCopyWithImpl(this._self, this._then);

  final _GetById _self;
  final $Res Function(_GetById) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(_GetById(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _GetByCode implements PosTerminalsEvent {
  const _GetByCode({required this.code});

  final String code;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetByCodeCopyWith<_GetByCode> get copyWith =>
      __$GetByCodeCopyWithImpl<_GetByCode>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetByCode &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @override
  String toString() {
    return 'PosTerminalsEvent.getByCode(code: $code)';
  }
}

/// @nodoc
abstract mixin class _$GetByCodeCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$GetByCodeCopyWith(
          _GetByCode value, $Res Function(_GetByCode) _then) =
      __$GetByCodeCopyWithImpl;
  @useResult
  $Res call({String code});
}

/// @nodoc
class __$GetByCodeCopyWithImpl<$Res> implements _$GetByCodeCopyWith<$Res> {
  __$GetByCodeCopyWithImpl(this._self, this._then);

  final _GetByCode _self;
  final $Res Function(_GetByCode) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
  }) {
    return _then(_GetByCode(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _GetByDeviceId implements PosTerminalsEvent {
  const _GetByDeviceId({required this.deviceId});

  final String deviceId;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetByDeviceIdCopyWith<_GetByDeviceId> get copyWith =>
      __$GetByDeviceIdCopyWithImpl<_GetByDeviceId>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetByDeviceId &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deviceId);

  @override
  String toString() {
    return 'PosTerminalsEvent.getByDeviceId(deviceId: $deviceId)';
  }
}

/// @nodoc
abstract mixin class _$GetByDeviceIdCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$GetByDeviceIdCopyWith(
          _GetByDeviceId value, $Res Function(_GetByDeviceId) _then) =
      __$GetByDeviceIdCopyWithImpl;
  @useResult
  $Res call({String deviceId});
}

/// @nodoc
class __$GetByDeviceIdCopyWithImpl<$Res>
    implements _$GetByDeviceIdCopyWith<$Res> {
  __$GetByDeviceIdCopyWithImpl(this._self, this._then);

  final _GetByDeviceId _self;
  final $Res Function(_GetByDeviceId) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? deviceId = null,
  }) {
    return _then(_GetByDeviceId(
      deviceId: null == deviceId
          ? _self.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _Create implements PosTerminalsEvent {
  const _Create(
      {required this.storeId,
      required this.terminalCode,
      required this.name,
      this.deviceId,
      this.description,
      this.deviceName,
      this.operatingSystem,
      this.appVersion,
      this.isActive = true,
      this.isDefault = false,
      this.createdBy,
      this.notes});

  final int storeId;
  final String terminalCode;
  final String name;
  final String? deviceId;
  final String? description;
  final String? deviceName;
  final String? operatingSystem;
  final String? appVersion;
  @JsonKey()
  final bool isActive;
  @JsonKey()
  final bool isDefault;
  final int? createdBy;
  final String? notes;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateCopyWith<_Create> get copyWith =>
      __$CreateCopyWithImpl<_Create>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Create &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.terminalCode, terminalCode) ||
                other.terminalCode == terminalCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.operatingSystem, operatingSystem) ||
                other.operatingSystem == operatingSystem) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      storeId,
      terminalCode,
      name,
      deviceId,
      description,
      deviceName,
      operatingSystem,
      appVersion,
      isActive,
      isDefault,
      createdBy,
      notes);

  @override
  String toString() {
    return 'PosTerminalsEvent.create(storeId: $storeId, terminalCode: $terminalCode, name: $name, deviceId: $deviceId, description: $description, deviceName: $deviceName, operatingSystem: $operatingSystem, appVersion: $appVersion, isActive: $isActive, isDefault: $isDefault, createdBy: $createdBy, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) =
      __$CreateCopyWithImpl;
  @useResult
  $Res call(
      {int storeId,
      String terminalCode,
      String name,
      String? deviceId,
      String? description,
      String? deviceName,
      String? operatingSystem,
      String? appVersion,
      bool isActive,
      bool isDefault,
      int? createdBy,
      String? notes});
}

/// @nodoc
class __$CreateCopyWithImpl<$Res> implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
    Object? terminalCode = null,
    Object? name = null,
    Object? deviceId = freezed,
    Object? description = freezed,
    Object? deviceName = freezed,
    Object? operatingSystem = freezed,
    Object? appVersion = freezed,
    Object? isActive = null,
    Object? isDefault = null,
    Object? createdBy = freezed,
    Object? notes = freezed,
  }) {
    return _then(_Create(
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      terminalCode: null == terminalCode
          ? _self.terminalCode
          : terminalCode // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: freezed == deviceId
          ? _self.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceName: freezed == deviceName
          ? _self.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String?,
      operatingSystem: freezed == operatingSystem
          ? _self.operatingSystem
          : operatingSystem // ignore: cast_nullable_to_non_nullable
              as String?,
      appVersion: freezed == appVersion
          ? _self.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isDefault: null == isDefault
          ? _self.isDefault
          : isDefault // ignore: cast_nullable_to_non_nullable
              as bool,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _Update implements PosTerminalsEvent {
  const _Update({required this.terminal});

  final PosTerminal terminal;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdateCopyWith<_Update> get copyWith =>
      __$UpdateCopyWithImpl<_Update>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Update &&
            (identical(other.terminal, terminal) ||
                other.terminal == terminal));
  }

  @override
  int get hashCode => Object.hash(runtimeType, terminal);

  @override
  String toString() {
    return 'PosTerminalsEvent.update(terminal: $terminal)';
  }
}

/// @nodoc
abstract mixin class _$UpdateCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$UpdateCopyWith(_Update value, $Res Function(_Update) _then) =
      __$UpdateCopyWithImpl;
  @useResult
  $Res call({PosTerminal terminal});

  $PosTerminalCopyWith<$Res> get terminal;
}

/// @nodoc
class __$UpdateCopyWithImpl<$Res> implements _$UpdateCopyWith<$Res> {
  __$UpdateCopyWithImpl(this._self, this._then);

  final _Update _self;
  final $Res Function(_Update) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? terminal = null,
  }) {
    return _then(_Update(
      terminal: null == terminal
          ? _self.terminal
          : terminal // ignore: cast_nullable_to_non_nullable
              as PosTerminal,
    ));
  }

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosTerminalCopyWith<$Res> get terminal {
    return $PosTerminalCopyWith<$Res>(_self.terminal, (value) {
      return _then(_self.copyWith(terminal: value));
    });
  }
}

/// @nodoc

class _SetActive implements PosTerminalsEvent {
  const _SetActive({required this.id, required this.isActive});

  final int id;
  final bool isActive;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SetActiveCopyWith<_SetActive> get copyWith =>
      __$SetActiveCopyWithImpl<_SetActive>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SetActive &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, isActive);

  @override
  String toString() {
    return 'PosTerminalsEvent.setActive(id: $id, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$SetActiveCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$SetActiveCopyWith(
          _SetActive value, $Res Function(_SetActive) _then) =
      __$SetActiveCopyWithImpl;
  @useResult
  $Res call({int id, bool isActive});
}

/// @nodoc
class __$SetActiveCopyWithImpl<$Res> implements _$SetActiveCopyWith<$Res> {
  __$SetActiveCopyWithImpl(this._self, this._then);

  final _SetActive _self;
  final $Res Function(_SetActive) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? isActive = null,
  }) {
    return _then(_SetActive(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _SetDefault implements PosTerminalsEvent {
  const _SetDefault({required this.storeId, required this.terminalId});

  final int storeId;
  final int terminalId;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SetDefaultCopyWith<_SetDefault> get copyWith =>
      __$SetDefaultCopyWithImpl<_SetDefault>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SetDefault &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, terminalId);

  @override
  String toString() {
    return 'PosTerminalsEvent.setDefault(storeId: $storeId, terminalId: $terminalId)';
  }
}

/// @nodoc
abstract mixin class _$SetDefaultCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$SetDefaultCopyWith(
          _SetDefault value, $Res Function(_SetDefault) _then) =
      __$SetDefaultCopyWithImpl;
  @useResult
  $Res call({int storeId, int terminalId});
}

/// @nodoc
class __$SetDefaultCopyWithImpl<$Res> implements _$SetDefaultCopyWith<$Res> {
  __$SetDefaultCopyWithImpl(this._self, this._then);

  final _SetDefault _self;
  final $Res Function(_SetDefault) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
    Object? terminalId = null,
  }) {
    return _then(_SetDefault(
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _Delete implements PosTerminalsEvent {
  const _Delete({required this.id});

  final int id;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeleteCopyWith<_Delete> get copyWith =>
      __$DeleteCopyWithImpl<_Delete>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Delete &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PosTerminalsEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) =
      __$DeleteCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$DeleteCopyWithImpl<$Res> implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(_Delete(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _WatchData implements PosTerminalsEvent {
  const _WatchData({required final List<PosTerminal> terminals})
      : _terminals = terminals;

  final List<PosTerminal> _terminals;
  List<PosTerminal> get terminals {
    if (_terminals is EqualUnmodifiableListView) return _terminals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_terminals);
  }

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WatchDataCopyWith<_WatchData> get copyWith =>
      __$WatchDataCopyWithImpl<_WatchData>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WatchData &&
            const DeepCollectionEquality()
                .equals(other._terminals, _terminals));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_terminals));

  @override
  String toString() {
    return 'PosTerminalsEvent.watchData(terminals: $terminals)';
  }
}

/// @nodoc
abstract mixin class _$WatchDataCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$WatchDataCopyWith(
          _WatchData value, $Res Function(_WatchData) _then) =
      __$WatchDataCopyWithImpl;
  @useResult
  $Res call({List<PosTerminal> terminals});
}

/// @nodoc
class __$WatchDataCopyWithImpl<$Res> implements _$WatchDataCopyWith<$Res> {
  __$WatchDataCopyWithImpl(this._self, this._then);

  final _WatchData _self;
  final $Res Function(_WatchData) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? terminals = null,
  }) {
    return _then(_WatchData(
      terminals: null == terminals
          ? _self._terminals
          : terminals // ignore: cast_nullable_to_non_nullable
              as List<PosTerminal>,
    ));
  }
}

/// @nodoc

class _WatchError implements PosTerminalsEvent {
  const _WatchError({required this.message});

  final String message;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WatchErrorCopyWith<_WatchError> get copyWith =>
      __$WatchErrorCopyWithImpl<_WatchError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WatchError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'PosTerminalsEvent.watchError(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$WatchErrorCopyWith<$Res>
    implements $PosTerminalsEventCopyWith<$Res> {
  factory _$WatchErrorCopyWith(
          _WatchError value, $Res Function(_WatchError) _then) =
      __$WatchErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$WatchErrorCopyWithImpl<$Res> implements _$WatchErrorCopyWith<$Res> {
  __$WatchErrorCopyWithImpl(this._self, this._then);

  final _WatchError _self;
  final $Res Function(_WatchError) _then;

  /// Create a copy of PosTerminalsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(_WatchError(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _ClearMessages implements PosTerminalsEvent {
  const _ClearMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _ClearMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PosTerminalsEvent.clearMessages()';
  }
}

// dart format on
