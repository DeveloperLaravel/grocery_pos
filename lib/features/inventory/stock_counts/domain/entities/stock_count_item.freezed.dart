// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_count_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockCountItem {
  int get id;
  int get countId;
  int get productId;
  int? get productUnitId;
  String get unitName;
  double get conversionFactor;
  double get systemQuantity;
  double? get countedEnteredQuantity;
  double? get countedQuantity;
  double? get difference;
  double get unitCost;
  String? get note;
  DateTime? get countedAt;
  String? get countedBy;
  DateTime get createdAt;
  DateTime get updatedAt;

  /// Create a copy of StockCountItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockCountItemCopyWith<StockCountItem> get copyWith =>
      _$StockCountItemCopyWithImpl<StockCountItem>(
          this as StockCountItem, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockCountItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.countId, countId) || other.countId == countId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.systemQuantity, systemQuantity) ||
                other.systemQuantity == systemQuantity) &&
            (identical(other.countedEnteredQuantity, countedEnteredQuantity) ||
                other.countedEnteredQuantity == countedEnteredQuantity) &&
            (identical(other.countedQuantity, countedQuantity) ||
                other.countedQuantity == countedQuantity) &&
            (identical(other.difference, difference) ||
                other.difference == difference) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.countedAt, countedAt) ||
                other.countedAt == countedAt) &&
            (identical(other.countedBy, countedBy) ||
                other.countedBy == countedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      countId,
      productId,
      productUnitId,
      unitName,
      conversionFactor,
      systemQuantity,
      countedEnteredQuantity,
      countedQuantity,
      difference,
      unitCost,
      note,
      countedAt,
      countedBy,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'StockCountItem(id: $id, countId: $countId, productId: $productId, productUnitId: $productUnitId, unitName: $unitName, conversionFactor: $conversionFactor, systemQuantity: $systemQuantity, countedEnteredQuantity: $countedEnteredQuantity, countedQuantity: $countedQuantity, difference: $difference, unitCost: $unitCost, note: $note, countedAt: $countedAt, countedBy: $countedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $StockCountItemCopyWith<$Res> {
  factory $StockCountItemCopyWith(
          StockCountItem value, $Res Function(StockCountItem) _then) =
      _$StockCountItemCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int countId,
      int productId,
      int? productUnitId,
      String unitName,
      double conversionFactor,
      double systemQuantity,
      double? countedEnteredQuantity,
      double? countedQuantity,
      double? difference,
      double unitCost,
      String? note,
      DateTime? countedAt,
      String? countedBy,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$StockCountItemCopyWithImpl<$Res>
    implements $StockCountItemCopyWith<$Res> {
  _$StockCountItemCopyWithImpl(this._self, this._then);

  final StockCountItem _self;
  final $Res Function(StockCountItem) _then;

  /// Create a copy of StockCountItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? countId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? unitName = null,
    Object? conversionFactor = null,
    Object? systemQuantity = null,
    Object? countedEnteredQuantity = freezed,
    Object? countedQuantity = freezed,
    Object? difference = freezed,
    Object? unitCost = null,
    Object? note = freezed,
    Object? countedAt = freezed,
    Object? countedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      countId: null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      unitName: null == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      systemQuantity: null == systemQuantity
          ? _self.systemQuantity
          : systemQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      countedEnteredQuantity: freezed == countedEnteredQuantity
          ? _self.countedEnteredQuantity
          : countedEnteredQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      countedQuantity: freezed == countedQuantity
          ? _self.countedQuantity
          : countedQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      difference: freezed == difference
          ? _self.difference
          : difference // ignore: cast_nullable_to_non_nullable
              as double?,
      unitCost: null == unitCost
          ? _self.unitCost
          : unitCost // ignore: cast_nullable_to_non_nullable
              as double,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      countedAt: freezed == countedAt
          ? _self.countedAt
          : countedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      countedBy: freezed == countedBy
          ? _self.countedBy
          : countedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [StockCountItem].
extension StockCountItemPatterns on StockCountItem {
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
    TResult Function(_StockCountItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockCountItem() when $default != null:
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
    TResult Function(_StockCountItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountItem():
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
    TResult? Function(_StockCountItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountItem() when $default != null:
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
            int countId,
            int productId,
            int? productUnitId,
            String unitName,
            double conversionFactor,
            double systemQuantity,
            double? countedEnteredQuantity,
            double? countedQuantity,
            double? difference,
            double unitCost,
            String? note,
            DateTime? countedAt,
            String? countedBy,
            DateTime createdAt,
            DateTime updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockCountItem() when $default != null:
        return $default(
            _that.id,
            _that.countId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.conversionFactor,
            _that.systemQuantity,
            _that.countedEnteredQuantity,
            _that.countedQuantity,
            _that.difference,
            _that.unitCost,
            _that.note,
            _that.countedAt,
            _that.countedBy,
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
            int countId,
            int productId,
            int? productUnitId,
            String unitName,
            double conversionFactor,
            double systemQuantity,
            double? countedEnteredQuantity,
            double? countedQuantity,
            double? difference,
            double unitCost,
            String? note,
            DateTime? countedAt,
            String? countedBy,
            DateTime createdAt,
            DateTime updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountItem():
        return $default(
            _that.id,
            _that.countId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.conversionFactor,
            _that.systemQuantity,
            _that.countedEnteredQuantity,
            _that.countedQuantity,
            _that.difference,
            _that.unitCost,
            _that.note,
            _that.countedAt,
            _that.countedBy,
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
            int countId,
            int productId,
            int? productUnitId,
            String unitName,
            double conversionFactor,
            double systemQuantity,
            double? countedEnteredQuantity,
            double? countedQuantity,
            double? difference,
            double unitCost,
            String? note,
            DateTime? countedAt,
            String? countedBy,
            DateTime createdAt,
            DateTime updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountItem() when $default != null:
        return $default(
            _that.id,
            _that.countId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.conversionFactor,
            _that.systemQuantity,
            _that.countedEnteredQuantity,
            _that.countedQuantity,
            _that.difference,
            _that.unitCost,
            _that.note,
            _that.countedAt,
            _that.countedBy,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StockCountItem extends StockCountItem {
  const _StockCountItem(
      {required this.id,
      required this.countId,
      required this.productId,
      this.productUnitId,
      required this.unitName,
      required this.conversionFactor,
      required this.systemQuantity,
      this.countedEnteredQuantity,
      this.countedQuantity,
      this.difference,
      required this.unitCost,
      this.note,
      this.countedAt,
      this.countedBy,
      required this.createdAt,
      required this.updatedAt})
      : super._();

  @override
  final int id;
  @override
  final int countId;
  @override
  final int productId;
  @override
  final int? productUnitId;
  @override
  final String unitName;
  @override
  final double conversionFactor;
  @override
  final double systemQuantity;
  @override
  final double? countedEnteredQuantity;
  @override
  final double? countedQuantity;
  @override
  final double? difference;
  @override
  final double unitCost;
  @override
  final String? note;
  @override
  final DateTime? countedAt;
  @override
  final String? countedBy;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  /// Create a copy of StockCountItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockCountItemCopyWith<_StockCountItem> get copyWith =>
      __$StockCountItemCopyWithImpl<_StockCountItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockCountItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.countId, countId) || other.countId == countId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.systemQuantity, systemQuantity) ||
                other.systemQuantity == systemQuantity) &&
            (identical(other.countedEnteredQuantity, countedEnteredQuantity) ||
                other.countedEnteredQuantity == countedEnteredQuantity) &&
            (identical(other.countedQuantity, countedQuantity) ||
                other.countedQuantity == countedQuantity) &&
            (identical(other.difference, difference) ||
                other.difference == difference) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.countedAt, countedAt) ||
                other.countedAt == countedAt) &&
            (identical(other.countedBy, countedBy) ||
                other.countedBy == countedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      countId,
      productId,
      productUnitId,
      unitName,
      conversionFactor,
      systemQuantity,
      countedEnteredQuantity,
      countedQuantity,
      difference,
      unitCost,
      note,
      countedAt,
      countedBy,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'StockCountItem(id: $id, countId: $countId, productId: $productId, productUnitId: $productUnitId, unitName: $unitName, conversionFactor: $conversionFactor, systemQuantity: $systemQuantity, countedEnteredQuantity: $countedEnteredQuantity, countedQuantity: $countedQuantity, difference: $difference, unitCost: $unitCost, note: $note, countedAt: $countedAt, countedBy: $countedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$StockCountItemCopyWith<$Res>
    implements $StockCountItemCopyWith<$Res> {
  factory _$StockCountItemCopyWith(
          _StockCountItem value, $Res Function(_StockCountItem) _then) =
      __$StockCountItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int countId,
      int productId,
      int? productUnitId,
      String unitName,
      double conversionFactor,
      double systemQuantity,
      double? countedEnteredQuantity,
      double? countedQuantity,
      double? difference,
      double unitCost,
      String? note,
      DateTime? countedAt,
      String? countedBy,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$StockCountItemCopyWithImpl<$Res>
    implements _$StockCountItemCopyWith<$Res> {
  __$StockCountItemCopyWithImpl(this._self, this._then);

  final _StockCountItem _self;
  final $Res Function(_StockCountItem) _then;

  /// Create a copy of StockCountItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? countId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? unitName = null,
    Object? conversionFactor = null,
    Object? systemQuantity = null,
    Object? countedEnteredQuantity = freezed,
    Object? countedQuantity = freezed,
    Object? difference = freezed,
    Object? unitCost = null,
    Object? note = freezed,
    Object? countedAt = freezed,
    Object? countedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_StockCountItem(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      countId: null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      unitName: null == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      systemQuantity: null == systemQuantity
          ? _self.systemQuantity
          : systemQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      countedEnteredQuantity: freezed == countedEnteredQuantity
          ? _self.countedEnteredQuantity
          : countedEnteredQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      countedQuantity: freezed == countedQuantity
          ? _self.countedQuantity
          : countedQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      difference: freezed == difference
          ? _self.difference
          : difference // ignore: cast_nullable_to_non_nullable
              as double?,
      unitCost: null == unitCost
          ? _self.unitCost
          : unitCost // ignore: cast_nullable_to_non_nullable
              as double,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      countedAt: freezed == countedAt
          ? _self.countedAt
          : countedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      countedBy: freezed == countedBy
          ? _self.countedBy
          : countedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
