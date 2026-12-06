// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CouponInput {
  int? get discountRuleId;
  String get code;
  String get name;
  String get discountType;
  double get discountValue;
  double get minimumPurchase;
  double? get maximumDiscount;
  int? get usageLimit;
  int? get usageLimitPerCustomer;
  DateTime? get startsAt;
  DateTime? get expiresAt;
  bool get isActive;
  String? get description;

  /// Create a copy of CouponInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponInputCopyWith<CouponInput> get copyWith =>
      _$CouponInputCopyWithImpl<CouponInput>(this as CouponInput, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponInput &&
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
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      discountRuleId,
      code,
      name,
      discountType,
      discountValue,
      minimumPurchase,
      maximumDiscount,
      usageLimit,
      usageLimitPerCustomer,
      startsAt,
      expiresAt,
      isActive,
      description);

  @override
  String toString() {
    return 'CouponInput(discountRuleId: $discountRuleId, code: $code, name: $name, discountType: $discountType, discountValue: $discountValue, minimumPurchase: $minimumPurchase, maximumDiscount: $maximumDiscount, usageLimit: $usageLimit, usageLimitPerCustomer: $usageLimitPerCustomer, startsAt: $startsAt, expiresAt: $expiresAt, isActive: $isActive, description: $description)';
  }
}

/// @nodoc
abstract mixin class $CouponInputCopyWith<$Res> {
  factory $CouponInputCopyWith(
          CouponInput value, $Res Function(CouponInput) _then) =
      _$CouponInputCopyWithImpl;
  @useResult
  $Res call(
      {int? discountRuleId,
      String code,
      String name,
      String discountType,
      double discountValue,
      double minimumPurchase,
      double? maximumDiscount,
      int? usageLimit,
      int? usageLimitPerCustomer,
      DateTime? startsAt,
      DateTime? expiresAt,
      bool isActive,
      String? description});
}

/// @nodoc
class _$CouponInputCopyWithImpl<$Res> implements $CouponInputCopyWith<$Res> {
  _$CouponInputCopyWithImpl(this._self, this._then);

  final CouponInput _self;
  final $Res Function(CouponInput) _then;

  /// Create a copy of CouponInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? discountRuleId = freezed,
    Object? code = null,
    Object? name = null,
    Object? discountType = null,
    Object? discountValue = null,
    Object? minimumPurchase = null,
    Object? maximumDiscount = freezed,
    Object? usageLimit = freezed,
    Object? usageLimitPerCustomer = freezed,
    Object? startsAt = freezed,
    Object? expiresAt = freezed,
    Object? isActive = null,
    Object? description = freezed,
  }) {
    return _then(_self.copyWith(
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
    ));
  }
}

/// Adds pattern-matching-related methods to [CouponInput].
extension CouponInputPatterns on CouponInput {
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
    TResult Function(_CouponInput value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CouponInput() when $default != null:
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
    TResult Function(_CouponInput value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponInput():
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
    TResult? Function(_CouponInput value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponInput() when $default != null:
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
            int? discountRuleId,
            String code,
            String name,
            String discountType,
            double discountValue,
            double minimumPurchase,
            double? maximumDiscount,
            int? usageLimit,
            int? usageLimitPerCustomer,
            DateTime? startsAt,
            DateTime? expiresAt,
            bool isActive,
            String? description)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CouponInput() when $default != null:
        return $default(
            _that.discountRuleId,
            _that.code,
            _that.name,
            _that.discountType,
            _that.discountValue,
            _that.minimumPurchase,
            _that.maximumDiscount,
            _that.usageLimit,
            _that.usageLimitPerCustomer,
            _that.startsAt,
            _that.expiresAt,
            _that.isActive,
            _that.description);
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
            int? discountRuleId,
            String code,
            String name,
            String discountType,
            double discountValue,
            double minimumPurchase,
            double? maximumDiscount,
            int? usageLimit,
            int? usageLimitPerCustomer,
            DateTime? startsAt,
            DateTime? expiresAt,
            bool isActive,
            String? description)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponInput():
        return $default(
            _that.discountRuleId,
            _that.code,
            _that.name,
            _that.discountType,
            _that.discountValue,
            _that.minimumPurchase,
            _that.maximumDiscount,
            _that.usageLimit,
            _that.usageLimitPerCustomer,
            _that.startsAt,
            _that.expiresAt,
            _that.isActive,
            _that.description);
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
            int? discountRuleId,
            String code,
            String name,
            String discountType,
            double discountValue,
            double minimumPurchase,
            double? maximumDiscount,
            int? usageLimit,
            int? usageLimitPerCustomer,
            DateTime? startsAt,
            DateTime? expiresAt,
            bool isActive,
            String? description)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponInput() when $default != null:
        return $default(
            _that.discountRuleId,
            _that.code,
            _that.name,
            _that.discountType,
            _that.discountValue,
            _that.minimumPurchase,
            _that.maximumDiscount,
            _that.usageLimit,
            _that.usageLimitPerCustomer,
            _that.startsAt,
            _that.expiresAt,
            _that.isActive,
            _that.description);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CouponInput implements CouponInput {
  const _CouponInput(
      {this.discountRuleId,
      required this.code,
      required this.name,
      this.discountType = 'percentage',
      required this.discountValue,
      this.minimumPurchase = 0.0,
      this.maximumDiscount,
      this.usageLimit,
      this.usageLimitPerCustomer,
      this.startsAt,
      this.expiresAt,
      this.isActive = true,
      this.description});

  @override
  final int? discountRuleId;
  @override
  final String code;
  @override
  final String name;
  @override
  @JsonKey()
  final String discountType;
  @override
  final double discountValue;
  @override
  @JsonKey()
  final double minimumPurchase;
  @override
  final double? maximumDiscount;
  @override
  final int? usageLimit;
  @override
  final int? usageLimitPerCustomer;
  @override
  final DateTime? startsAt;
  @override
  final DateTime? expiresAt;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final String? description;

  /// Create a copy of CouponInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CouponInputCopyWith<_CouponInput> get copyWith =>
      __$CouponInputCopyWithImpl<_CouponInput>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CouponInput &&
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
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      discountRuleId,
      code,
      name,
      discountType,
      discountValue,
      minimumPurchase,
      maximumDiscount,
      usageLimit,
      usageLimitPerCustomer,
      startsAt,
      expiresAt,
      isActive,
      description);

  @override
  String toString() {
    return 'CouponInput(discountRuleId: $discountRuleId, code: $code, name: $name, discountType: $discountType, discountValue: $discountValue, minimumPurchase: $minimumPurchase, maximumDiscount: $maximumDiscount, usageLimit: $usageLimit, usageLimitPerCustomer: $usageLimitPerCustomer, startsAt: $startsAt, expiresAt: $expiresAt, isActive: $isActive, description: $description)';
  }
}

/// @nodoc
abstract mixin class _$CouponInputCopyWith<$Res>
    implements $CouponInputCopyWith<$Res> {
  factory _$CouponInputCopyWith(
          _CouponInput value, $Res Function(_CouponInput) _then) =
      __$CouponInputCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? discountRuleId,
      String code,
      String name,
      String discountType,
      double discountValue,
      double minimumPurchase,
      double? maximumDiscount,
      int? usageLimit,
      int? usageLimitPerCustomer,
      DateTime? startsAt,
      DateTime? expiresAt,
      bool isActive,
      String? description});
}

/// @nodoc
class __$CouponInputCopyWithImpl<$Res> implements _$CouponInputCopyWith<$Res> {
  __$CouponInputCopyWithImpl(this._self, this._then);

  final _CouponInput _self;
  final $Res Function(_CouponInput) _then;

  /// Create a copy of CouponInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? discountRuleId = freezed,
    Object? code = null,
    Object? name = null,
    Object? discountType = null,
    Object? discountValue = null,
    Object? minimumPurchase = null,
    Object? maximumDiscount = freezed,
    Object? usageLimit = freezed,
    Object? usageLimitPerCustomer = freezed,
    Object? startsAt = freezed,
    Object? expiresAt = freezed,
    Object? isActive = null,
    Object? description = freezed,
  }) {
    return _then(_CouponInput(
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
    ));
  }
}

// dart format on
