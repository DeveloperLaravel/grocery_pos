// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CouponModel {
  int get id;
  int? get discountRuleId;
  String get code;
  String get name;
  String get discountType;
  double get discountValue;
  double get minimumPurchase;
  double? get maximumDiscount;
  int? get usageLimit;
  int? get usageLimitPerCustomer;
  int get usageCount;
  DateTime? get startsAt;
  DateTime? get expiresAt;
  bool get isActive;
  String? get description;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of CouponModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponModelCopyWith<CouponModel> get copyWith =>
      _$CouponModelCopyWithImpl<CouponModel>(this as CouponModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.discountRuleId, discountRuleId) ||
                other.discountRuleId == discountRuleId) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.discountType, discountType) ||
                other.discountType == discountType) &&
            (identical(other.discountValue, discountValue) ||
                other.discountValue == discountValue) &&
            (identical(other.minimumPurchase, minimumPurchase) ||
                other.minimumPurchase == minimumPurchase) &&
            (identical(other.maximumDiscount, maximumDiscount) ||
                other.maximumDiscount == maximumDiscount) &&
            (identical(other.usageLimit, usageLimit) ||
                other.usageLimit == usageLimit) &&
            (identical(other.usageLimitPerCustomer, usageLimitPerCustomer) ||
                other.usageLimitPerCustomer == usageLimitPerCustomer) &&
            (identical(other.usageCount, usageCount) ||
                other.usageCount == usageCount) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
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
      discountRuleId,
      code,
      name,
      discountType,
      discountValue,
      minimumPurchase,
      maximumDiscount,
      usageLimit,
      usageLimitPerCustomer,
      usageCount,
      startsAt,
      expiresAt,
      isActive,
      description,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'CouponModel(id: $id, discountRuleId: $discountRuleId, code: $code, name: $name, discountType: $discountType, discountValue: $discountValue, minimumPurchase: $minimumPurchase, maximumDiscount: $maximumDiscount, usageLimit: $usageLimit, usageLimitPerCustomer: $usageLimitPerCustomer, usageCount: $usageCount, startsAt: $startsAt, expiresAt: $expiresAt, isActive: $isActive, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $CouponModelCopyWith<$Res> {
  factory $CouponModelCopyWith(
          CouponModel value, $Res Function(CouponModel) _then) =
      _$CouponModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int? discountRuleId,
      String code,
      String name,
      String discountType,
      double discountValue,
      double minimumPurchase,
      double? maximumDiscount,
      int? usageLimit,
      int? usageLimitPerCustomer,
      int usageCount,
      DateTime? startsAt,
      DateTime? expiresAt,
      bool isActive,
      String? description,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$CouponModelCopyWithImpl<$Res> implements $CouponModelCopyWith<$Res> {
  _$CouponModelCopyWithImpl(this._self, this._then);

  final CouponModel _self;
  final $Res Function(CouponModel) _then;

  /// Create a copy of CouponModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? discountRuleId = freezed,
    Object? code = null,
    Object? name = null,
    Object? discountType = null,
    Object? discountValue = null,
    Object? minimumPurchase = null,
    Object? maximumDiscount = freezed,
    Object? usageLimit = freezed,
    Object? usageLimitPerCustomer = freezed,
    Object? usageCount = null,
    Object? startsAt = freezed,
    Object? expiresAt = freezed,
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
      discountRuleId: freezed == discountRuleId
          ? _self.discountRuleId
          : discountRuleId // ignore: cast_nullable_to_non_nullable
              as int?,
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      discountType: null == discountType
          ? _self.discountType
          : discountType // ignore: cast_nullable_to_non_nullable
              as String,
      discountValue: null == discountValue
          ? _self.discountValue
          : discountValue // ignore: cast_nullable_to_non_nullable
              as double,
      minimumPurchase: null == minimumPurchase
          ? _self.minimumPurchase
          : minimumPurchase // ignore: cast_nullable_to_non_nullable
              as double,
      maximumDiscount: freezed == maximumDiscount
          ? _self.maximumDiscount
          : maximumDiscount // ignore: cast_nullable_to_non_nullable
              as double?,
      usageLimit: freezed == usageLimit
          ? _self.usageLimit
          : usageLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      usageLimitPerCustomer: freezed == usageLimitPerCustomer
          ? _self.usageLimitPerCustomer
          : usageLimitPerCustomer // ignore: cast_nullable_to_non_nullable
              as int?,
      usageCount: null == usageCount
          ? _self.usageCount
          : usageCount // ignore: cast_nullable_to_non_nullable
              as int,
      startsAt: freezed == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresAt: freezed == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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

/// Adds pattern-matching-related methods to [CouponModel].
extension CouponModelPatterns on CouponModel {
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
    TResult Function(_CouponModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CouponModel() when $default != null:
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
    TResult Function(_CouponModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponModel():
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
    TResult? Function(_CouponModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponModel() when $default != null:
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
            int? discountRuleId,
            String code,
            String name,
            String discountType,
            double discountValue,
            double minimumPurchase,
            double? maximumDiscount,
            int? usageLimit,
            int? usageLimitPerCustomer,
            int usageCount,
            DateTime? startsAt,
            DateTime? expiresAt,
            bool isActive,
            String? description,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CouponModel() when $default != null:
        return $default(
            _that.id,
            _that.discountRuleId,
            _that.code,
            _that.name,
            _that.discountType,
            _that.discountValue,
            _that.minimumPurchase,
            _that.maximumDiscount,
            _that.usageLimit,
            _that.usageLimitPerCustomer,
            _that.usageCount,
            _that.startsAt,
            _that.expiresAt,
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
            int? discountRuleId,
            String code,
            String name,
            String discountType,
            double discountValue,
            double minimumPurchase,
            double? maximumDiscount,
            int? usageLimit,
            int? usageLimitPerCustomer,
            int usageCount,
            DateTime? startsAt,
            DateTime? expiresAt,
            bool isActive,
            String? description,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponModel():
        return $default(
            _that.id,
            _that.discountRuleId,
            _that.code,
            _that.name,
            _that.discountType,
            _that.discountValue,
            _that.minimumPurchase,
            _that.maximumDiscount,
            _that.usageLimit,
            _that.usageLimitPerCustomer,
            _that.usageCount,
            _that.startsAt,
            _that.expiresAt,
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
            int? discountRuleId,
            String code,
            String name,
            String discountType,
            double discountValue,
            double minimumPurchase,
            double? maximumDiscount,
            int? usageLimit,
            int? usageLimitPerCustomer,
            int usageCount,
            DateTime? startsAt,
            DateTime? expiresAt,
            bool isActive,
            String? description,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponModel() when $default != null:
        return $default(
            _that.id,
            _that.discountRuleId,
            _that.code,
            _that.name,
            _that.discountType,
            _that.discountValue,
            _that.minimumPurchase,
            _that.maximumDiscount,
            _that.usageLimit,
            _that.usageLimitPerCustomer,
            _that.usageCount,
            _that.startsAt,
            _that.expiresAt,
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

class _CouponModel implements CouponModel {
  const _CouponModel(
      {required this.id,
      this.discountRuleId,
      required this.code,
      required this.name,
      required this.discountType,
      required this.discountValue,
      required this.minimumPurchase,
      this.maximumDiscount,
      this.usageLimit,
      this.usageLimitPerCustomer,
      required this.usageCount,
      this.startsAt,
      this.expiresAt,
      required this.isActive,
      this.description,
      required this.createdAt,
      this.updatedAt});

  @override
  final int id;
  @override
  final int? discountRuleId;
  @override
  final String code;
  @override
  final String name;
  @override
  final String discountType;
  @override
  final double discountValue;
  @override
  final double minimumPurchase;
  @override
  final double? maximumDiscount;
  @override
  final int? usageLimit;
  @override
  final int? usageLimitPerCustomer;
  @override
  final int usageCount;
  @override
  final DateTime? startsAt;
  @override
  final DateTime? expiresAt;
  @override
  final bool isActive;
  @override
  final String? description;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of CouponModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CouponModelCopyWith<_CouponModel> get copyWith =>
      __$CouponModelCopyWithImpl<_CouponModel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CouponModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.discountRuleId, discountRuleId) ||
                other.discountRuleId == discountRuleId) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.discountType, discountType) ||
                other.discountType == discountType) &&
            (identical(other.discountValue, discountValue) ||
                other.discountValue == discountValue) &&
            (identical(other.minimumPurchase, minimumPurchase) ||
                other.minimumPurchase == minimumPurchase) &&
            (identical(other.maximumDiscount, maximumDiscount) ||
                other.maximumDiscount == maximumDiscount) &&
            (identical(other.usageLimit, usageLimit) ||
                other.usageLimit == usageLimit) &&
            (identical(other.usageLimitPerCustomer, usageLimitPerCustomer) ||
                other.usageLimitPerCustomer == usageLimitPerCustomer) &&
            (identical(other.usageCount, usageCount) ||
                other.usageCount == usageCount) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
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
      discountRuleId,
      code,
      name,
      discountType,
      discountValue,
      minimumPurchase,
      maximumDiscount,
      usageLimit,
      usageLimitPerCustomer,
      usageCount,
      startsAt,
      expiresAt,
      isActive,
      description,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'CouponModel(id: $id, discountRuleId: $discountRuleId, code: $code, name: $name, discountType: $discountType, discountValue: $discountValue, minimumPurchase: $minimumPurchase, maximumDiscount: $maximumDiscount, usageLimit: $usageLimit, usageLimitPerCustomer: $usageLimitPerCustomer, usageCount: $usageCount, startsAt: $startsAt, expiresAt: $expiresAt, isActive: $isActive, description: $description, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$CouponModelCopyWith<$Res>
    implements $CouponModelCopyWith<$Res> {
  factory _$CouponModelCopyWith(
          _CouponModel value, $Res Function(_CouponModel) _then) =
      __$CouponModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int? discountRuleId,
      String code,
      String name,
      String discountType,
      double discountValue,
      double minimumPurchase,
      double? maximumDiscount,
      int? usageLimit,
      int? usageLimitPerCustomer,
      int usageCount,
      DateTime? startsAt,
      DateTime? expiresAt,
      bool isActive,
      String? description,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$CouponModelCopyWithImpl<$Res> implements _$CouponModelCopyWith<$Res> {
  __$CouponModelCopyWithImpl(this._self, this._then);

  final _CouponModel _self;
  final $Res Function(_CouponModel) _then;

  /// Create a copy of CouponModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? discountRuleId = freezed,
    Object? code = null,
    Object? name = null,
    Object? discountType = null,
    Object? discountValue = null,
    Object? minimumPurchase = null,
    Object? maximumDiscount = freezed,
    Object? usageLimit = freezed,
    Object? usageLimitPerCustomer = freezed,
    Object? usageCount = null,
    Object? startsAt = freezed,
    Object? expiresAt = freezed,
    Object? isActive = null,
    Object? description = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_CouponModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      discountRuleId: freezed == discountRuleId
          ? _self.discountRuleId
          : discountRuleId // ignore: cast_nullable_to_non_nullable
              as int?,
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      discountType: null == discountType
          ? _self.discountType
          : discountType // ignore: cast_nullable_to_non_nullable
              as String,
      discountValue: null == discountValue
          ? _self.discountValue
          : discountValue // ignore: cast_nullable_to_non_nullable
              as double,
      minimumPurchase: null == minimumPurchase
          ? _self.minimumPurchase
          : minimumPurchase // ignore: cast_nullable_to_non_nullable
              as double,
      maximumDiscount: freezed == maximumDiscount
          ? _self.maximumDiscount
          : maximumDiscount // ignore: cast_nullable_to_non_nullable
              as double?,
      usageLimit: freezed == usageLimit
          ? _self.usageLimit
          : usageLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      usageLimitPerCustomer: freezed == usageLimitPerCustomer
          ? _self.usageLimitPerCustomer
          : usageLimitPerCustomer // ignore: cast_nullable_to_non_nullable
              as int?,
      usageCount: null == usageCount
          ? _self.usageCount
          : usageCount // ignore: cast_nullable_to_non_nullable
              as int,
      startsAt: freezed == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresAt: freezed == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
