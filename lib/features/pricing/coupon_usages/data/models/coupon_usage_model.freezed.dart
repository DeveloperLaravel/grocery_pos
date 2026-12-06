// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon_usage_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CouponUsageModel {
  int get id;
  int get couponId;
  int get saleId;
  int? get customerId;
  String get couponCode;
  double get discountAmount;
  DateTime get usedAt;
  String get status;

  /// Create a copy of CouponUsageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponUsageModelCopyWith<CouponUsageModel> get copyWith =>
      _$CouponUsageModelCopyWithImpl<CouponUsageModel>(
          this as CouponUsageModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponUsageModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.couponId, couponId) ||
                other.couponId == couponId) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.couponCode, couponCode) ||
                other.couponCode == couponCode) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.usedAt, usedAt) || other.usedAt == usedAt) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, couponId, saleId, customerId,
      couponCode, discountAmount, usedAt, status);

  @override
  String toString() {
    return 'CouponUsageModel(id: $id, couponId: $couponId, saleId: $saleId, customerId: $customerId, couponCode: $couponCode, discountAmount: $discountAmount, usedAt: $usedAt, status: $status)';
  }
}

/// @nodoc
abstract mixin class $CouponUsageModelCopyWith<$Res> {
  factory $CouponUsageModelCopyWith(
          CouponUsageModel value, $Res Function(CouponUsageModel) _then) =
      _$CouponUsageModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int couponId,
      int saleId,
      int? customerId,
      String couponCode,
      double discountAmount,
      DateTime usedAt,
      String status});
}

/// @nodoc
class _$CouponUsageModelCopyWithImpl<$Res>
    implements $CouponUsageModelCopyWith<$Res> {
  _$CouponUsageModelCopyWithImpl(this._self, this._then);

  final CouponUsageModel _self;
  final $Res Function(CouponUsageModel) _then;

  /// Create a copy of CouponUsageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? couponId = null,
    Object? saleId = null,
    Object? customerId = freezed,
    Object? couponCode = null,
    Object? discountAmount = null,
    Object? usedAt = null,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      couponId: null == couponId
          ? _self.couponId
          : couponId // ignore: cast_nullable_to_non_nullable
              as int,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: freezed == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      couponCode: null == couponCode
          ? _self.couponCode
          : couponCode // ignore: cast_nullable_to_non_nullable
              as String,
      discountAmount: null == discountAmount
          ? _self.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      usedAt: null == usedAt
          ? _self.usedAt
          : usedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [CouponUsageModel].
extension CouponUsageModelPatterns on CouponUsageModel {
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
    TResult Function(_CouponUsageModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CouponUsageModel() when $default != null:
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
    TResult Function(_CouponUsageModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponUsageModel():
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
    TResult? Function(_CouponUsageModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponUsageModel() when $default != null:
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
            int couponId,
            int saleId,
            int? customerId,
            String couponCode,
            double discountAmount,
            DateTime usedAt,
            String status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CouponUsageModel() when $default != null:
        return $default(
            _that.id,
            _that.couponId,
            _that.saleId,
            _that.customerId,
            _that.couponCode,
            _that.discountAmount,
            _that.usedAt,
            _that.status);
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
            int couponId,
            int saleId,
            int? customerId,
            String couponCode,
            double discountAmount,
            DateTime usedAt,
            String status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponUsageModel():
        return $default(
            _that.id,
            _that.couponId,
            _that.saleId,
            _that.customerId,
            _that.couponCode,
            _that.discountAmount,
            _that.usedAt,
            _that.status);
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
            int couponId,
            int saleId,
            int? customerId,
            String couponCode,
            double discountAmount,
            DateTime usedAt,
            String status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CouponUsageModel() when $default != null:
        return $default(
            _that.id,
            _that.couponId,
            _that.saleId,
            _that.customerId,
            _that.couponCode,
            _that.discountAmount,
            _that.usedAt,
            _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CouponUsageModel implements CouponUsageModel {
  const _CouponUsageModel(
      {required this.id,
      required this.couponId,
      required this.saleId,
      this.customerId,
      required this.couponCode,
      required this.discountAmount,
      required this.usedAt,
      required this.status});

  @override
  final int id;
  @override
  final int couponId;
  @override
  final int saleId;
  @override
  final int? customerId;
  @override
  final String couponCode;
  @override
  final double discountAmount;
  @override
  final DateTime usedAt;
  @override
  final String status;

  /// Create a copy of CouponUsageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CouponUsageModelCopyWith<_CouponUsageModel> get copyWith =>
      __$CouponUsageModelCopyWithImpl<_CouponUsageModel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CouponUsageModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.couponId, couponId) ||
                other.couponId == couponId) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.couponCode, couponCode) ||
                other.couponCode == couponCode) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.usedAt, usedAt) || other.usedAt == usedAt) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, couponId, saleId, customerId,
      couponCode, discountAmount, usedAt, status);

  @override
  String toString() {
    return 'CouponUsageModel(id: $id, couponId: $couponId, saleId: $saleId, customerId: $customerId, couponCode: $couponCode, discountAmount: $discountAmount, usedAt: $usedAt, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$CouponUsageModelCopyWith<$Res>
    implements $CouponUsageModelCopyWith<$Res> {
  factory _$CouponUsageModelCopyWith(
          _CouponUsageModel value, $Res Function(_CouponUsageModel) _then) =
      __$CouponUsageModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int couponId,
      int saleId,
      int? customerId,
      String couponCode,
      double discountAmount,
      DateTime usedAt,
      String status});
}

/// @nodoc
class __$CouponUsageModelCopyWithImpl<$Res>
    implements _$CouponUsageModelCopyWith<$Res> {
  __$CouponUsageModelCopyWithImpl(this._self, this._then);

  final _CouponUsageModel _self;
  final $Res Function(_CouponUsageModel) _then;

  /// Create a copy of CouponUsageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? couponId = null,
    Object? saleId = null,
    Object? customerId = freezed,
    Object? couponCode = null,
    Object? discountAmount = null,
    Object? usedAt = null,
    Object? status = null,
  }) {
    return _then(_CouponUsageModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      couponId: null == couponId
          ? _self.couponId
          : couponId // ignore: cast_nullable_to_non_nullable
              as int,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: freezed == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      couponCode: null == couponCode
          ? _self.couponCode
          : couponCode // ignore: cast_nullable_to_non_nullable
              as String,
      discountAmount: null == discountAmount
          ? _self.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      usedAt: null == usedAt
          ? _self.usedAt
          : usedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
