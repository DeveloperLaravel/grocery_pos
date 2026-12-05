// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tax.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Tax {
  int get id;
  String get name;
  String? get code;
  TaxType get taxType;
  double get rate;
  bool get isInclusive;
  bool get isCompound;
  bool get isDefault;
  bool get isActive;
  String? get description;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of Tax
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TaxCopyWith<Tax> get copyWith =>
      _$TaxCopyWithImpl<Tax>(this as Tax, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Tax &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.taxType, taxType) || other.taxType == taxType) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.isInclusive, isInclusive) ||
                other.isInclusive == isInclusive) &&
            (identical(other.isCompound, isCompound) ||
                other.isCompound == isCompound) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.description, description) ||
                other.description == description) &&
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
      taxType,
      rate,
      isInclusive,
      isCompound,
      isDefault,
      isActive,
      description,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'Tax(id: $id, name: $name, code: $code, taxType: $taxType, rate: $rate, isInclusive: $isInclusive, isCompound: $isCompound, isDefault: $isDefault, isActive: $isActive, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $TaxCopyWith<$Res> {
  factory $TaxCopyWith(Tax value, $Res Function(Tax) _then) = _$TaxCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String name,
      String? code,
      TaxType taxType,
      double rate,
      bool isInclusive,
      bool isCompound,
      bool isDefault,
      bool isActive,
      String? description,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$TaxCopyWithImpl<$Res> implements $TaxCopyWith<$Res> {
  _$TaxCopyWithImpl(this._self, this._then);

  final Tax _self;
  final $Res Function(Tax) _then;

  /// Create a copy of Tax
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = freezed,
    Object? taxType = null,
    Object? rate = null,
    Object? isInclusive = null,
    Object? isCompound = null,
    Object? isDefault = null,
    Object? isActive = null,
    Object? description = freezed,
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
      taxType: null == taxType
          ? _self.taxType
          : taxType // ignore: cast_nullable_to_non_nullable
              as TaxType,
      rate: null == rate
          ? _self.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as double,
      isInclusive: null == isInclusive
          ? _self.isInclusive
          : isInclusive // ignore: cast_nullable_to_non_nullable
              as bool,
      isCompound: null == isCompound
          ? _self.isCompound
          : isCompound // ignore: cast_nullable_to_non_nullable
              as bool,
      isDefault: null == isDefault
          ? _self.isDefault
          : isDefault // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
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

/// Adds pattern-matching-related methods to [Tax].
extension TaxPatterns on Tax {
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
    TResult Function(_Tax value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Tax() when $default != null:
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
    TResult Function(_Tax value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Tax():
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
    TResult? Function(_Tax value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Tax() when $default != null:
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
            TaxType taxType,
            double rate,
            bool isInclusive,
            bool isCompound,
            bool isDefault,
            bool isActive,
            String? description,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Tax() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.code,
            _that.taxType,
            _that.rate,
            _that.isInclusive,
            _that.isCompound,
            _that.isDefault,
            _that.isActive,
            _that.description,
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
            TaxType taxType,
            double rate,
            bool isInclusive,
            bool isCompound,
            bool isDefault,
            bool isActive,
            String? description,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Tax():
        return $default(
            _that.id,
            _that.name,
            _that.code,
            _that.taxType,
            _that.rate,
            _that.isInclusive,
            _that.isCompound,
            _that.isDefault,
            _that.isActive,
            _that.description,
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
            TaxType taxType,
            double rate,
            bool isInclusive,
            bool isCompound,
            bool isDefault,
            bool isActive,
            String? description,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Tax() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.code,
            _that.taxType,
            _that.rate,
            _that.isInclusive,
            _that.isCompound,
            _that.isDefault,
            _that.isActive,
            _that.description,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Tax implements Tax {
  const _Tax(
      {required this.id,
      required this.name,
      this.code,
      this.taxType = TaxType.percentage,
      required this.rate,
      this.isInclusive = false,
      this.isCompound = false,
      this.isDefault = false,
      this.isActive = true,
      this.description,
      required this.createdAt,
      this.updatedAt});

  @override
  final int id;
  @override
  final String name;
  @override
  final String? code;
  @override
  @JsonKey()
  final TaxType taxType;
  @override
  final double rate;
  @override
  @JsonKey()
  final bool isInclusive;
  @override
  @JsonKey()
  final bool isCompound;
  @override
  @JsonKey()
  final bool isDefault;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final String? description;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of Tax
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TaxCopyWith<_Tax> get copyWith =>
      __$TaxCopyWithImpl<_Tax>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Tax &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.taxType, taxType) || other.taxType == taxType) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.isInclusive, isInclusive) ||
                other.isInclusive == isInclusive) &&
            (identical(other.isCompound, isCompound) ||
                other.isCompound == isCompound) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.description, description) ||
                other.description == description) &&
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
      taxType,
      rate,
      isInclusive,
      isCompound,
      isDefault,
      isActive,
      description,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'Tax(id: $id, name: $name, code: $code, taxType: $taxType, rate: $rate, isInclusive: $isInclusive, isCompound: $isCompound, isDefault: $isDefault, isActive: $isActive, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$TaxCopyWith<$Res> implements $TaxCopyWith<$Res> {
  factory _$TaxCopyWith(_Tax value, $Res Function(_Tax) _then) =
      __$TaxCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String? code,
      TaxType taxType,
      double rate,
      bool isInclusive,
      bool isCompound,
      bool isDefault,
      bool isActive,
      String? description,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$TaxCopyWithImpl<$Res> implements _$TaxCopyWith<$Res> {
  __$TaxCopyWithImpl(this._self, this._then);

  final _Tax _self;
  final $Res Function(_Tax) _then;

  /// Create a copy of Tax
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = freezed,
    Object? taxType = null,
    Object? rate = null,
    Object? isInclusive = null,
    Object? isCompound = null,
    Object? isDefault = null,
    Object? isActive = null,
    Object? description = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_Tax(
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
      taxType: null == taxType
          ? _self.taxType
          : taxType // ignore: cast_nullable_to_non_nullable
              as TaxType,
      rate: null == rate
          ? _self.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as double,
      isInclusive: null == isInclusive
          ? _self.isInclusive
          : isInclusive // ignore: cast_nullable_to_non_nullable
              as bool,
      isCompound: null == isCompound
          ? _self.isCompound
          : isCompound // ignore: cast_nullable_to_non_nullable
              as bool,
      isDefault: null == isDefault
          ? _self.isDefault
          : isDefault // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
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
