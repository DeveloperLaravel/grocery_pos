// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_adjustment_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockAdjustmentItem {
  int get id;
  int get adjustmentId;
  int get productId;
  int? get productUnitId;
  String get unitName;
  double get enteredQuantity;
  double get conversionFactor;
  double get baseQuantity;
  double get unitCost;
  double get totalCost;
  String? get reason;
  String? get note;
  DateTime get createdAt;
  DateTime get updatedAt;

  /// Create a copy of StockAdjustmentItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockAdjustmentItemCopyWith<StockAdjustmentItem> get copyWith =>
      _$StockAdjustmentItemCopyWithImpl<StockAdjustmentItem>(
          this as StockAdjustmentItem, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockAdjustmentItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.adjustmentId, adjustmentId) ||
                other.adjustmentId == adjustmentId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.enteredQuantity, enteredQuantity) ||
                other.enteredQuantity == enteredQuantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.baseQuantity, baseQuantity) ||
                other.baseQuantity == baseQuantity) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      adjustmentId,
      productId,
      productUnitId,
      unitName,
      enteredQuantity,
      conversionFactor,
      baseQuantity,
      unitCost,
      totalCost,
      reason,
      note,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'StockAdjustmentItem(id: $id, adjustmentId: $adjustmentId, productId: $productId, productUnitId: $productUnitId, unitName: $unitName, enteredQuantity: $enteredQuantity, conversionFactor: $conversionFactor, baseQuantity: $baseQuantity, unitCost: $unitCost, totalCost: $totalCost, reason: $reason, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $StockAdjustmentItemCopyWith<$Res> {
  factory $StockAdjustmentItemCopyWith(
          StockAdjustmentItem value, $Res Function(StockAdjustmentItem) _then) =
      _$StockAdjustmentItemCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int adjustmentId,
      int productId,
      int? productUnitId,
      String unitName,
      double enteredQuantity,
      double conversionFactor,
      double baseQuantity,
      double unitCost,
      double totalCost,
      String? reason,
      String? note,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$StockAdjustmentItemCopyWithImpl<$Res>
    implements $StockAdjustmentItemCopyWith<$Res> {
  _$StockAdjustmentItemCopyWithImpl(this._self, this._then);

  final StockAdjustmentItem _self;
  final $Res Function(StockAdjustmentItem) _then;

  /// Create a copy of StockAdjustmentItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? adjustmentId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? unitName = null,
    Object? enteredQuantity = null,
    Object? conversionFactor = null,
    Object? baseQuantity = null,
    Object? unitCost = null,
    Object? totalCost = null,
    Object? reason = freezed,
    Object? note = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      adjustmentId: null == adjustmentId
          ? _self.adjustmentId
          : adjustmentId // ignore: cast_nullable_to_non_nullable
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
      enteredQuantity: null == enteredQuantity
          ? _self.enteredQuantity
          : enteredQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      baseQuantity: null == baseQuantity
          ? _self.baseQuantity
          : baseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      unitCost: null == unitCost
          ? _self.unitCost
          : unitCost // ignore: cast_nullable_to_non_nullable
              as double,
      totalCost: null == totalCost
          ? _self.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      reason: freezed == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [StockAdjustmentItem].
extension StockAdjustmentItemPatterns on StockAdjustmentItem {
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
    TResult Function(_StockAdjustmentItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentItem() when $default != null:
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
    TResult Function(_StockAdjustmentItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentItem():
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
    TResult? Function(_StockAdjustmentItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentItem() when $default != null:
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
            int adjustmentId,
            int productId,
            int? productUnitId,
            String unitName,
            double enteredQuantity,
            double conversionFactor,
            double baseQuantity,
            double unitCost,
            double totalCost,
            String? reason,
            String? note,
            DateTime createdAt,
            DateTime updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentItem() when $default != null:
        return $default(
            _that.id,
            _that.adjustmentId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.unitCost,
            _that.totalCost,
            _that.reason,
            _that.note,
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
            int adjustmentId,
            int productId,
            int? productUnitId,
            String unitName,
            double enteredQuantity,
            double conversionFactor,
            double baseQuantity,
            double unitCost,
            double totalCost,
            String? reason,
            String? note,
            DateTime createdAt,
            DateTime updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentItem():
        return $default(
            _that.id,
            _that.adjustmentId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.unitCost,
            _that.totalCost,
            _that.reason,
            _that.note,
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
            int adjustmentId,
            int productId,
            int? productUnitId,
            String unitName,
            double enteredQuantity,
            double conversionFactor,
            double baseQuantity,
            double unitCost,
            double totalCost,
            String? reason,
            String? note,
            DateTime createdAt,
            DateTime updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustmentItem() when $default != null:
        return $default(
            _that.id,
            _that.adjustmentId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.unitCost,
            _that.totalCost,
            _that.reason,
            _that.note,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StockAdjustmentItem implements StockAdjustmentItem {
  const _StockAdjustmentItem(
      {required this.id,
      required this.adjustmentId,
      required this.productId,
      this.productUnitId,
      required this.unitName,
      required this.enteredQuantity,
      required this.conversionFactor,
      required this.baseQuantity,
      required this.unitCost,
      required this.totalCost,
      this.reason,
      this.note,
      required this.createdAt,
      required this.updatedAt});

  @override
  final int id;
  @override
  final int adjustmentId;
  @override
  final int productId;
  @override
  final int? productUnitId;
  @override
  final String unitName;
  @override
  final double enteredQuantity;
  @override
  final double conversionFactor;
  @override
  final double baseQuantity;
  @override
  final double unitCost;
  @override
  final double totalCost;
  @override
  final String? reason;
  @override
  final String? note;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  /// Create a copy of StockAdjustmentItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockAdjustmentItemCopyWith<_StockAdjustmentItem> get copyWith =>
      __$StockAdjustmentItemCopyWithImpl<_StockAdjustmentItem>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockAdjustmentItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.adjustmentId, adjustmentId) ||
                other.adjustmentId == adjustmentId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.enteredQuantity, enteredQuantity) ||
                other.enteredQuantity == enteredQuantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.baseQuantity, baseQuantity) ||
                other.baseQuantity == baseQuantity) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      adjustmentId,
      productId,
      productUnitId,
      unitName,
      enteredQuantity,
      conversionFactor,
      baseQuantity,
      unitCost,
      totalCost,
      reason,
      note,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'StockAdjustmentItem(id: $id, adjustmentId: $adjustmentId, productId: $productId, productUnitId: $productUnitId, unitName: $unitName, enteredQuantity: $enteredQuantity, conversionFactor: $conversionFactor, baseQuantity: $baseQuantity, unitCost: $unitCost, totalCost: $totalCost, reason: $reason, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$StockAdjustmentItemCopyWith<$Res>
    implements $StockAdjustmentItemCopyWith<$Res> {
  factory _$StockAdjustmentItemCopyWith(_StockAdjustmentItem value,
          $Res Function(_StockAdjustmentItem) _then) =
      __$StockAdjustmentItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int adjustmentId,
      int productId,
      int? productUnitId,
      String unitName,
      double enteredQuantity,
      double conversionFactor,
      double baseQuantity,
      double unitCost,
      double totalCost,
      String? reason,
      String? note,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$StockAdjustmentItemCopyWithImpl<$Res>
    implements _$StockAdjustmentItemCopyWith<$Res> {
  __$StockAdjustmentItemCopyWithImpl(this._self, this._then);

  final _StockAdjustmentItem _self;
  final $Res Function(_StockAdjustmentItem) _then;

  /// Create a copy of StockAdjustmentItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? adjustmentId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? unitName = null,
    Object? enteredQuantity = null,
    Object? conversionFactor = null,
    Object? baseQuantity = null,
    Object? unitCost = null,
    Object? totalCost = null,
    Object? reason = freezed,
    Object? note = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_StockAdjustmentItem(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      adjustmentId: null == adjustmentId
          ? _self.adjustmentId
          : adjustmentId // ignore: cast_nullable_to_non_nullable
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
      enteredQuantity: null == enteredQuantity
          ? _self.enteredQuantity
          : enteredQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      baseQuantity: null == baseQuantity
          ? _self.baseQuantity
          : baseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      unitCost: null == unitCost
          ? _self.unitCost
          : unitCost // ignore: cast_nullable_to_non_nullable
              as double,
      totalCost: null == totalCost
          ? _self.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      reason: freezed == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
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
