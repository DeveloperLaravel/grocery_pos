// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sales_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SalesReportEntity {
  int get salesCount;
  double get grossSales;
  double get discounts;
  double get salesTotal;
  double get returnsTotal;
  double get netSales;
  double get costOfGoodsSold;
  double get netProfit;
  double get averageSale;

  /// Create a copy of SalesReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SalesReportEntityCopyWith<SalesReportEntity> get copyWith =>
      _$SalesReportEntityCopyWithImpl<SalesReportEntity>(
          this as SalesReportEntity, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SalesReportEntity &&
            (identical(other.salesCount, salesCount) ||
                other.salesCount == salesCount) &&
            (identical(other.grossSales, grossSales) ||
                other.grossSales == grossSales) &&
            (identical(other.discounts, discounts) ||
                other.discounts == discounts) &&
            (identical(other.salesTotal, salesTotal) ||
                other.salesTotal == salesTotal) &&
            (identical(other.returnsTotal, returnsTotal) ||
                other.returnsTotal == returnsTotal) &&
            (identical(other.netSales, netSales) ||
                other.netSales == netSales) &&
            (identical(other.costOfGoodsSold, costOfGoodsSold) ||
                other.costOfGoodsSold == costOfGoodsSold) &&
            (identical(other.netProfit, netProfit) ||
                other.netProfit == netProfit) &&
            (identical(other.averageSale, averageSale) ||
                other.averageSale == averageSale));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      salesCount,
      grossSales,
      discounts,
      salesTotal,
      returnsTotal,
      netSales,
      costOfGoodsSold,
      netProfit,
      averageSale);

  @override
  String toString() {
    return 'SalesReportEntity(salesCount: $salesCount, grossSales: $grossSales, discounts: $discounts, salesTotal: $salesTotal, returnsTotal: $returnsTotal, netSales: $netSales, costOfGoodsSold: $costOfGoodsSold, netProfit: $netProfit, averageSale: $averageSale)';
  }
}

/// @nodoc
abstract mixin class $SalesReportEntityCopyWith<$Res> {
  factory $SalesReportEntityCopyWith(
          SalesReportEntity value, $Res Function(SalesReportEntity) _then) =
      _$SalesReportEntityCopyWithImpl;
  @useResult
  $Res call(
      {int salesCount,
      double grossSales,
      double discounts,
      double salesTotal,
      double returnsTotal,
      double netSales,
      double costOfGoodsSold,
      double netProfit,
      double averageSale});
}

/// @nodoc
class _$SalesReportEntityCopyWithImpl<$Res>
    implements $SalesReportEntityCopyWith<$Res> {
  _$SalesReportEntityCopyWithImpl(this._self, this._then);

  final SalesReportEntity _self;
  final $Res Function(SalesReportEntity) _then;

  /// Create a copy of SalesReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? salesCount = null,
    Object? grossSales = null,
    Object? discounts = null,
    Object? salesTotal = null,
    Object? returnsTotal = null,
    Object? netSales = null,
    Object? costOfGoodsSold = null,
    Object? netProfit = null,
    Object? averageSale = null,
  }) {
    return _then(_self.copyWith(
      salesCount: null == salesCount
          ? _self.salesCount
          : salesCount // ignore: cast_nullable_to_non_nullable
              as int,
      grossSales: null == grossSales
          ? _self.grossSales
          : grossSales // ignore: cast_nullable_to_non_nullable
              as double,
      discounts: null == discounts
          ? _self.discounts
          : discounts // ignore: cast_nullable_to_non_nullable
              as double,
      salesTotal: null == salesTotal
          ? _self.salesTotal
          : salesTotal // ignore: cast_nullable_to_non_nullable
              as double,
      returnsTotal: null == returnsTotal
          ? _self.returnsTotal
          : returnsTotal // ignore: cast_nullable_to_non_nullable
              as double,
      netSales: null == netSales
          ? _self.netSales
          : netSales // ignore: cast_nullable_to_non_nullable
              as double,
      costOfGoodsSold: null == costOfGoodsSold
          ? _self.costOfGoodsSold
          : costOfGoodsSold // ignore: cast_nullable_to_non_nullable
              as double,
      netProfit: null == netProfit
          ? _self.netProfit
          : netProfit // ignore: cast_nullable_to_non_nullable
              as double,
      averageSale: null == averageSale
          ? _self.averageSale
          : averageSale // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [SalesReportEntity].
extension SalesReportEntityPatterns on SalesReportEntity {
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
    TResult Function(_SalesReportEntity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SalesReportEntity() when $default != null:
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
    TResult Function(_SalesReportEntity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SalesReportEntity():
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
    TResult? Function(_SalesReportEntity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SalesReportEntity() when $default != null:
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
            int salesCount,
            double grossSales,
            double discounts,
            double salesTotal,
            double returnsTotal,
            double netSales,
            double costOfGoodsSold,
            double netProfit,
            double averageSale)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SalesReportEntity() when $default != null:
        return $default(
            _that.salesCount,
            _that.grossSales,
            _that.discounts,
            _that.salesTotal,
            _that.returnsTotal,
            _that.netSales,
            _that.costOfGoodsSold,
            _that.netProfit,
            _that.averageSale);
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
            int salesCount,
            double grossSales,
            double discounts,
            double salesTotal,
            double returnsTotal,
            double netSales,
            double costOfGoodsSold,
            double netProfit,
            double averageSale)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SalesReportEntity():
        return $default(
            _that.salesCount,
            _that.grossSales,
            _that.discounts,
            _that.salesTotal,
            _that.returnsTotal,
            _that.netSales,
            _that.costOfGoodsSold,
            _that.netProfit,
            _that.averageSale);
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
            int salesCount,
            double grossSales,
            double discounts,
            double salesTotal,
            double returnsTotal,
            double netSales,
            double costOfGoodsSold,
            double netProfit,
            double averageSale)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SalesReportEntity() when $default != null:
        return $default(
            _that.salesCount,
            _that.grossSales,
            _that.discounts,
            _that.salesTotal,
            _that.returnsTotal,
            _that.netSales,
            _that.costOfGoodsSold,
            _that.netProfit,
            _that.averageSale);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SalesReportEntity implements SalesReportEntity {
  const _SalesReportEntity(
      {this.salesCount = 0,
      this.grossSales = 0.0,
      this.discounts = 0.0,
      this.salesTotal = 0.0,
      this.returnsTotal = 0.0,
      this.netSales = 0.0,
      this.costOfGoodsSold = 0.0,
      this.netProfit = 0.0,
      this.averageSale = 0.0});

  @override
  @JsonKey()
  final int salesCount;
  @override
  @JsonKey()
  final double grossSales;
  @override
  @JsonKey()
  final double discounts;
  @override
  @JsonKey()
  final double salesTotal;
  @override
  @JsonKey()
  final double returnsTotal;
  @override
  @JsonKey()
  final double netSales;
  @override
  @JsonKey()
  final double costOfGoodsSold;
  @override
  @JsonKey()
  final double netProfit;
  @override
  @JsonKey()
  final double averageSale;

  /// Create a copy of SalesReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SalesReportEntityCopyWith<_SalesReportEntity> get copyWith =>
      __$SalesReportEntityCopyWithImpl<_SalesReportEntity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SalesReportEntity &&
            (identical(other.salesCount, salesCount) ||
                other.salesCount == salesCount) &&
            (identical(other.grossSales, grossSales) ||
                other.grossSales == grossSales) &&
            (identical(other.discounts, discounts) ||
                other.discounts == discounts) &&
            (identical(other.salesTotal, salesTotal) ||
                other.salesTotal == salesTotal) &&
            (identical(other.returnsTotal, returnsTotal) ||
                other.returnsTotal == returnsTotal) &&
            (identical(other.netSales, netSales) ||
                other.netSales == netSales) &&
            (identical(other.costOfGoodsSold, costOfGoodsSold) ||
                other.costOfGoodsSold == costOfGoodsSold) &&
            (identical(other.netProfit, netProfit) ||
                other.netProfit == netProfit) &&
            (identical(other.averageSale, averageSale) ||
                other.averageSale == averageSale));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      salesCount,
      grossSales,
      discounts,
      salesTotal,
      returnsTotal,
      netSales,
      costOfGoodsSold,
      netProfit,
      averageSale);

  @override
  String toString() {
    return 'SalesReportEntity(salesCount: $salesCount, grossSales: $grossSales, discounts: $discounts, salesTotal: $salesTotal, returnsTotal: $returnsTotal, netSales: $netSales, costOfGoodsSold: $costOfGoodsSold, netProfit: $netProfit, averageSale: $averageSale)';
  }
}

/// @nodoc
abstract mixin class _$SalesReportEntityCopyWith<$Res>
    implements $SalesReportEntityCopyWith<$Res> {
  factory _$SalesReportEntityCopyWith(
          _SalesReportEntity value, $Res Function(_SalesReportEntity) _then) =
      __$SalesReportEntityCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int salesCount,
      double grossSales,
      double discounts,
      double salesTotal,
      double returnsTotal,
      double netSales,
      double costOfGoodsSold,
      double netProfit,
      double averageSale});
}

/// @nodoc
class __$SalesReportEntityCopyWithImpl<$Res>
    implements _$SalesReportEntityCopyWith<$Res> {
  __$SalesReportEntityCopyWithImpl(this._self, this._then);

  final _SalesReportEntity _self;
  final $Res Function(_SalesReportEntity) _then;

  /// Create a copy of SalesReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? salesCount = null,
    Object? grossSales = null,
    Object? discounts = null,
    Object? salesTotal = null,
    Object? returnsTotal = null,
    Object? netSales = null,
    Object? costOfGoodsSold = null,
    Object? netProfit = null,
    Object? averageSale = null,
  }) {
    return _then(_SalesReportEntity(
      salesCount: null == salesCount
          ? _self.salesCount
          : salesCount // ignore: cast_nullable_to_non_nullable
              as int,
      grossSales: null == grossSales
          ? _self.grossSales
          : grossSales // ignore: cast_nullable_to_non_nullable
              as double,
      discounts: null == discounts
          ? _self.discounts
          : discounts // ignore: cast_nullable_to_non_nullable
              as double,
      salesTotal: null == salesTotal
          ? _self.salesTotal
          : salesTotal // ignore: cast_nullable_to_non_nullable
              as double,
      returnsTotal: null == returnsTotal
          ? _self.returnsTotal
          : returnsTotal // ignore: cast_nullable_to_non_nullable
              as double,
      netSales: null == netSales
          ? _self.netSales
          : netSales // ignore: cast_nullable_to_non_nullable
              as double,
      costOfGoodsSold: null == costOfGoodsSold
          ? _self.costOfGoodsSold
          : costOfGoodsSold // ignore: cast_nullable_to_non_nullable
              as double,
      netProfit: null == netProfit
          ? _self.netProfit
          : netProfit // ignore: cast_nullable_to_non_nullable
              as double,
      averageSale: null == averageSale
          ? _self.averageSale
          : averageSale // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

// dart format on
