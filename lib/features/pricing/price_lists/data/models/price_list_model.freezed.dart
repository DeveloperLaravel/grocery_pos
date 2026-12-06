// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PriceListModel {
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

  /// Create a copy of PriceListModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PriceListModelCopyWith<PriceListModel> get copyWith =>
      _$PriceListModelCopyWithImpl<PriceListModel>(
          this as PriceListModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PriceListModel &&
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
    return 'PriceListModel(id: $id, name: $name, code: $code, description: $description, listType: $listType, customerId: $customerId, isDefault: $isDefault, isActive: $isActive, startsAt: $startsAt, endsAt: $endsAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $PriceListModelCopyWith<$Res> {
  factory $PriceListModelCopyWith(
          PriceListModel value, $Res Function(PriceListModel) _then) =
      _$PriceListModelCopyWithImpl;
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
class _$PriceListModelCopyWithImpl<$Res>
    implements $PriceListModelCopyWith<$Res> {
  _$PriceListModelCopyWithImpl(this._self, this._then);

  final PriceListModel _self;
  final $Res Function(PriceListModel) _then;

  /// Create a copy of PriceListModel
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

/// Adds pattern-matching-related methods to [PriceListModel].
extension PriceListModelPatterns on PriceListModel {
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
    TResult Function(_PriceListModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PriceListModel() when $default != null:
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
    TResult Function(_PriceListModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListModel():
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
    TResult? Function(_PriceListModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListModel() when $default != null:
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
      case _PriceListModel() when $default != null:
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
      case _PriceListModel():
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
      case _PriceListModel() when $default != null:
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

class _PriceListModel implements PriceListModel {
  const _PriceListModel(
      {required this.id,
      required this.name,
      this.code,
      this.description,
      required this.listType,
      this.customerId,
      required this.isDefault,
      required this.isActive,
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
  final String listType;
  @override
  final int? customerId;
  @override
  final bool isDefault;
  @override
  final bool isActive;
  @override
  final DateTime? startsAt;
  @override
  final DateTime? endsAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of PriceListModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PriceListModelCopyWith<_PriceListModel> get copyWith =>
      __$PriceListModelCopyWithImpl<_PriceListModel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PriceListModel &&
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
    return 'PriceListModel(id: $id, name: $name, code: $code, description: $description, listType: $listType, customerId: $customerId, isDefault: $isDefault, isActive: $isActive, startsAt: $startsAt, endsAt: $endsAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$PriceListModelCopyWith<$Res>
    implements $PriceListModelCopyWith<$Res> {
  factory _$PriceListModelCopyWith(
          _PriceListModel value, $Res Function(_PriceListModel) _then) =
      __$PriceListModelCopyWithImpl;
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
class __$PriceListModelCopyWithImpl<$Res>
    implements _$PriceListModelCopyWith<$Res> {
  __$PriceListModelCopyWithImpl(this._self, this._then);

  final _PriceListModel _self;
  final $Res Function(_PriceListModel) _then;

  /// Create a copy of PriceListModel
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
    return _then(_PriceListModel(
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
