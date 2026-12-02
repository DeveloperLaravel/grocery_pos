// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_register.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashRegister {
  int? get id;
  int get terminalId;
  int get storeId;
  String get registerCode;
  String get name;
  String? get description;
  String? get drawerCode;
  bool get isActive;
  bool get isDefault;
  int? get createdBy;
  int? get updatedBy;
  DateTime get createdAt;
  DateTime? get updatedAt;
  String? get notes;

  /// Create a copy of CashRegister
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashRegisterCopyWith<CashRegister> get copyWith =>
      _$CashRegisterCopyWithImpl<CashRegister>(
          this as CashRegister, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashRegister &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.registerCode, registerCode) ||
                other.registerCode == registerCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.drawerCode, drawerCode) ||
                other.drawerCode == drawerCode) &&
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
      terminalId,
      storeId,
      registerCode,
      name,
      description,
      drawerCode,
      isActive,
      isDefault,
      createdBy,
      updatedBy,
      createdAt,
      updatedAt,
      notes);

  @override
  String toString() {
    return 'CashRegister(id: $id, terminalId: $terminalId, storeId: $storeId, registerCode: $registerCode, name: $name, description: $description, drawerCode: $drawerCode, isActive: $isActive, isDefault: $isDefault, createdBy: $createdBy, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $CashRegisterCopyWith<$Res> {
  factory $CashRegisterCopyWith(
          CashRegister value, $Res Function(CashRegister) _then) =
      _$CashRegisterCopyWithImpl;
  @useResult
  $Res call(
      {int? id,
      int terminalId,
      int storeId,
      String registerCode,
      String name,
      String? description,
      String? drawerCode,
      bool isActive,
      bool isDefault,
      int? createdBy,
      int? updatedBy,
      DateTime createdAt,
      DateTime? updatedAt,
      String? notes});
}

/// @nodoc
class _$CashRegisterCopyWithImpl<$Res> implements $CashRegisterCopyWith<$Res> {
  _$CashRegisterCopyWithImpl(this._self, this._then);

  final CashRegister _self;
  final $Res Function(CashRegister) _then;

  /// Create a copy of CashRegister
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? terminalId = null,
    Object? storeId = null,
    Object? registerCode = null,
    Object? name = null,
    Object? description = freezed,
    Object? drawerCode = freezed,
    Object? isActive = null,
    Object? isDefault = null,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? notes = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      registerCode: null == registerCode
          ? _self.registerCode
          : registerCode // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      drawerCode: freezed == drawerCode
          ? _self.drawerCode
          : drawerCode // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [CashRegister].
extension CashRegisterPatterns on CashRegister {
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
    TResult Function(_CashRegister value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashRegister() when $default != null:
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
    TResult Function(_CashRegister value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashRegister():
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
    TResult? Function(_CashRegister value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashRegister() when $default != null:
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
            int? id,
            int terminalId,
            int storeId,
            String registerCode,
            String name,
            String? description,
            String? drawerCode,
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
      case _CashRegister() when $default != null:
        return $default(
            _that.id,
            _that.terminalId,
            _that.storeId,
            _that.registerCode,
            _that.name,
            _that.description,
            _that.drawerCode,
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
            int? id,
            int terminalId,
            int storeId,
            String registerCode,
            String name,
            String? description,
            String? drawerCode,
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
      case _CashRegister():
        return $default(
            _that.id,
            _that.terminalId,
            _that.storeId,
            _that.registerCode,
            _that.name,
            _that.description,
            _that.drawerCode,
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
            int? id,
            int terminalId,
            int storeId,
            String registerCode,
            String name,
            String? description,
            String? drawerCode,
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
      case _CashRegister() when $default != null:
        return $default(
            _that.id,
            _that.terminalId,
            _that.storeId,
            _that.registerCode,
            _that.name,
            _that.description,
            _that.drawerCode,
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

class _CashRegister implements CashRegister {
  const _CashRegister(
      {this.id,
      required this.terminalId,
      required this.storeId,
      required this.registerCode,
      required this.name,
      this.description,
      this.drawerCode,
      this.isActive = true,
      this.isDefault = false,
      this.createdBy,
      this.updatedBy,
      required this.createdAt,
      this.updatedAt,
      this.notes});

  @override
  final int? id;
  @override
  final int terminalId;
  @override
  final int storeId;
  @override
  final String registerCode;
  @override
  final String name;
  @override
  final String? description;
  @override
  final String? drawerCode;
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

  /// Create a copy of CashRegister
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashRegisterCopyWith<_CashRegister> get copyWith =>
      __$CashRegisterCopyWithImpl<_CashRegister>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashRegister &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.registerCode, registerCode) ||
                other.registerCode == registerCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.drawerCode, drawerCode) ||
                other.drawerCode == drawerCode) &&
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
      terminalId,
      storeId,
      registerCode,
      name,
      description,
      drawerCode,
      isActive,
      isDefault,
      createdBy,
      updatedBy,
      createdAt,
      updatedAt,
      notes);

  @override
  String toString() {
    return 'CashRegister(id: $id, terminalId: $terminalId, storeId: $storeId, registerCode: $registerCode, name: $name, description: $description, drawerCode: $drawerCode, isActive: $isActive, isDefault: $isDefault, createdBy: $createdBy, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$CashRegisterCopyWith<$Res>
    implements $CashRegisterCopyWith<$Res> {
  factory _$CashRegisterCopyWith(
          _CashRegister value, $Res Function(_CashRegister) _then) =
      __$CashRegisterCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? id,
      int terminalId,
      int storeId,
      String registerCode,
      String name,
      String? description,
      String? drawerCode,
      bool isActive,
      bool isDefault,
      int? createdBy,
      int? updatedBy,
      DateTime createdAt,
      DateTime? updatedAt,
      String? notes});
}

/// @nodoc
class __$CashRegisterCopyWithImpl<$Res>
    implements _$CashRegisterCopyWith<$Res> {
  __$CashRegisterCopyWithImpl(this._self, this._then);

  final _CashRegister _self;
  final $Res Function(_CashRegister) _then;

  /// Create a copy of CashRegister
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? terminalId = null,
    Object? storeId = null,
    Object? registerCode = null,
    Object? name = null,
    Object? description = freezed,
    Object? drawerCode = freezed,
    Object? isActive = null,
    Object? isDefault = null,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? notes = freezed,
  }) {
    return _then(_CashRegister(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      registerCode: null == registerCode
          ? _self.registerCode
          : registerCode // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      drawerCode: freezed == drawerCode
          ? _self.drawerCode
          : drawerCode // ignore: cast_nullable_to_non_nullable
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
