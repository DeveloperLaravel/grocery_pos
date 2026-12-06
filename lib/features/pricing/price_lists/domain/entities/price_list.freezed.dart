// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PriceList {
  int get id;
  String get name;
  String? get code;
  String? get description;
  String get listType;
  int? get customerId;
  bool get isDefault;
  bool get isActive;
  DateTime? get startsAt;
  DateTime? get endsAt;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of PriceList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PriceListCopyWith<PriceList> get copyWith =>
      _$PriceListCopyWithImpl<PriceList>(this as PriceList, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PriceList &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.listType, listType) ||
                other.listType == listType) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      code,
      description,
      listType,
      customerId,
      isDefault,
      isActive,
      startsAt,
      endsAt,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'PriceList(id: $id, name: $name, code: $code, description: $description, listType: $listType, customerId: $customerId, isDefault: $isDefault, isActive: $isActive, startsAt: $startsAt, endsAt: $endsAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $PriceListCopyWith<$Res> {
  factory $PriceListCopyWith(PriceList value, $Res Function(PriceList) _then) =
      _$PriceListCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String name,
      String? code,
      String? description,
      String listType,
      int? customerId,
      bool isDefault,
      bool isActive,
      DateTime? startsAt,
      DateTime? endsAt,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$PriceListCopyWithImpl<$Res> implements $PriceListCopyWith<$Res> {
  _$PriceListCopyWithImpl(this._self, this._then);

  final PriceList _self;
  final $Res Function(PriceList) _then;

  /// Create a copy of PriceList
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = freezed,
    Object? description = freezed,
    Object? listType = null,
    Object? customerId = freezed,
    Object? isDefault = null,
    Object? isActive = null,
    Object? startsAt = freezed,
    Object? endsAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      listType: null == listType
          ? _self.listType
          : listType // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: freezed == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      isDefault: null == isDefault
          ? _self.isDefault
          : isDefault // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      startsAt: freezed == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endsAt: freezed == endsAt
          ? _self.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PriceList].
extension PriceListPatterns on PriceList {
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
    TResult Function(_PriceList value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PriceList() when $default != null:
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
    TResult Function(_PriceList value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceList():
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
    TResult? Function(_PriceList value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceList() when $default != null:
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
            String name,
            String? code,
            String? description,
            String listType,
            int? customerId,
            bool isDefault,
            bool isActive,
            DateTime? startsAt,
            DateTime? endsAt,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PriceList() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.code,
            _that.description,
            _that.listType,
            _that.customerId,
            _that.isDefault,
            _that.isActive,
            _that.startsAt,
            _that.endsAt,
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
            String name,
            String? code,
            String? description,
            String listType,
            int? customerId,
            bool isDefault,
            bool isActive,
            DateTime? startsAt,
            DateTime? endsAt,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceList():
        return $default(
            _that.id,
            _that.name,
            _that.code,
            _that.description,
            _that.listType,
            _that.customerId,
            _that.isDefault,
            _that.isActive,
            _that.startsAt,
            _that.endsAt,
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
            String name,
            String? code,
            String? description,
            String listType,
            int? customerId,
            bool isDefault,
            bool isActive,
            DateTime? startsAt,
            DateTime? endsAt,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceList() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.code,
            _that.description,
            _that.listType,
            _that.customerId,
            _that.isDefault,
            _that.isActive,
            _that.startsAt,
            _that.endsAt,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PriceList implements PriceList {
  const _PriceList(
      {required this.id,
      required this.name,
      this.code,
      this.description,
      this.listType = 'retail',
      this.customerId,
      this.isDefault = false,
      this.isActive = true,
      this.startsAt,
      this.endsAt,
      required this.createdAt,
      this.updatedAt});

  @override
  final int id;
  @override
  final String name;
  @override
  final String? code;
  @override
  final String? description;
  @override
  @JsonKey()
  final String listType;
  @override
  final int? customerId;
  @override
  @JsonKey()
  final bool isDefault;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final DateTime? startsAt;
  @override
  final DateTime? endsAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of PriceList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PriceListCopyWith<_PriceList> get copyWith =>
      __$PriceListCopyWithImpl<_PriceList>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PriceList &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.listType, listType) ||
                other.listType == listType) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      code,
      description,
      listType,
      customerId,
      isDefault,
      isActive,
      startsAt,
      endsAt,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'PriceList(id: $id, name: $name, code: $code, description: $description, listType: $listType, customerId: $customerId, isDefault: $isDefault, isActive: $isActive, startsAt: $startsAt, endsAt: $endsAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$PriceListCopyWith<$Res>
    implements $PriceListCopyWith<$Res> {
  factory _$PriceListCopyWith(
          _PriceList value, $Res Function(_PriceList) _then) =
      __$PriceListCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String? code,
      String? description,
      String listType,
      int? customerId,
      bool isDefault,
      bool isActive,
      DateTime? startsAt,
      DateTime? endsAt,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$PriceListCopyWithImpl<$Res> implements _$PriceListCopyWith<$Res> {
  __$PriceListCopyWithImpl(this._self, this._then);

  final _PriceList _self;
  final $Res Function(_PriceList) _then;

  /// Create a copy of PriceList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = freezed,
    Object? description = freezed,
    Object? listType = null,
    Object? customerId = freezed,
    Object? isDefault = null,
    Object? isActive = null,
    Object? startsAt = freezed,
    Object? endsAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_PriceList(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      listType: null == listType
          ? _self.listType
          : listType // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: freezed == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      isDefault: null == isDefault
          ? _self.isDefault
          : isDefault // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      startsAt: freezed == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endsAt: freezed == endsAt
          ? _self.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
