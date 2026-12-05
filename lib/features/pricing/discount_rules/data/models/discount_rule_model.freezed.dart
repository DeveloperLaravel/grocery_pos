// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discount_rule_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiscountRuleModel {
  int get id;
  String get name;
  String? get code;
  DiscountType get discountType;
  DiscountAppliesTo get appliesTo;
  int? get productId;
  double get discountValue;
  double get minimumAmount;
  double? get maximumDiscount;
  double get minimumQuantity;
  bool get allowWithOtherDiscounts;
  DateTime? get startsAt;
  DateTime? get endsAt;
  int get priority;
  bool get isActive;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of DiscountRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DiscountRuleModelCopyWith<DiscountRuleModel> get copyWith =>
      _$DiscountRuleModelCopyWithImpl<DiscountRuleModel>(
          this as DiscountRuleModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DiscountRuleModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.discountType, discountType) ||
                other.discountType == discountType) &&
            (identical(other.appliesTo, appliesTo) ||
                other.appliesTo == appliesTo) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.discountValue, discountValue) ||
                other.discountValue == discountValue) &&
            (identical(other.minimumAmount, minimumAmount) ||
                other.minimumAmount == minimumAmount) &&
            (identical(other.maximumDiscount, maximumDiscount) ||
                other.maximumDiscount == maximumDiscount) &&
            (identical(other.minimumQuantity, minimumQuantity) ||
                other.minimumQuantity == minimumQuantity) &&
            (identical(
                    other.allowWithOtherDiscounts, allowWithOtherDiscounts) ||
                other.allowWithOtherDiscounts == allowWithOtherDiscounts) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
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
      discountType,
      appliesTo,
      productId,
      discountValue,
      minimumAmount,
      maximumDiscount,
      minimumQuantity,
      allowWithOtherDiscounts,
      startsAt,
      endsAt,
      priority,
      isActive,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'DiscountRuleModel(id: $id, name: $name, code: $code, discountType: $discountType, appliesTo: $appliesTo, productId: $productId, discountValue: $discountValue, minimumAmount: $minimumAmount, maximumDiscount: $maximumDiscount, minimumQuantity: $minimumQuantity, allowWithOtherDiscounts: $allowWithOtherDiscounts, startsAt: $startsAt, endsAt: $endsAt, priority: $priority, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $DiscountRuleModelCopyWith<$Res> {
  factory $DiscountRuleModelCopyWith(
          DiscountRuleModel value, $Res Function(DiscountRuleModel) _then) =
      _$DiscountRuleModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String name,
      String? code,
      DiscountType discountType,
      DiscountAppliesTo appliesTo,
      int? productId,
      double discountValue,
      double minimumAmount,
      double? maximumDiscount,
      double minimumQuantity,
      bool allowWithOtherDiscounts,
      DateTime? startsAt,
      DateTime? endsAt,
      int priority,
      bool isActive,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$DiscountRuleModelCopyWithImpl<$Res>
    implements $DiscountRuleModelCopyWith<$Res> {
  _$DiscountRuleModelCopyWithImpl(this._self, this._then);

  final DiscountRuleModel _self;
  final $Res Function(DiscountRuleModel) _then;

  /// Create a copy of DiscountRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = freezed,
    Object? discountType = null,
    Object? appliesTo = null,
    Object? productId = freezed,
    Object? discountValue = null,
    Object? minimumAmount = null,
    Object? maximumDiscount = freezed,
    Object? minimumQuantity = null,
    Object? allowWithOtherDiscounts = null,
    Object? startsAt = freezed,
    Object? endsAt = freezed,
    Object? priority = null,
    Object? isActive = null,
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
      discountType: null == discountType
          ? _self.discountType
          : discountType // ignore: cast_nullable_to_non_nullable
              as DiscountType,
      appliesTo: null == appliesTo
          ? _self.appliesTo
          : appliesTo // ignore: cast_nullable_to_non_nullable
              as DiscountAppliesTo,
      productId: freezed == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int?,
      discountValue: null == discountValue
          ? _self.discountValue
          : discountValue // ignore: cast_nullable_to_non_nullable
              as double,
      minimumAmount: null == minimumAmount
          ? _self.minimumAmount
          : minimumAmount // ignore: cast_nullable_to_non_nullable
              as double,
      maximumDiscount: freezed == maximumDiscount
          ? _self.maximumDiscount
          : maximumDiscount // ignore: cast_nullable_to_non_nullable
              as double?,
      minimumQuantity: null == minimumQuantity
          ? _self.minimumQuantity
          : minimumQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      allowWithOtherDiscounts: null == allowWithOtherDiscounts
          ? _self.allowWithOtherDiscounts
          : allowWithOtherDiscounts // ignore: cast_nullable_to_non_nullable
              as bool,
      startsAt: freezed == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endsAt: freezed == endsAt
          ? _self.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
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

/// Adds pattern-matching-related methods to [DiscountRuleModel].
extension DiscountRuleModelPatterns on DiscountRuleModel {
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
    TResult Function(_DiscountRuleModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscountRuleModel() when $default != null:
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
    TResult Function(_DiscountRuleModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscountRuleModel():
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
    TResult? Function(_DiscountRuleModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscountRuleModel() when $default != null:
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
            DiscountType discountType,
            DiscountAppliesTo appliesTo,
            int? productId,
            double discountValue,
            double minimumAmount,
            double? maximumDiscount,
            double minimumQuantity,
            bool allowWithOtherDiscounts,
            DateTime? startsAt,
            DateTime? endsAt,
            int priority,
            bool isActive,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscountRuleModel() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.code,
            _that.discountType,
            _that.appliesTo,
            _that.productId,
            _that.discountValue,
            _that.minimumAmount,
            _that.maximumDiscount,
            _that.minimumQuantity,
            _that.allowWithOtherDiscounts,
            _that.startsAt,
            _that.endsAt,
            _that.priority,
            _that.isActive,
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
            DiscountType discountType,
            DiscountAppliesTo appliesTo,
            int? productId,
            double discountValue,
            double minimumAmount,
            double? maximumDiscount,
            double minimumQuantity,
            bool allowWithOtherDiscounts,
            DateTime? startsAt,
            DateTime? endsAt,
            int priority,
            bool isActive,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscountRuleModel():
        return $default(
            _that.id,
            _that.name,
            _that.code,
            _that.discountType,
            _that.appliesTo,
            _that.productId,
            _that.discountValue,
            _that.minimumAmount,
            _that.maximumDiscount,
            _that.minimumQuantity,
            _that.allowWithOtherDiscounts,
            _that.startsAt,
            _that.endsAt,
            _that.priority,
            _that.isActive,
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
            DiscountType discountType,
            DiscountAppliesTo appliesTo,
            int? productId,
            double discountValue,
            double minimumAmount,
            double? maximumDiscount,
            double minimumQuantity,
            bool allowWithOtherDiscounts,
            DateTime? startsAt,
            DateTime? endsAt,
            int priority,
            bool isActive,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscountRuleModel() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.code,
            _that.discountType,
            _that.appliesTo,
            _that.productId,
            _that.discountValue,
            _that.minimumAmount,
            _that.maximumDiscount,
            _that.minimumQuantity,
            _that.allowWithOtherDiscounts,
            _that.startsAt,
            _that.endsAt,
            _that.priority,
            _that.isActive,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DiscountRuleModel extends DiscountRuleModel {
  const _DiscountRuleModel(
      {required this.id,
      required this.name,
      this.code,
      this.discountType = DiscountType.percentage,
      this.appliesTo = DiscountAppliesTo.invoice,
      this.productId,
      required this.discountValue,
      this.minimumAmount = 0,
      this.maximumDiscount,
      this.minimumQuantity = 0,
      this.allowWithOtherDiscounts = false,
      this.startsAt,
      this.endsAt,
      this.priority = 0,
      this.isActive = true,
      required this.createdAt,
      this.updatedAt})
      : super._();

  @override
  final int id;
  @override
  final String name;
  @override
  final String? code;
  @override
  @JsonKey()
  final DiscountType discountType;
  @override
  @JsonKey()
  final DiscountAppliesTo appliesTo;
  @override
  final int? productId;
  @override
  final double discountValue;
  @override
  @JsonKey()
  final double minimumAmount;
  @override
  final double? maximumDiscount;
  @override
  @JsonKey()
  final double minimumQuantity;
  @override
  @JsonKey()
  final bool allowWithOtherDiscounts;
  @override
  final DateTime? startsAt;
  @override
  final DateTime? endsAt;
  @override
  @JsonKey()
  final int priority;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of DiscountRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DiscountRuleModelCopyWith<_DiscountRuleModel> get copyWith =>
      __$DiscountRuleModelCopyWithImpl<_DiscountRuleModel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DiscountRuleModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.discountType, discountType) ||
                other.discountType == discountType) &&
            (identical(other.appliesTo, appliesTo) ||
                other.appliesTo == appliesTo) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.discountValue, discountValue) ||
                other.discountValue == discountValue) &&
            (identical(other.minimumAmount, minimumAmount) ||
                other.minimumAmount == minimumAmount) &&
            (identical(other.maximumDiscount, maximumDiscount) ||
                other.maximumDiscount == maximumDiscount) &&
            (identical(other.minimumQuantity, minimumQuantity) ||
                other.minimumQuantity == minimumQuantity) &&
            (identical(
                    other.allowWithOtherDiscounts, allowWithOtherDiscounts) ||
                other.allowWithOtherDiscounts == allowWithOtherDiscounts) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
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
      discountType,
      appliesTo,
      productId,
      discountValue,
      minimumAmount,
      maximumDiscount,
      minimumQuantity,
      allowWithOtherDiscounts,
      startsAt,
      endsAt,
      priority,
      isActive,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'DiscountRuleModel(id: $id, name: $name, code: $code, discountType: $discountType, appliesTo: $appliesTo, productId: $productId, discountValue: $discountValue, minimumAmount: $minimumAmount, maximumDiscount: $maximumDiscount, minimumQuantity: $minimumQuantity, allowWithOtherDiscounts: $allowWithOtherDiscounts, startsAt: $startsAt, endsAt: $endsAt, priority: $priority, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$DiscountRuleModelCopyWith<$Res>
    implements $DiscountRuleModelCopyWith<$Res> {
  factory _$DiscountRuleModelCopyWith(
          _DiscountRuleModel value, $Res Function(_DiscountRuleModel) _then) =
      __$DiscountRuleModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String? code,
      DiscountType discountType,
      DiscountAppliesTo appliesTo,
      int? productId,
      double discountValue,
      double minimumAmount,
      double? maximumDiscount,
      double minimumQuantity,
      bool allowWithOtherDiscounts,
      DateTime? startsAt,
      DateTime? endsAt,
      int priority,
      bool isActive,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$DiscountRuleModelCopyWithImpl<$Res>
    implements _$DiscountRuleModelCopyWith<$Res> {
  __$DiscountRuleModelCopyWithImpl(this._self, this._then);

  final _DiscountRuleModel _self;
  final $Res Function(_DiscountRuleModel) _then;

  /// Create a copy of DiscountRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = freezed,
    Object? discountType = null,
    Object? appliesTo = null,
    Object? productId = freezed,
    Object? discountValue = null,
    Object? minimumAmount = null,
    Object? maximumDiscount = freezed,
    Object? minimumQuantity = null,
    Object? allowWithOtherDiscounts = null,
    Object? startsAt = freezed,
    Object? endsAt = freezed,
    Object? priority = null,
    Object? isActive = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_DiscountRuleModel(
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
      discountType: null == discountType
          ? _self.discountType
          : discountType // ignore: cast_nullable_to_non_nullable
              as DiscountType,
      appliesTo: null == appliesTo
          ? _self.appliesTo
          : appliesTo // ignore: cast_nullable_to_non_nullable
              as DiscountAppliesTo,
      productId: freezed == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int?,
      discountValue: null == discountValue
          ? _self.discountValue
          : discountValue // ignore: cast_nullable_to_non_nullable
              as double,
      minimumAmount: null == minimumAmount
          ? _self.minimumAmount
          : minimumAmount // ignore: cast_nullable_to_non_nullable
              as double,
      maximumDiscount: freezed == maximumDiscount
          ? _self.maximumDiscount
          : maximumDiscount // ignore: cast_nullable_to_non_nullable
              as double?,
      minimumQuantity: null == minimumQuantity
          ? _self.minimumQuantity
          : minimumQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      allowWithOtherDiscounts: null == allowWithOtherDiscounts
          ? _self.allowWithOtherDiscounts
          : allowWithOtherDiscounts // ignore: cast_nullable_to_non_nullable
              as bool,
      startsAt: freezed == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endsAt: freezed == endsAt
          ? _self.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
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
