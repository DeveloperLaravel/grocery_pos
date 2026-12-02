// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_terminal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosTerminalModel {
  int get id;
  int get storeId;
  String get terminalCode;
  String get name;
  String? get deviceId;
  String? get description;
  String? get deviceName;
  String? get operatingSystem;
  String? get appVersion;
  bool get isActive;
  bool get isDefault;
  int? get createdBy;
  int? get updatedBy;
  DateTime get createdAt;
  DateTime? get updatedAt;
  String? get notes;

  /// Create a copy of PosTerminalModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PosTerminalModelCopyWith<PosTerminalModel> get copyWith =>
      _$PosTerminalModelCopyWithImpl<PosTerminalModel>(
          this as PosTerminalModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PosTerminalModel &&
            (identical(other.id, id) || other.id == id) &&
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
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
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
      updatedBy,
      createdAt,
      updatedAt,
      notes);

  @override
  String toString() {
    return 'PosTerminalModel(id: $id, storeId: $storeId, terminalCode: $terminalCode, name: $name, deviceId: $deviceId, description: $description, deviceName: $deviceName, operatingSystem: $operatingSystem, appVersion: $appVersion, isActive: $isActive, isDefault: $isDefault, createdBy: $createdBy, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $PosTerminalModelCopyWith<$Res> {
  factory $PosTerminalModelCopyWith(
          PosTerminalModel value, $Res Function(PosTerminalModel) _then) =
      _$PosTerminalModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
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
      int? updatedBy,
      DateTime createdAt,
      DateTime? updatedAt,
      String? notes});
}

/// @nodoc
class _$PosTerminalModelCopyWithImpl<$Res>
    implements $PosTerminalModelCopyWith<$Res> {
  _$PosTerminalModelCopyWithImpl(this._self, this._then);

  final PosTerminalModel _self;
  final $Res Function(PosTerminalModel) _then;

  /// Create a copy of PosTerminalModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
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
    Object? updatedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? notes = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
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
      updatedBy: freezed == updatedBy
          ? _self.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PosTerminalModel].
extension PosTerminalModelPatterns on PosTerminalModel {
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
    TResult Function(_PosTerminalModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosTerminalModel() when $default != null:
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
    TResult Function(_PosTerminalModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosTerminalModel():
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
    TResult? Function(_PosTerminalModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosTerminalModel() when $default != null:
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
            int? updatedBy,
            DateTime createdAt,
            DateTime? updatedAt,
            String? notes)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosTerminalModel() when $default != null:
        return $default(
            _that.id,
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
            _that.updatedBy,
            _that.createdAt,
            _that.updatedAt,
            _that.notes);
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
            int? updatedBy,
            DateTime createdAt,
            DateTime? updatedAt,
            String? notes)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosTerminalModel():
        return $default(
            _that.id,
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
            _that.updatedBy,
            _that.createdAt,
            _that.updatedAt,
            _that.notes);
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
            int? updatedBy,
            DateTime createdAt,
            DateTime? updatedAt,
            String? notes)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosTerminalModel() when $default != null:
        return $default(
            _that.id,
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
            _that.updatedBy,
            _that.createdAt,
            _that.updatedAt,
            _that.notes);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PosTerminalModel implements PosTerminalModel {
  const _PosTerminalModel(
      {required this.id,
      required this.storeId,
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
      this.updatedBy,
      required this.createdAt,
      this.updatedAt,
      this.notes});

  @override
  final int id;
  @override
  final int storeId;
  @override
  final String terminalCode;
  @override
  final String name;
  @override
  final String? deviceId;
  @override
  final String? description;
  @override
  final String? deviceName;
  @override
  final String? operatingSystem;
  @override
  final String? appVersion;
  @override
  @JsonKey()
  final bool isActive;
  @override
  @JsonKey()
  final bool isDefault;
  @override
  final int? createdBy;
  @override
  final int? updatedBy;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String? notes;

  /// Create a copy of PosTerminalModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PosTerminalModelCopyWith<_PosTerminalModel> get copyWith =>
      __$PosTerminalModelCopyWithImpl<_PosTerminalModel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PosTerminalModel &&
            (identical(other.id, id) || other.id == id) &&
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
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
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
      updatedBy,
      createdAt,
      updatedAt,
      notes);

  @override
  String toString() {
    return 'PosTerminalModel(id: $id, storeId: $storeId, terminalCode: $terminalCode, name: $name, deviceId: $deviceId, description: $description, deviceName: $deviceName, operatingSystem: $operatingSystem, appVersion: $appVersion, isActive: $isActive, isDefault: $isDefault, createdBy: $createdBy, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$PosTerminalModelCopyWith<$Res>
    implements $PosTerminalModelCopyWith<$Res> {
  factory _$PosTerminalModelCopyWith(
          _PosTerminalModel value, $Res Function(_PosTerminalModel) _then) =
      __$PosTerminalModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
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
      int? updatedBy,
      DateTime createdAt,
      DateTime? updatedAt,
      String? notes});
}

/// @nodoc
class __$PosTerminalModelCopyWithImpl<$Res>
    implements _$PosTerminalModelCopyWith<$Res> {
  __$PosTerminalModelCopyWithImpl(this._self, this._then);

  final _PosTerminalModel _self;
  final $Res Function(_PosTerminalModel) _then;

  /// Create a copy of PosTerminalModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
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
    Object? updatedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? notes = freezed,
  }) {
    return _then(_PosTerminalModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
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
      updatedBy: freezed == updatedBy
          ? _self.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
