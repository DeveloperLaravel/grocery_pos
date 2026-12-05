// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sale_tax_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SaleTaxModel {
  int get id;
  int get saleId;
  int? get taxId;
  int? get productId;
  String get taxName;
  double get taxRate;
  String get taxType;
  double get taxableAmount;
  double get taxAmount;
  bool get isInclusive;
  DateTime get createdAt;

  /// Create a copy of SaleTaxModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SaleTaxModelCopyWith<SaleTaxModel> get copyWith =>
      _$SaleTaxModelCopyWithImpl<SaleTaxModel>(
          this as SaleTaxModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SaleTaxModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.taxId, taxId) || other.taxId == taxId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.taxName, taxName) || other.taxName == taxName) &&
            (identical(other.taxRate, taxRate) || other.taxRate == taxRate) &&
            (identical(other.taxType, taxType) || other.taxType == taxType) &&
            (identical(other.taxableAmount, taxableAmount) ||
                other.taxableAmount == taxableAmount) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.isInclusive, isInclusive) ||
                other.isInclusive == isInclusive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      saleId,
      taxId,
      productId,
      taxName,
      taxRate,
      taxType,
      taxableAmount,
      taxAmount,
      isInclusive,
      createdAt);

  @override
  String toString() {
    return 'SaleTaxModel(id: $id, saleId: $saleId, taxId: $taxId, productId: $productId, taxName: $taxName, taxRate: $taxRate, taxType: $taxType, taxableAmount: $taxableAmount, taxAmount: $taxAmount, isInclusive: $isInclusive, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $SaleTaxModelCopyWith<$Res> {
  factory $SaleTaxModelCopyWith(
          SaleTaxModel value, $Res Function(SaleTaxModel) _then) =
      _$SaleTaxModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int saleId,
      int? taxId,
      int? productId,
      String taxName,
      double taxRate,
      String taxType,
      double taxableAmount,
      double taxAmount,
      bool isInclusive,
      DateTime createdAt});
}

/// @nodoc
class _$SaleTaxModelCopyWithImpl<$Res> implements $SaleTaxModelCopyWith<$Res> {
  _$SaleTaxModelCopyWithImpl(this._self, this._then);

  final SaleTaxModel _self;
  final $Res Function(SaleTaxModel) _then;

  /// Create a copy of SaleTaxModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? saleId = null,
    Object? taxId = freezed,
    Object? productId = freezed,
    Object? taxName = null,
    Object? taxRate = null,
    Object? taxType = null,
    Object? taxableAmount = null,
    Object? taxAmount = null,
    Object? isInclusive = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      taxId: freezed == taxId
          ? _self.taxId
          : taxId // ignore: cast_nullable_to_non_nullable
              as int?,
      productId: freezed == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int?,
      taxName: null == taxName
          ? _self.taxName
          : taxName // ignore: cast_nullable_to_non_nullable
              as String,
      taxRate: null == taxRate
          ? _self.taxRate
          : taxRate // ignore: cast_nullable_to_non_nullable
              as double,
      taxType: null == taxType
          ? _self.taxType
          : taxType // ignore: cast_nullable_to_non_nullable
              as String,
      taxableAmount: null == taxableAmount
          ? _self.taxableAmount
          : taxableAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _self.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      isInclusive: null == isInclusive
          ? _self.isInclusive
          : isInclusive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [SaleTaxModel].
extension SaleTaxModelPatterns on SaleTaxModel {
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
    TResult Function(_SaleTaxModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SaleTaxModel() when $default != null:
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
    TResult Function(_SaleTaxModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SaleTaxModel():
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
    TResult? Function(_SaleTaxModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SaleTaxModel() when $default != null:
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
            int saleId,
            int? taxId,
            int? productId,
            String taxName,
            double taxRate,
            String taxType,
            double taxableAmount,
            double taxAmount,
            bool isInclusive,
            DateTime createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SaleTaxModel() when $default != null:
        return $default(
            _that.id,
            _that.saleId,
            _that.taxId,
            _that.productId,
            _that.taxName,
            _that.taxRate,
            _that.taxType,
            _that.taxableAmount,
            _that.taxAmount,
            _that.isInclusive,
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
            int saleId,
            int? taxId,
            int? productId,
            String taxName,
            double taxRate,
            String taxType,
            double taxableAmount,
            double taxAmount,
            bool isInclusive,
            DateTime createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SaleTaxModel():
        return $default(
            _that.id,
            _that.saleId,
            _that.taxId,
            _that.productId,
            _that.taxName,
            _that.taxRate,
            _that.taxType,
            _that.taxableAmount,
            _that.taxAmount,
            _that.isInclusive,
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
            int saleId,
            int? taxId,
            int? productId,
            String taxName,
            double taxRate,
            String taxType,
            double taxableAmount,
            double taxAmount,
            bool isInclusive,
            DateTime createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SaleTaxModel() when $default != null:
        return $default(
            _that.id,
            _that.saleId,
            _that.taxId,
            _that.productId,
            _that.taxName,
            _that.taxRate,
            _that.taxType,
            _that.taxableAmount,
            _that.taxAmount,
            _that.isInclusive,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SaleTaxModel extends SaleTaxModel {
  const _SaleTaxModel(
      {required this.id,
      required this.saleId,
      this.taxId,
      this.productId,
      required this.taxName,
      required this.taxRate,
      this.taxType = 'percentage',
      required this.taxableAmount,
      required this.taxAmount,
      this.isInclusive = false,
      required this.createdAt})
      : super._();

  @override
  final int id;
  @override
  final int saleId;
  @override
  final int? taxId;
  @override
  final int? productId;
  @override
  final String taxName;
  @override
  final double taxRate;
  @override
  @JsonKey()
  final String taxType;
  @override
  final double taxableAmount;
  @override
  final double taxAmount;
  @override
  @JsonKey()
  final bool isInclusive;
  @override
  final DateTime createdAt;

  /// Create a copy of SaleTaxModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SaleTaxModelCopyWith<_SaleTaxModel> get copyWith =>
      __$SaleTaxModelCopyWithImpl<_SaleTaxModel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SaleTaxModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.taxId, taxId) || other.taxId == taxId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.taxName, taxName) || other.taxName == taxName) &&
            (identical(other.taxRate, taxRate) || other.taxRate == taxRate) &&
            (identical(other.taxType, taxType) || other.taxType == taxType) &&
            (identical(other.taxableAmount, taxableAmount) ||
                other.taxableAmount == taxableAmount) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.isInclusive, isInclusive) ||
                other.isInclusive == isInclusive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      saleId,
      taxId,
      productId,
      taxName,
      taxRate,
      taxType,
      taxableAmount,
      taxAmount,
      isInclusive,
      createdAt);

  @override
  String toString() {
    return 'SaleTaxModel(id: $id, saleId: $saleId, taxId: $taxId, productId: $productId, taxName: $taxName, taxRate: $taxRate, taxType: $taxType, taxableAmount: $taxableAmount, taxAmount: $taxAmount, isInclusive: $isInclusive, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$SaleTaxModelCopyWith<$Res>
    implements $SaleTaxModelCopyWith<$Res> {
  factory _$SaleTaxModelCopyWith(
          _SaleTaxModel value, $Res Function(_SaleTaxModel) _then) =
      __$SaleTaxModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int saleId,
      int? taxId,
      int? productId,
      String taxName,
      double taxRate,
      String taxType,
      double taxableAmount,
      double taxAmount,
      bool isInclusive,
      DateTime createdAt});
}

/// @nodoc
class __$SaleTaxModelCopyWithImpl<$Res>
    implements _$SaleTaxModelCopyWith<$Res> {
  __$SaleTaxModelCopyWithImpl(this._self, this._then);

  final _SaleTaxModel _self;
  final $Res Function(_SaleTaxModel) _then;

  /// Create a copy of SaleTaxModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? saleId = null,
    Object? taxId = freezed,
    Object? productId = freezed,
    Object? taxName = null,
    Object? taxRate = null,
    Object? taxType = null,
    Object? taxableAmount = null,
    Object? taxAmount = null,
    Object? isInclusive = null,
    Object? createdAt = null,
  }) {
    return _then(_SaleTaxModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      taxId: freezed == taxId
          ? _self.taxId
          : taxId // ignore: cast_nullable_to_non_nullable
              as int?,
      productId: freezed == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int?,
      taxName: null == taxName
          ? _self.taxName
          : taxName // ignore: cast_nullable_to_non_nullable
              as String,
      taxRate: null == taxRate
          ? _self.taxRate
          : taxRate // ignore: cast_nullable_to_non_nullable
              as double,
      taxType: null == taxType
          ? _self.taxType
          : taxType // ignore: cast_nullable_to_non_nullable
              as String,
      taxableAmount: null == taxableAmount
          ? _self.taxableAmount
          : taxableAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _self.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      isInclusive: null == isInclusive
          ? _self.isInclusive
          : isInclusive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
