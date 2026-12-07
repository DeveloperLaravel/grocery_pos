// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncLog {
  int get id;
  int? get queueId;
  String? get entityType;
  String? get entityId;
  String? get operation;
  String get status;
  int? get durationMs;
  int? get httpStatusCode;
  String? get message;
  String? get errorDetails;
  String? get responseData;
  String? get deviceUuid;
  DateTime get createdAt;

  /// Create a copy of SyncLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncLogCopyWith<SyncLog> get copyWith =>
      _$SyncLogCopyWithImpl<SyncLog>(this as SyncLog, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncLog &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.queueId, queueId) || other.queueId == queueId) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.operation, operation) ||
                other.operation == operation) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.durationMs, durationMs) ||
                other.durationMs == durationMs) &&
            (identical(other.httpStatusCode, httpStatusCode) ||
                other.httpStatusCode == httpStatusCode) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.errorDetails, errorDetails) ||
                other.errorDetails == errorDetails) &&
            (identical(other.responseData, responseData) ||
                other.responseData == responseData) &&
            (identical(other.deviceUuid, deviceUuid) ||
                other.deviceUuid == deviceUuid) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      queueId,
      entityType,
      entityId,
      operation,
      status,
      durationMs,
      httpStatusCode,
      message,
      errorDetails,
      responseData,
      deviceUuid,
      createdAt);

  @override
  String toString() {
    return 'SyncLog(id: $id, queueId: $queueId, entityType: $entityType, entityId: $entityId, operation: $operation, status: $status, durationMs: $durationMs, httpStatusCode: $httpStatusCode, message: $message, errorDetails: $errorDetails, responseData: $responseData, deviceUuid: $deviceUuid, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $SyncLogCopyWith<$Res> {
  factory $SyncLogCopyWith(SyncLog value, $Res Function(SyncLog) _then) =
      _$SyncLogCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int? queueId,
      String? entityType,
      String? entityId,
      String? operation,
      String status,
      int? durationMs,
      int? httpStatusCode,
      String? message,
      String? errorDetails,
      String? responseData,
      String? deviceUuid,
      DateTime createdAt});
}

/// @nodoc
class _$SyncLogCopyWithImpl<$Res> implements $SyncLogCopyWith<$Res> {
  _$SyncLogCopyWithImpl(this._self, this._then);

  final SyncLog _self;
  final $Res Function(SyncLog) _then;

  /// Create a copy of SyncLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? queueId = freezed,
    Object? entityType = freezed,
    Object? entityId = freezed,
    Object? operation = freezed,
    Object? status = null,
    Object? durationMs = freezed,
    Object? httpStatusCode = freezed,
    Object? message = freezed,
    Object? errorDetails = freezed,
    Object? responseData = freezed,
    Object? deviceUuid = freezed,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      queueId: freezed == queueId
          ? _self.queueId
          : queueId // ignore: cast_nullable_to_non_nullable
              as int?,
      entityType: freezed == entityType
          ? _self.entityType
          : entityType // ignore: cast_nullable_to_non_nullable
              as String?,
      entityId: freezed == entityId
          ? _self.entityId
          : entityId // ignore: cast_nullable_to_non_nullable
              as String?,
      operation: freezed == operation
          ? _self.operation
          : operation // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      durationMs: freezed == durationMs
          ? _self.durationMs
          : durationMs // ignore: cast_nullable_to_non_nullable
              as int?,
      httpStatusCode: freezed == httpStatusCode
          ? _self.httpStatusCode
          : httpStatusCode // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      errorDetails: freezed == errorDetails
          ? _self.errorDetails
          : errorDetails // ignore: cast_nullable_to_non_nullable
              as String?,
      responseData: freezed == responseData
          ? _self.responseData
          : responseData // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceUuid: freezed == deviceUuid
          ? _self.deviceUuid
          : deviceUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [SyncLog].
extension SyncLogPatterns on SyncLog {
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
    TResult Function(_SyncLog value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyncLog() when $default != null:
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
    TResult Function(_SyncLog value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncLog():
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
    TResult? Function(_SyncLog value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncLog() when $default != null:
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
            int? queueId,
            String? entityType,
            String? entityId,
            String? operation,
            String status,
            int? durationMs,
            int? httpStatusCode,
            String? message,
            String? errorDetails,
            String? responseData,
            String? deviceUuid,
            DateTime createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyncLog() when $default != null:
        return $default(
            _that.id,
            _that.queueId,
            _that.entityType,
            _that.entityId,
            _that.operation,
            _that.status,
            _that.durationMs,
            _that.httpStatusCode,
            _that.message,
            _that.errorDetails,
            _that.responseData,
            _that.deviceUuid,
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
            int? queueId,
            String? entityType,
            String? entityId,
            String? operation,
            String status,
            int? durationMs,
            int? httpStatusCode,
            String? message,
            String? errorDetails,
            String? responseData,
            String? deviceUuid,
            DateTime createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncLog():
        return $default(
            _that.id,
            _that.queueId,
            _that.entityType,
            _that.entityId,
            _that.operation,
            _that.status,
            _that.durationMs,
            _that.httpStatusCode,
            _that.message,
            _that.errorDetails,
            _that.responseData,
            _that.deviceUuid,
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
            int? queueId,
            String? entityType,
            String? entityId,
            String? operation,
            String status,
            int? durationMs,
            int? httpStatusCode,
            String? message,
            String? errorDetails,
            String? responseData,
            String? deviceUuid,
            DateTime createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyncLog() when $default != null:
        return $default(
            _that.id,
            _that.queueId,
            _that.entityType,
            _that.entityId,
            _that.operation,
            _that.status,
            _that.durationMs,
            _that.httpStatusCode,
            _that.message,
            _that.errorDetails,
            _that.responseData,
            _that.deviceUuid,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SyncLog implements SyncLog {
  const _SyncLog(
      {required this.id,
      this.queueId,
      this.entityType,
      this.entityId,
      this.operation,
      required this.status,
      this.durationMs,
      this.httpStatusCode,
      this.message,
      this.errorDetails,
      this.responseData,
      this.deviceUuid,
      required this.createdAt});

  @override
  final int id;
  @override
  final int? queueId;
  @override
  final String? entityType;
  @override
  final String? entityId;
  @override
  final String? operation;
  @override
  final String status;
  @override
  final int? durationMs;
  @override
  final int? httpStatusCode;
  @override
  final String? message;
  @override
  final String? errorDetails;
  @override
  final String? responseData;
  @override
  final String? deviceUuid;
  @override
  final DateTime createdAt;

  /// Create a copy of SyncLog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SyncLogCopyWith<_SyncLog> get copyWith =>
      __$SyncLogCopyWithImpl<_SyncLog>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SyncLog &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.queueId, queueId) || other.queueId == queueId) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.operation, operation) ||
                other.operation == operation) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.durationMs, durationMs) ||
                other.durationMs == durationMs) &&
            (identical(other.httpStatusCode, httpStatusCode) ||
                other.httpStatusCode == httpStatusCode) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.errorDetails, errorDetails) ||
                other.errorDetails == errorDetails) &&
            (identical(other.responseData, responseData) ||
                other.responseData == responseData) &&
            (identical(other.deviceUuid, deviceUuid) ||
                other.deviceUuid == deviceUuid) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      queueId,
      entityType,
      entityId,
      operation,
      status,
      durationMs,
      httpStatusCode,
      message,
      errorDetails,
      responseData,
      deviceUuid,
      createdAt);

  @override
  String toString() {
    return 'SyncLog(id: $id, queueId: $queueId, entityType: $entityType, entityId: $entityId, operation: $operation, status: $status, durationMs: $durationMs, httpStatusCode: $httpStatusCode, message: $message, errorDetails: $errorDetails, responseData: $responseData, deviceUuid: $deviceUuid, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$SyncLogCopyWith<$Res> implements $SyncLogCopyWith<$Res> {
  factory _$SyncLogCopyWith(_SyncLog value, $Res Function(_SyncLog) _then) =
      __$SyncLogCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int? queueId,
      String? entityType,
      String? entityId,
      String? operation,
      String status,
      int? durationMs,
      int? httpStatusCode,
      String? message,
      String? errorDetails,
      String? responseData,
      String? deviceUuid,
      DateTime createdAt});
}

/// @nodoc
class __$SyncLogCopyWithImpl<$Res> implements _$SyncLogCopyWith<$Res> {
  __$SyncLogCopyWithImpl(this._self, this._then);

  final _SyncLog _self;
  final $Res Function(_SyncLog) _then;

  /// Create a copy of SyncLog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? queueId = freezed,
    Object? entityType = freezed,
    Object? entityId = freezed,
    Object? operation = freezed,
    Object? status = null,
    Object? durationMs = freezed,
    Object? httpStatusCode = freezed,
    Object? message = freezed,
    Object? errorDetails = freezed,
    Object? responseData = freezed,
    Object? deviceUuid = freezed,
    Object? createdAt = null,
  }) {
    return _then(_SyncLog(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      queueId: freezed == queueId
          ? _self.queueId
          : queueId // ignore: cast_nullable_to_non_nullable
              as int?,
      entityType: freezed == entityType
          ? _self.entityType
          : entityType // ignore: cast_nullable_to_non_nullable
              as String?,
      entityId: freezed == entityId
          ? _self.entityId
          : entityId // ignore: cast_nullable_to_non_nullable
              as String?,
      operation: freezed == operation
          ? _self.operation
          : operation // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      durationMs: freezed == durationMs
          ? _self.durationMs
          : durationMs // ignore: cast_nullable_to_non_nullable
              as int?,
      httpStatusCode: freezed == httpStatusCode
          ? _self.httpStatusCode
          : httpStatusCode // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      errorDetails: freezed == errorDetails
          ? _self.errorDetails
          : errorDetails // ignore: cast_nullable_to_non_nullable
              as String?,
      responseData: freezed == responseData
          ? _self.responseData
          : responseData // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceUuid: freezed == deviceUuid
          ? _self.deviceUuid
          : deviceUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
