// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'top_product_report_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TopProductReportEntity {
  int get productId;
  String get productName;
  double get quantitySold;
  double get salesTotal;
  double get costTotal;
  double get grossProfit;

  /// Create a copy of TopProductReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TopProductReportEntityCopyWith<TopProductReportEntity> get copyWith =>
      _$TopProductReportEntityCopyWithImpl<TopProductReportEntity>(
          this as TopProductReportEntity, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TopProductReportEntity &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.quantitySold, quantitySold) ||
                other.quantitySold == quantitySold) &&
            (identical(other.salesTotal, salesTotal) ||
                other.salesTotal == salesTotal) &&
            (identical(other.costTotal, costTotal) ||
                other.costTotal == costTotal) &&
            (identical(other.grossProfit, grossProfit) ||
                other.grossProfit == grossProfit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId, productName,
      quantitySold, salesTotal, costTotal, grossProfit);

  @override
  String toString() {
    return 'TopProductReportEntity(productId: $productId, productName: $productName, quantitySold: $quantitySold, salesTotal: $salesTotal, costTotal: $costTotal, grossProfit: $grossProfit)';
  }
}

/// @nodoc
abstract mixin class $TopProductReportEntityCopyWith<$Res> {
  factory $TopProductReportEntityCopyWith(TopProductReportEntity value,
          $Res Function(TopProductReportEntity) _then) =
      _$TopProductReportEntityCopyWithImpl;
  @useResult
  $Res call(
      {int productId,
      String productName,
      double quantitySold,
      double salesTotal,
      double costTotal,
      double grossProfit});
}

/// @nodoc
class _$TopProductReportEntityCopyWithImpl<$Res>
    implements $TopProductReportEntityCopyWith<$Res> {
  _$TopProductReportEntityCopyWithImpl(this._self, this._then);

  final TopProductReportEntity _self;
  final $Res Function(TopProductReportEntity) _then;

  /// Create a copy of TopProductReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? quantitySold = null,
    Object? salesTotal = null,
    Object? costTotal = null,
    Object? grossProfit = null,
  }) {
    return _then(_self.copyWith(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productName: null == productName
          ? _self.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      quantitySold: null == quantitySold
          ? _self.quantitySold
          : quantitySold // ignore: cast_nullable_to_non_nullable
              as double,
      salesTotal: null == salesTotal
          ? _self.salesTotal
          : salesTotal // ignore: cast_nullable_to_non_nullable
              as double,
      costTotal: null == costTotal
          ? _self.costTotal
          : costTotal // ignore: cast_nullable_to_non_nullable
              as double,
      grossProfit: null == grossProfit
          ? _self.grossProfit
          : grossProfit // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [TopProductReportEntity].
extension TopProductReportEntityPatterns on TopProductReportEntity {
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
    TResult Function(_TopProductReportEntity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TopProductReportEntity() when $default != null:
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
    TResult Function(_TopProductReportEntity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TopProductReportEntity():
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
    TResult? Function(_TopProductReportEntity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TopProductReportEntity() when $default != null:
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
    TResult Function(int productId, String productName, double quantitySold,
            double salesTotal, double costTotal, double grossProfit)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TopProductReportEntity() when $default != null:
        return $default(_that.productId, _that.productName, _that.quantitySold,
            _that.salesTotal, _that.costTotal, _that.grossProfit);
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
    TResult Function(int productId, String productName, double quantitySold,
            double salesTotal, double costTotal, double grossProfit)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TopProductReportEntity():
        return $default(_that.productId, _that.productName, _that.quantitySold,
            _that.salesTotal, _that.costTotal, _that.grossProfit);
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
    TResult? Function(int productId, String productName, double quantitySold,
            double salesTotal, double costTotal, double grossProfit)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TopProductReportEntity() when $default != null:
        return $default(_that.productId, _that.productName, _that.quantitySold,
            _that.salesTotal, _that.costTotal, _that.grossProfit);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TopProductReportEntity implements TopProductReportEntity {
  const _TopProductReportEntity(
      {required this.productId,
      required this.productName,
      this.quantitySold = 0.0,
      this.salesTotal = 0.0,
      this.costTotal = 0.0,
      this.grossProfit = 0.0});

  @override
  final int productId;
  @override
  final String productName;
  @override
  @JsonKey()
  final double quantitySold;
  @override
  @JsonKey()
  final double salesTotal;
  @override
  @JsonKey()
  final double costTotal;
  @override
  @JsonKey()
  final double grossProfit;

  /// Create a copy of TopProductReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TopProductReportEntityCopyWith<_TopProductReportEntity> get copyWith =>
      __$TopProductReportEntityCopyWithImpl<_TopProductReportEntity>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TopProductReportEntity &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.quantitySold, quantitySold) ||
                other.quantitySold == quantitySold) &&
            (identical(other.salesTotal, salesTotal) ||
                other.salesTotal == salesTotal) &&
            (identical(other.costTotal, costTotal) ||
                other.costTotal == costTotal) &&
            (identical(other.grossProfit, grossProfit) ||
                other.grossProfit == grossProfit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId, productName,
      quantitySold, salesTotal, costTotal, grossProfit);

  @override
  String toString() {
    return 'TopProductReportEntity(productId: $productId, productName: $productName, quantitySold: $quantitySold, salesTotal: $salesTotal, costTotal: $costTotal, grossProfit: $grossProfit)';
  }
}

/// @nodoc
abstract mixin class _$TopProductReportEntityCopyWith<$Res>
    implements $TopProductReportEntityCopyWith<$Res> {
  factory _$TopProductReportEntityCopyWith(_TopProductReportEntity value,
          $Res Function(_TopProductReportEntity) _then) =
      __$TopProductReportEntityCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int productId,
      String productName,
      double quantitySold,
      double salesTotal,
      double costTotal,
      double grossProfit});
}

/// @nodoc
class __$TopProductReportEntityCopyWithImpl<$Res>
    implements _$TopProductReportEntityCopyWith<$Res> {
  __$TopProductReportEntityCopyWithImpl(this._self, this._then);

  final _TopProductReportEntity _self;
  final $Res Function(_TopProductReportEntity) _then;

  /// Create a copy of TopProductReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? quantitySold = null,
    Object? salesTotal = null,
    Object? costTotal = null,
    Object? grossProfit = null,
  }) {
    return _then(_TopProductReportEntity(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productName: null == productName
          ? _self.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      quantitySold: null == quantitySold
          ? _self.quantitySold
          : quantitySold // ignore: cast_nullable_to_non_nullable
              as double,
      salesTotal: null == salesTotal
          ? _self.salesTotal
          : salesTotal // ignore: cast_nullable_to_non_nullable
              as double,
      costTotal: null == costTotal
          ? _self.costTotal
          : costTotal // ignore: cast_nullable_to_non_nullable
              as double,
      grossProfit: null == grossProfit
          ? _self.grossProfit
          : grossProfit // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

// dart format on
