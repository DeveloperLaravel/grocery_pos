// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_sales_report_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailySalesReportEntity {
  DateTime get saleDate;
  int get salesCount;
  double get totalSales;

  /// Create a copy of DailySalesReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DailySalesReportEntityCopyWith<DailySalesReportEntity> get copyWith =>
      _$DailySalesReportEntityCopyWithImpl<DailySalesReportEntity>(
          this as DailySalesReportEntity, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DailySalesReportEntity &&
            (identical(other.saleDate, saleDate) ||
                other.saleDate == saleDate) &&
            (identical(other.salesCount, salesCount) ||
                other.salesCount == salesCount) &&
            (identical(other.totalSales, totalSales) ||
                other.totalSales == totalSales));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, saleDate, salesCount, totalSales);

  @override
  String toString() {
    return 'DailySalesReportEntity(saleDate: $saleDate, salesCount: $salesCount, totalSales: $totalSales)';
  }
}

/// @nodoc
abstract mixin class $DailySalesReportEntityCopyWith<$Res> {
  factory $DailySalesReportEntityCopyWith(DailySalesReportEntity value,
          $Res Function(DailySalesReportEntity) _then) =
      _$DailySalesReportEntityCopyWithImpl;
  @useResult
  $Res call({DateTime saleDate, int salesCount, double totalSales});
}

/// @nodoc
class _$DailySalesReportEntityCopyWithImpl<$Res>
    implements $DailySalesReportEntityCopyWith<$Res> {
  _$DailySalesReportEntityCopyWithImpl(this._self, this._then);

  final DailySalesReportEntity _self;
  final $Res Function(DailySalesReportEntity) _then;

  /// Create a copy of DailySalesReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? saleDate = null,
    Object? salesCount = null,
    Object? totalSales = null,
  }) {
    return _then(_self.copyWith(
      saleDate: null == saleDate
          ? _self.saleDate
          : saleDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      salesCount: null == salesCount
          ? _self.salesCount
          : salesCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalSales: null == totalSales
          ? _self.totalSales
          : totalSales // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [DailySalesReportEntity].
extension DailySalesReportEntityPatterns on DailySalesReportEntity {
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
    TResult Function(_DailySalesReportEntity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DailySalesReportEntity() when $default != null:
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
    TResult Function(_DailySalesReportEntity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailySalesReportEntity():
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
    TResult? Function(_DailySalesReportEntity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailySalesReportEntity() when $default != null:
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
    TResult Function(DateTime saleDate, int salesCount, double totalSales)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DailySalesReportEntity() when $default != null:
        return $default(_that.saleDate, _that.salesCount, _that.totalSales);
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
    TResult Function(DateTime saleDate, int salesCount, double totalSales)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailySalesReportEntity():
        return $default(_that.saleDate, _that.salesCount, _that.totalSales);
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
    TResult? Function(DateTime saleDate, int salesCount, double totalSales)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailySalesReportEntity() when $default != null:
        return $default(_that.saleDate, _that.salesCount, _that.totalSales);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DailySalesReportEntity implements DailySalesReportEntity {
  const _DailySalesReportEntity(
      {required this.saleDate, this.salesCount = 0, this.totalSales = 0.0});

  @override
  final DateTime saleDate;
  @override
  @JsonKey()
  final int salesCount;
  @override
  @JsonKey()
  final double totalSales;

  /// Create a copy of DailySalesReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DailySalesReportEntityCopyWith<_DailySalesReportEntity> get copyWith =>
      __$DailySalesReportEntityCopyWithImpl<_DailySalesReportEntity>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DailySalesReportEntity &&
            (identical(other.saleDate, saleDate) ||
                other.saleDate == saleDate) &&
            (identical(other.salesCount, salesCount) ||
                other.salesCount == salesCount) &&
            (identical(other.totalSales, totalSales) ||
                other.totalSales == totalSales));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, saleDate, salesCount, totalSales);

  @override
  String toString() {
    return 'DailySalesReportEntity(saleDate: $saleDate, salesCount: $salesCount, totalSales: $totalSales)';
  }
}

/// @nodoc
abstract mixin class _$DailySalesReportEntityCopyWith<$Res>
    implements $DailySalesReportEntityCopyWith<$Res> {
  factory _$DailySalesReportEntityCopyWith(_DailySalesReportEntity value,
          $Res Function(_DailySalesReportEntity) _then) =
      __$DailySalesReportEntityCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime saleDate, int salesCount, double totalSales});
}

/// @nodoc
class __$DailySalesReportEntityCopyWithImpl<$Res>
    implements _$DailySalesReportEntityCopyWith<$Res> {
  __$DailySalesReportEntityCopyWithImpl(this._self, this._then);

  final _DailySalesReportEntity _self;
  final $Res Function(_DailySalesReportEntity) _then;

  /// Create a copy of DailySalesReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleDate = null,
    Object? salesCount = null,
    Object? totalSales = null,
  }) {
    return _then(_DailySalesReportEntity(
      saleDate: null == saleDate
          ? _self.saleDate
          : saleDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      salesCount: null == salesCount
          ? _self.salesCount
          : salesCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalSales: null == totalSales
          ? _self.totalSales
          : totalSales // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

// dart format on
