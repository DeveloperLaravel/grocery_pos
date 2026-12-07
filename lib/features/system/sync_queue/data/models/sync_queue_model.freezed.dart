// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_queue_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncQueueModel {
  int get id;
  String get entityType;
  String get entityId;
  String get operation;
  Map<String, dynamic> get payload;
  String get status;
  String? get deviceUuid;
  int get priority;
  int get attempts;
  int get maxAttempts;
  String? get lastError;
  DateTime? get nextRetryAt;
  DateTime? get syncedAt;
  DateTime get createdAt;
  DateTime get updatedAt;

  /// Create a copy of SyncQueueModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncQueueModelCopyWith<SyncQueueModel> get copyWith =>
      _$SyncQueueModelCopyWithImpl<SyncQueueModel>(
          this as SyncQueueModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncQueueModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.operation, operation) ||
                other.operation == operation) &&
            const DeepCollectionEquality().equals(other.payload, payload) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.deviceUuid, deviceUuid) ||
                other.deviceUuid == deviceUuid) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.attempts, attempts) ||
                other.attempts == attempts) &&
            (identical(other.maxAttempts, maxAttempts) ||
                other.maxAttempts == maxAttempts) &&
            (identical(other.lastError, lastError) ||
                other.lastError == lastError) &&
            (identical(other.nextRetryAt, nextRetryAt) ||
                other.nextRetryAt == nextRetryAt) &&
            (identical(other.syncedAt, syncedAt) ||
                other.syncedAt == syncedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      entityType,
      entityId,
      operation,
      const DeepCollectionEquality().hash(payload),
      status,
      deviceUuid,
      priority,
      attempts,
      maxAttempts,
      lastError,
      nextRetryAt,
      syncedAt,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'SyncQueueModel(id: $id, entityType: $entityType, entityId: $entityId, operation: $operation, payload: $payload, status: $status, deviceUuid: $deviceUuid, priority: $priority, attempts: $attempts, maxAttempts: $maxAttempts, lastError: $lastError, nextRetryAt: $nextRetryAt, syncedAt: $syncedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $SyncQueueModelCopyWith<$Res> {
  factory $SyncQueueModelCopyWith(
          SyncQueueModel value, $Res Function(SyncQueueModel) _then) =
      _$SyncQueueModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String entityType,
      String entityId,
      String operation,
      Map<String, dynamic> payload,
      String status,
      String? deviceUuid,
      int priority,
      int attempts,
      int maxAttempts,
      String? lastError,
      DateTime? nextRetryAt,
      DateTime? syncedAt,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$SyncQueueModelCopyWithImpl<$Res>
    implements $SyncQueueModelCopyWith<$Res> {
  _$SyncQueueModelCopyWithImpl(this._self, this._then);

  final SyncQueueModel _self;
  final $Res Function(SyncQueueModel) _then;

  /// Create a copy of SyncQueueModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? entityType = null,
    Object? entityId = null,
    Object? operation = null,
    Object? payload = null,
    Object? status = null,
    Object? deviceUuid = freezed,
    Object? priority = null,
    Object? attempts = null,
    Object? maxAttempts = null,
    Object? lastError = freezed,
    Object? nextRetryAt = freezed,
    Object? syncedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      entityType: null == entityType
          ? _self.entityType
          : entityType // ignore: cast_nullable_to_non_nullable
              as String,
      entityId: null == entityId
          ? _self.entityId
          : entityId // ignore: cast_nullable_to_non_nullable
              as String,
      operation: null == operation
          ? _self.operation
          : operation // ignore: cast_nullable_to_non_nullable
              as String,
      payload: null == payload
          ? _self.payload
          : payload // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      deviceUuid: freezed == deviceUuid
          ? _self.deviceUuid
          : deviceUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int,
      attempts: null == attempts
          ? _self.attempts
          : attempts // ignore: cast_nullable_to_non_nullable
              as int,
      maxAttempts: null == maxAttempts
          ? _self.maxAttempts
          : maxAttempts // ignore: cast_nullable_to_non_nullable
              as int,
      lastError: freezed == lastError
          ? _self.lastError
          : lastError // ignore: cast_nullable_to_non_nullable
              as String?,
      nextRetryAt: freezed == nextRetryAt
          ? _self.nextRetryAt
          : nextRetryAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      syncedAt: freezed == syncedAt
          ? _self.syncedAt
          : syncedAt // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [SyncQueueModel].
extension SyncQueueModelPatterns on SyncQueueModel {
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
    TResult Function(_SyncQueueModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyncQueueModel() when $default != null:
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
    TResult Function(_SyncQueueModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncQueueModel():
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
    TResult? Function(_SyncQueueModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncQueueModel() when $default != null:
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
            String entityType,
            String entityId,
            String operation,
            Map<String, dynamic> payload,
            String status,
            String? deviceUuid,
            int priority,
            int attempts,
            int maxAttempts,
            String? lastError,
            DateTime? nextRetryAt,
            DateTime? syncedAt,
            DateTime createdAt,
            DateTime updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyncQueueModel() when $default != null:
        return $default(
            _that.id,
            _that.entityType,
            _that.entityId,
            _that.operation,
            _that.payload,
            _that.status,
            _that.deviceUuid,
            _that.priority,
            _that.attempts,
            _that.maxAttempts,
            _that.lastError,
            _that.nextRetryAt,
            _that.syncedAt,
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
            String entityType,
            String entityId,
            String operation,
            Map<String, dynamic> payload,
            String status,
            String? deviceUuid,
            int priority,
            int attempts,
            int maxAttempts,
            String? lastError,
            DateTime? nextRetryAt,
            DateTime? syncedAt,
            DateTime createdAt,
            DateTime updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncQueueModel():
        return $default(
            _that.id,
            _that.entityType,
            _that.entityId,
            _that.operation,
            _that.payload,
            _that.status,
            _that.deviceUuid,
            _that.priority,
            _that.attempts,
            _that.maxAttempts,
            _that.lastError,
            _that.nextRetryAt,
            _that.syncedAt,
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
            String entityType,
            String entityId,
            String operation,
            Map<String, dynamic> payload,
            String status,
            String? deviceUuid,
            int priority,
            int attempts,
            int maxAttempts,
            String? lastError,
            DateTime? nextRetryAt,
            DateTime? syncedAt,
            DateTime createdAt,
            DateTime updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncQueueModel() when $default != null:
        return $default(
            _that.id,
            _that.entityType,
            _that.entityId,
            _that.operation,
            _that.payload,
            _that.status,
            _that.deviceUuid,
            _that.priority,
            _that.attempts,
            _that.maxAttempts,
            _that.lastError,
            _that.nextRetryAt,
            _that.syncedAt,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SyncQueueModel implements SyncQueueModel {
  const _SyncQueueModel(
      {required this.id,
      required this.entityType,
      required this.entityId,
      required this.operation,
      required final Map<String, dynamic> payload,
      required this.status,
      this.deviceUuid,
      required this.priority,
      required this.attempts,
      required this.maxAttempts,
      this.lastError,
      this.nextRetryAt,
      this.syncedAt,
      required this.createdAt,
      required this.updatedAt})
      : _payload = payload;

  @override
  final int id;
  @override
  final String entityType;
  @override
  final String entityId;
  @override
  final String operation;
  final Map<String, dynamic> _payload;
  @override
  Map<String, dynamic> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }

  @override
  final String status;
  @override
  final String? deviceUuid;
  @override
  final int priority;
  @override
  final int attempts;
  @override
  final int maxAttempts;
  @override
  final String? lastError;
  @override
  final DateTime? nextRetryAt;
  @override
  final DateTime? syncedAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  /// Create a copy of SyncQueueModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SyncQueueModelCopyWith<_SyncQueueModel> get copyWith =>
      __$SyncQueueModelCopyWithImpl<_SyncQueueModel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SyncQueueModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.operation, operation) ||
                other.operation == operation) &&
            const DeepCollectionEquality().equals(other._payload, _payload) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.deviceUuid, deviceUuid) ||
                other.deviceUuid == deviceUuid) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.attempts, attempts) ||
                other.attempts == attempts) &&
            (identical(other.maxAttempts, maxAttempts) ||
                other.maxAttempts == maxAttempts) &&
            (identical(other.lastError, lastError) ||
                other.lastError == lastError) &&
            (identical(other.nextRetryAt, nextRetryAt) ||
                other.nextRetryAt == nextRetryAt) &&
            (identical(other.syncedAt, syncedAt) ||
                other.syncedAt == syncedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      entityType,
      entityId,
      operation,
      const DeepCollectionEquality().hash(_payload),
      status,
      deviceUuid,
      priority,
      attempts,
      maxAttempts,
      lastError,
      nextRetryAt,
      syncedAt,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'SyncQueueModel(id: $id, entityType: $entityType, entityId: $entityId, operation: $operation, payload: $payload, status: $status, deviceUuid: $deviceUuid, priority: $priority, attempts: $attempts, maxAttempts: $maxAttempts, lastError: $lastError, nextRetryAt: $nextRetryAt, syncedAt: $syncedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$SyncQueueModelCopyWith<$Res>
    implements $SyncQueueModelCopyWith<$Res> {
  factory _$SyncQueueModelCopyWith(
          _SyncQueueModel value, $Res Function(_SyncQueueModel) _then) =
      __$SyncQueueModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String entityType,
      String entityId,
      String operation,
      Map<String, dynamic> payload,
      String status,
      String? deviceUuid,
      int priority,
      int attempts,
      int maxAttempts,
      String? lastError,
      DateTime? nextRetryAt,
      DateTime? syncedAt,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$SyncQueueModelCopyWithImpl<$Res>
    implements _$SyncQueueModelCopyWith<$Res> {
  __$SyncQueueModelCopyWithImpl(this._self, this._then);

  final _SyncQueueModel _self;
  final $Res Function(_SyncQueueModel) _then;

  /// Create a copy of SyncQueueModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? entityType = null,
    Object? entityId = null,
    Object? operation = null,
    Object? payload = null,
    Object? status = null,
    Object? deviceUuid = freezed,
    Object? priority = null,
    Object? attempts = null,
    Object? maxAttempts = null,
    Object? lastError = freezed,
    Object? nextRetryAt = freezed,
    Object? syncedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_SyncQueueModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      entityType: null == entityType
          ? _self.entityType
          : entityType // ignore: cast_nullable_to_non_nullable
              as String,
      entityId: null == entityId
          ? _self.entityId
          : entityId // ignore: cast_nullable_to_non_nullable
              as String,
      operation: null == operation
          ? _self.operation
          : operation // ignore: cast_nullable_to_non_nullable
              as String,
      payload: null == payload
          ? _self._payload
          : payload // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      deviceUuid: freezed == deviceUuid
          ? _self.deviceUuid
          : deviceUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int,
      attempts: null == attempts
          ? _self.attempts
          : attempts // ignore: cast_nullable_to_non_nullable
              as int,
      maxAttempts: null == maxAttempts
          ? _self.maxAttempts
          : maxAttempts // ignore: cast_nullable_to_non_nullable
              as int,
      lastError: freezed == lastError
          ? _self.lastError
          : lastError // ignore: cast_nullable_to_non_nullable
              as String?,
      nextRetryAt: freezed == nextRetryAt
          ? _self.nextRetryAt
          : nextRetryAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      syncedAt: freezed == syncedAt
          ? _self.syncedAt
          : syncedAt // ignore: cast_nullable_to_non_nullable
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
