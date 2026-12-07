// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuditLogModel {
  int get id;
  String get action;
  String get entityType;
  String? get entityId;
  String? get entityDisplayName;
  String? get userId;
  String? get userName;
  String? get deviceUuid;
  String? get description;
  Map<String, dynamic>? get oldValues;
  Map<String, dynamic>? get newValues;
  Map<String, dynamic>? get metadata;
  String? get ipAddress;
  DateTime get createdAt;

  /// Create a copy of AuditLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuditLogModelCopyWith<AuditLogModel> get copyWith =>
      _$AuditLogModelCopyWithImpl<AuditLogModel>(
          this as AuditLogModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuditLogModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.entityDisplayName, entityDisplayName) ||
                other.entityDisplayName == entityDisplayName) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.deviceUuid, deviceUuid) ||
                other.deviceUuid == deviceUuid) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other.oldValues, oldValues) &&
            const DeepCollectionEquality().equals(other.newValues, newValues) &&
            const DeepCollectionEquality().equals(other.metadata, metadata) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      action,
      entityType,
      entityId,
      entityDisplayName,
      userId,
      userName,
      deviceUuid,
      description,
      const DeepCollectionEquality().hash(oldValues),
      const DeepCollectionEquality().hash(newValues),
      const DeepCollectionEquality().hash(metadata),
      ipAddress,
      createdAt);

  @override
  String toString() {
    return 'AuditLogModel(id: $id, action: $action, entityType: $entityType, entityId: $entityId, entityDisplayName: $entityDisplayName, userId: $userId, userName: $userName, deviceUuid: $deviceUuid, description: $description, oldValues: $oldValues, newValues: $newValues, metadata: $metadata, ipAddress: $ipAddress, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $AuditLogModelCopyWith<$Res> {
  factory $AuditLogModelCopyWith(
          AuditLogModel value, $Res Function(AuditLogModel) _then) =
      _$AuditLogModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String action,
      String entityType,
      String? entityId,
      String? entityDisplayName,
      String? userId,
      String? userName,
      String? deviceUuid,
      String? description,
      Map<String, dynamic>? oldValues,
      Map<String, dynamic>? newValues,
      Map<String, dynamic>? metadata,
      String? ipAddress,
      DateTime createdAt});
}

/// @nodoc
class _$AuditLogModelCopyWithImpl<$Res>
    implements $AuditLogModelCopyWith<$Res> {
  _$AuditLogModelCopyWithImpl(this._self, this._then);

  final AuditLogModel _self;
  final $Res Function(AuditLogModel) _then;

  /// Create a copy of AuditLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? action = null,
    Object? entityType = null,
    Object? entityId = freezed,
    Object? entityDisplayName = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? deviceUuid = freezed,
    Object? description = freezed,
    Object? oldValues = freezed,
    Object? newValues = freezed,
    Object? metadata = freezed,
    Object? ipAddress = freezed,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      action: null == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
      entityType: null == entityType
          ? _self.entityType
          : entityType // ignore: cast_nullable_to_non_nullable
              as String,
      entityId: freezed == entityId
          ? _self.entityId
          : entityId // ignore: cast_nullable_to_non_nullable
              as String?,
      entityDisplayName: freezed == entityDisplayName
          ? _self.entityDisplayName
          : entityDisplayName // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceUuid: freezed == deviceUuid
          ? _self.deviceUuid
          : deviceUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      oldValues: freezed == oldValues
          ? _self.oldValues
          : oldValues // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      newValues: freezed == newValues
          ? _self.newValues
          : newValues // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      metadata: freezed == metadata
          ? _self.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      ipAddress: freezed == ipAddress
          ? _self.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [AuditLogModel].
extension AuditLogModelPatterns on AuditLogModel {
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
    TResult Function(_AuditLogModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuditLogModel() when $default != null:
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
    TResult Function(_AuditLogModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditLogModel():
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
    TResult? Function(_AuditLogModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditLogModel() when $default != null:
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
            String action,
            String entityType,
            String? entityId,
            String? entityDisplayName,
            String? userId,
            String? userName,
            String? deviceUuid,
            String? description,
            Map<String, dynamic>? oldValues,
            Map<String, dynamic>? newValues,
            Map<String, dynamic>? metadata,
            String? ipAddress,
            DateTime createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuditLogModel() when $default != null:
        return $default(
            _that.id,
            _that.action,
            _that.entityType,
            _that.entityId,
            _that.entityDisplayName,
            _that.userId,
            _that.userName,
            _that.deviceUuid,
            _that.description,
            _that.oldValues,
            _that.newValues,
            _that.metadata,
            _that.ipAddress,
            _that.createdAt);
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
            String action,
            String entityType,
            String? entityId,
            String? entityDisplayName,
            String? userId,
            String? userName,
            String? deviceUuid,
            String? description,
            Map<String, dynamic>? oldValues,
            Map<String, dynamic>? newValues,
            Map<String, dynamic>? metadata,
            String? ipAddress,
            DateTime createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditLogModel():
        return $default(
            _that.id,
            _that.action,
            _that.entityType,
            _that.entityId,
            _that.entityDisplayName,
            _that.userId,
            _that.userName,
            _that.deviceUuid,
            _that.description,
            _that.oldValues,
            _that.newValues,
            _that.metadata,
            _that.ipAddress,
            _that.createdAt);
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
            String action,
            String entityType,
            String? entityId,
            String? entityDisplayName,
            String? userId,
            String? userName,
            String? deviceUuid,
            String? description,
            Map<String, dynamic>? oldValues,
            Map<String, dynamic>? newValues,
            Map<String, dynamic>? metadata,
            String? ipAddress,
            DateTime createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuditLogModel() when $default != null:
        return $default(
            _that.id,
            _that.action,
            _that.entityType,
            _that.entityId,
            _that.entityDisplayName,
            _that.userId,
            _that.userName,
            _that.deviceUuid,
            _that.description,
            _that.oldValues,
            _that.newValues,
            _that.metadata,
            _that.ipAddress,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AuditLogModel implements AuditLogModel {
  const _AuditLogModel(
      {required this.id,
      required this.action,
      required this.entityType,
      this.entityId,
      this.entityDisplayName,
      this.userId,
      this.userName,
      this.deviceUuid,
      this.description,
      final Map<String, dynamic>? oldValues,
      final Map<String, dynamic>? newValues,
      final Map<String, dynamic>? metadata,
      this.ipAddress,
      required this.createdAt})
      : _oldValues = oldValues,
        _newValues = newValues,
        _metadata = metadata;

  @override
  final int id;
  @override
  final String action;
  @override
  final String entityType;
  @override
  final String? entityId;
  @override
  final String? entityDisplayName;
  @override
  final String? userId;
  @override
  final String? userName;
  @override
  final String? deviceUuid;
  @override
  final String? description;
  final Map<String, dynamic>? _oldValues;
  @override
  Map<String, dynamic>? get oldValues {
    final value = _oldValues;
    if (value == null) return null;
    if (_oldValues is EqualUnmodifiableMapView) return _oldValues;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _newValues;
  @override
  Map<String, dynamic>? get newValues {
    final value = _newValues;
    if (value == null) return null;
    if (_newValues is EqualUnmodifiableMapView) return _newValues;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? ipAddress;
  @override
  final DateTime createdAt;

  /// Create a copy of AuditLogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AuditLogModelCopyWith<_AuditLogModel> get copyWith =>
      __$AuditLogModelCopyWithImpl<_AuditLogModel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AuditLogModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.entityDisplayName, entityDisplayName) ||
                other.entityDisplayName == entityDisplayName) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.deviceUuid, deviceUuid) ||
                other.deviceUuid == deviceUuid) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality()
                .equals(other._oldValues, _oldValues) &&
            const DeepCollectionEquality()
                .equals(other._newValues, _newValues) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      action,
      entityType,
      entityId,
      entityDisplayName,
      userId,
      userName,
      deviceUuid,
      description,
      const DeepCollectionEquality().hash(_oldValues),
      const DeepCollectionEquality().hash(_newValues),
      const DeepCollectionEquality().hash(_metadata),
      ipAddress,
      createdAt);

  @override
  String toString() {
    return 'AuditLogModel(id: $id, action: $action, entityType: $entityType, entityId: $entityId, entityDisplayName: $entityDisplayName, userId: $userId, userName: $userName, deviceUuid: $deviceUuid, description: $description, oldValues: $oldValues, newValues: $newValues, metadata: $metadata, ipAddress: $ipAddress, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$AuditLogModelCopyWith<$Res>
    implements $AuditLogModelCopyWith<$Res> {
  factory _$AuditLogModelCopyWith(
          _AuditLogModel value, $Res Function(_AuditLogModel) _then) =
      __$AuditLogModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String action,
      String entityType,
      String? entityId,
      String? entityDisplayName,
      String? userId,
      String? userName,
      String? deviceUuid,
      String? description,
      Map<String, dynamic>? oldValues,
      Map<String, dynamic>? newValues,
      Map<String, dynamic>? metadata,
      String? ipAddress,
      DateTime createdAt});
}

/// @nodoc
class __$AuditLogModelCopyWithImpl<$Res>
    implements _$AuditLogModelCopyWith<$Res> {
  __$AuditLogModelCopyWithImpl(this._self, this._then);

  final _AuditLogModel _self;
  final $Res Function(_AuditLogModel) _then;

  /// Create a copy of AuditLogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? action = null,
    Object? entityType = null,
    Object? entityId = freezed,
    Object? entityDisplayName = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? deviceUuid = freezed,
    Object? description = freezed,
    Object? oldValues = freezed,
    Object? newValues = freezed,
    Object? metadata = freezed,
    Object? ipAddress = freezed,
    Object? createdAt = null,
  }) {
    return _then(_AuditLogModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      action: null == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
      entityType: null == entityType
          ? _self.entityType
          : entityType // ignore: cast_nullable_to_non_nullable
              as String,
      entityId: freezed == entityId
          ? _self.entityId
          : entityId // ignore: cast_nullable_to_non_nullable
              as String?,
      entityDisplayName: freezed == entityDisplayName
          ? _self.entityDisplayName
          : entityDisplayName // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceUuid: freezed == deviceUuid
          ? _self.deviceUuid
          : deviceUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      oldValues: freezed == oldValues
          ? _self._oldValues
          : oldValues // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      newValues: freezed == newValues
          ? _self._newValues
          : newValues // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      metadata: freezed == metadata
          ? _self._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      ipAddress: freezed == ipAddress
          ? _self.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
