// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_registration_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeviceRegistrationModel {
  int get id;
  String get deviceUuid;
  String get deviceName;
  String get deviceType;
  String? get operatingSystem;
  String? get osVersion;
  String? get appVersion;
  String? get deviceModel;
  String? get registeredBy;
  String get status;
  bool get isActive;
  bool get isTrusted;
  DateTime get registeredAt;
  DateTime? get lastSeenAt;
  DateTime? get lastSyncAt;
  DateTime get createdAt;
  DateTime get updatedAt;

  /// Create a copy of DeviceRegistrationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceRegistrationModelCopyWith<DeviceRegistrationModel> get copyWith =>
      _$DeviceRegistrationModelCopyWithImpl<DeviceRegistrationModel>(
          this as DeviceRegistrationModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeviceRegistrationModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deviceUuid, deviceUuid) ||
                other.deviceUuid == deviceUuid) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.operatingSystem, operatingSystem) ||
                other.operatingSystem == operatingSystem) &&
            (identical(other.osVersion, osVersion) ||
                other.osVersion == osVersion) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion) &&
            (identical(other.deviceModel, deviceModel) ||
                other.deviceModel == deviceModel) &&
            (identical(other.registeredBy, registeredBy) ||
                other.registeredBy == registeredBy) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.isTrusted, isTrusted) ||
                other.isTrusted == isTrusted) &&
            (identical(other.registeredAt, registeredAt) ||
                other.registeredAt == registeredAt) &&
            (identical(other.lastSeenAt, lastSeenAt) ||
                other.lastSeenAt == lastSeenAt) &&
            (identical(other.lastSyncAt, lastSyncAt) ||
                other.lastSyncAt == lastSyncAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      deviceUuid,
      deviceName,
      deviceType,
      operatingSystem,
      osVersion,
      appVersion,
      deviceModel,
      registeredBy,
      status,
      isActive,
      isTrusted,
      registeredAt,
      lastSeenAt,
      lastSyncAt,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'DeviceRegistrationModel(id: $id, deviceUuid: $deviceUuid, deviceName: $deviceName, deviceType: $deviceType, operatingSystem: $operatingSystem, osVersion: $osVersion, appVersion: $appVersion, deviceModel: $deviceModel, registeredBy: $registeredBy, status: $status, isActive: $isActive, isTrusted: $isTrusted, registeredAt: $registeredAt, lastSeenAt: $lastSeenAt, lastSyncAt: $lastSyncAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $DeviceRegistrationModelCopyWith<$Res> {
  factory $DeviceRegistrationModelCopyWith(DeviceRegistrationModel value,
          $Res Function(DeviceRegistrationModel) _then) =
      _$DeviceRegistrationModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String deviceUuid,
      String deviceName,
      String deviceType,
      String? operatingSystem,
      String? osVersion,
      String? appVersion,
      String? deviceModel,
      String? registeredBy,
      String status,
      bool isActive,
      bool isTrusted,
      DateTime registeredAt,
      DateTime? lastSeenAt,
      DateTime? lastSyncAt,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$DeviceRegistrationModelCopyWithImpl<$Res>
    implements $DeviceRegistrationModelCopyWith<$Res> {
  _$DeviceRegistrationModelCopyWithImpl(this._self, this._then);

  final DeviceRegistrationModel _self;
  final $Res Function(DeviceRegistrationModel) _then;

  /// Create a copy of DeviceRegistrationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deviceUuid = null,
    Object? deviceName = null,
    Object? deviceType = null,
    Object? operatingSystem = freezed,
    Object? osVersion = freezed,
    Object? appVersion = freezed,
    Object? deviceModel = freezed,
    Object? registeredBy = freezed,
    Object? status = null,
    Object? isActive = null,
    Object? isTrusted = null,
    Object? registeredAt = null,
    Object? lastSeenAt = freezed,
    Object? lastSyncAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      deviceUuid: null == deviceUuid
          ? _self.deviceUuid
          : deviceUuid // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _self.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      deviceType: null == deviceType
          ? _self.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String,
      operatingSystem: freezed == operatingSystem
          ? _self.operatingSystem
          : operatingSystem // ignore: cast_nullable_to_non_nullable
              as String?,
      osVersion: freezed == osVersion
          ? _self.osVersion
          : osVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      appVersion: freezed == appVersion
          ? _self.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceModel: freezed == deviceModel
          ? _self.deviceModel
          : deviceModel // ignore: cast_nullable_to_non_nullable
              as String?,
      registeredBy: freezed == registeredBy
          ? _self.registeredBy
          : registeredBy // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isTrusted: null == isTrusted
          ? _self.isTrusted
          : isTrusted // ignore: cast_nullable_to_non_nullable
              as bool,
      registeredAt: null == registeredAt
          ? _self.registeredAt
          : registeredAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastSeenAt: freezed == lastSeenAt
          ? _self.lastSeenAt
          : lastSeenAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastSyncAt: freezed == lastSyncAt
          ? _self.lastSyncAt
          : lastSyncAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [DeviceRegistrationModel].
extension DeviceRegistrationModelPatterns on DeviceRegistrationModel {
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
    TResult Function(_DeviceRegistrationModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DeviceRegistrationModel() when $default != null:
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
    TResult Function(_DeviceRegistrationModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeviceRegistrationModel():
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
    TResult? Function(_DeviceRegistrationModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeviceRegistrationModel() when $default != null:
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
            int id,
            String deviceUuid,
            String deviceName,
            String deviceType,
            String? operatingSystem,
            String? osVersion,
            String? appVersion,
            String? deviceModel,
            String? registeredBy,
            String status,
            bool isActive,
            bool isTrusted,
            DateTime registeredAt,
            DateTime? lastSeenAt,
            DateTime? lastSyncAt,
            DateTime createdAt,
            DateTime updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DeviceRegistrationModel() when $default != null:
        return $default(
            _that.id,
            _that.deviceUuid,
            _that.deviceName,
            _that.deviceType,
            _that.operatingSystem,
            _that.osVersion,
            _that.appVersion,
            _that.deviceModel,
            _that.registeredBy,
            _that.status,
            _that.isActive,
            _that.isTrusted,
            _that.registeredAt,
            _that.lastSeenAt,
            _that.lastSyncAt,
            _that.createdAt,
            _that.updatedAt);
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
            int id,
            String deviceUuid,
            String deviceName,
            String deviceType,
            String? operatingSystem,
            String? osVersion,
            String? appVersion,
            String? deviceModel,
            String? registeredBy,
            String status,
            bool isActive,
            bool isTrusted,
            DateTime registeredAt,
            DateTime? lastSeenAt,
            DateTime? lastSyncAt,
            DateTime createdAt,
            DateTime updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeviceRegistrationModel():
        return $default(
            _that.id,
            _that.deviceUuid,
            _that.deviceName,
            _that.deviceType,
            _that.operatingSystem,
            _that.osVersion,
            _that.appVersion,
            _that.deviceModel,
            _that.registeredBy,
            _that.status,
            _that.isActive,
            _that.isTrusted,
            _that.registeredAt,
            _that.lastSeenAt,
            _that.lastSyncAt,
            _that.createdAt,
            _that.updatedAt);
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
            int id,
            String deviceUuid,
            String deviceName,
            String deviceType,
            String? operatingSystem,
            String? osVersion,
            String? appVersion,
            String? deviceModel,
            String? registeredBy,
            String status,
            bool isActive,
            bool isTrusted,
            DateTime registeredAt,
            DateTime? lastSeenAt,
            DateTime? lastSyncAt,
            DateTime createdAt,
            DateTime updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DeviceRegistrationModel() when $default != null:
        return $default(
            _that.id,
            _that.deviceUuid,
            _that.deviceName,
            _that.deviceType,
            _that.operatingSystem,
            _that.osVersion,
            _that.appVersion,
            _that.deviceModel,
            _that.registeredBy,
            _that.status,
            _that.isActive,
            _that.isTrusted,
            _that.registeredAt,
            _that.lastSeenAt,
            _that.lastSyncAt,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DeviceRegistrationModel implements DeviceRegistrationModel {
  const _DeviceRegistrationModel(
      {required this.id,
      required this.deviceUuid,
      required this.deviceName,
      required this.deviceType,
      this.operatingSystem,
      this.osVersion,
      this.appVersion,
      this.deviceModel,
      this.registeredBy,
      required this.status,
      required this.isActive,
      required this.isTrusted,
      required this.registeredAt,
      this.lastSeenAt,
      this.lastSyncAt,
      required this.createdAt,
      required this.updatedAt});

  @override
  final int id;
  @override
  final String deviceUuid;
  @override
  final String deviceName;
  @override
  final String deviceType;
  @override
  final String? operatingSystem;
  @override
  final String? osVersion;
  @override
  final String? appVersion;
  @override
  final String? deviceModel;
  @override
  final String? registeredBy;
  @override
  final String status;
  @override
  final bool isActive;
  @override
  final bool isTrusted;
  @override
  final DateTime registeredAt;
  @override
  final DateTime? lastSeenAt;
  @override
  final DateTime? lastSyncAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  /// Create a copy of DeviceRegistrationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceRegistrationModelCopyWith<_DeviceRegistrationModel> get copyWith =>
      __$DeviceRegistrationModelCopyWithImpl<_DeviceRegistrationModel>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DeviceRegistrationModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deviceUuid, deviceUuid) ||
                other.deviceUuid == deviceUuid) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.operatingSystem, operatingSystem) ||
                other.operatingSystem == operatingSystem) &&
            (identical(other.osVersion, osVersion) ||
                other.osVersion == osVersion) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion) &&
            (identical(other.deviceModel, deviceModel) ||
                other.deviceModel == deviceModel) &&
            (identical(other.registeredBy, registeredBy) ||
                other.registeredBy == registeredBy) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.isTrusted, isTrusted) ||
                other.isTrusted == isTrusted) &&
            (identical(other.registeredAt, registeredAt) ||
                other.registeredAt == registeredAt) &&
            (identical(other.lastSeenAt, lastSeenAt) ||
                other.lastSeenAt == lastSeenAt) &&
            (identical(other.lastSyncAt, lastSyncAt) ||
                other.lastSyncAt == lastSyncAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      deviceUuid,
      deviceName,
      deviceType,
      operatingSystem,
      osVersion,
      appVersion,
      deviceModel,
      registeredBy,
      status,
      isActive,
      isTrusted,
      registeredAt,
      lastSeenAt,
      lastSyncAt,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'DeviceRegistrationModel(id: $id, deviceUuid: $deviceUuid, deviceName: $deviceName, deviceType: $deviceType, operatingSystem: $operatingSystem, osVersion: $osVersion, appVersion: $appVersion, deviceModel: $deviceModel, registeredBy: $registeredBy, status: $status, isActive: $isActive, isTrusted: $isTrusted, registeredAt: $registeredAt, lastSeenAt: $lastSeenAt, lastSyncAt: $lastSyncAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$DeviceRegistrationModelCopyWith<$Res>
    implements $DeviceRegistrationModelCopyWith<$Res> {
  factory _$DeviceRegistrationModelCopyWith(_DeviceRegistrationModel value,
          $Res Function(_DeviceRegistrationModel) _then) =
      __$DeviceRegistrationModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String deviceUuid,
      String deviceName,
      String deviceType,
      String? operatingSystem,
      String? osVersion,
      String? appVersion,
      String? deviceModel,
      String? registeredBy,
      String status,
      bool isActive,
      bool isTrusted,
      DateTime registeredAt,
      DateTime? lastSeenAt,
      DateTime? lastSyncAt,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$DeviceRegistrationModelCopyWithImpl<$Res>
    implements _$DeviceRegistrationModelCopyWith<$Res> {
  __$DeviceRegistrationModelCopyWithImpl(this._self, this._then);

  final _DeviceRegistrationModel _self;
  final $Res Function(_DeviceRegistrationModel) _then;

  /// Create a copy of DeviceRegistrationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? deviceUuid = null,
    Object? deviceName = null,
    Object? deviceType = null,
    Object? operatingSystem = freezed,
    Object? osVersion = freezed,
    Object? appVersion = freezed,
    Object? deviceModel = freezed,
    Object? registeredBy = freezed,
    Object? status = null,
    Object? isActive = null,
    Object? isTrusted = null,
    Object? registeredAt = null,
    Object? lastSeenAt = freezed,
    Object? lastSyncAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_DeviceRegistrationModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      deviceUuid: null == deviceUuid
          ? _self.deviceUuid
          : deviceUuid // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _self.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      deviceType: null == deviceType
          ? _self.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String,
      operatingSystem: freezed == operatingSystem
          ? _self.operatingSystem
          : operatingSystem // ignore: cast_nullable_to_non_nullable
              as String?,
      osVersion: freezed == osVersion
          ? _self.osVersion
          : osVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      appVersion: freezed == appVersion
          ? _self.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceModel: freezed == deviceModel
          ? _self.deviceModel
          : deviceModel // ignore: cast_nullable_to_non_nullable
              as String?,
      registeredBy: freezed == registeredBy
          ? _self.registeredBy
          : registeredBy // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isTrusted: null == isTrusted
          ? _self.isTrusted
          : isTrusted // ignore: cast_nullable_to_non_nullable
              as bool,
      registeredAt: null == registeredAt
          ? _self.registeredAt
          : registeredAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastSeenAt: freezed == lastSeenAt
          ? _self.lastSeenAt
          : lastSeenAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastSyncAt: freezed == lastSyncAt
          ? _self.lastSyncAt
          : lastSyncAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
