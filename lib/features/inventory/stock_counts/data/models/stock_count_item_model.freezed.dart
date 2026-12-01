// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_count_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockCountItemModel {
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

  /// Create a copy of StockCountItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockCountItemModelCopyWith<StockCountItemModel> get copyWith =>
      _$StockCountItemModelCopyWithImpl<StockCountItemModel>(
          this as StockCountItemModel, _$identity);

  /// Serializes this StockCountItemModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockCountItemModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'StockCountItemModel(id: $id, countId: $countId, productId: $productId, productUnitId: $productUnitId, unitName: $unitName, conversionFactor: $conversionFactor, systemQuantity: $systemQuantity, countedEnteredQuantity: $countedEnteredQuantity, countedQuantity: $countedQuantity, difference: $difference, unitCost: $unitCost, note: $note, countedAt: $countedAt, countedBy: $countedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $StockCountItemModelCopyWith<$Res> {
  factory $StockCountItemModelCopyWith(
          StockCountItemModel value, $Res Function(StockCountItemModel) _then) =
      _$StockCountItemModelCopyWithImpl;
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
class _$StockCountItemModelCopyWithImpl<$Res>
    implements $StockCountItemModelCopyWith<$Res> {
  _$StockCountItemModelCopyWithImpl(this._self, this._then);

  final StockCountItemModel _self;
  final $Res Function(StockCountItemModel) _then;

  /// Create a copy of StockCountItemModel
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

/// Adds pattern-matching-related methods to [StockCountItemModel].
extension StockCountItemModelPatterns on StockCountItemModel {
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
    TResult Function(_StockCountItemModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockCountItemModel() when $default != null:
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
    TResult Function(_StockCountItemModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountItemModel():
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
    TResult? Function(_StockCountItemModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountItemModel() when $default != null:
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
      case _StockCountItemModel() when $default != null:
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
      case _StockCountItemModel():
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
      case _StockCountItemModel() when $default != null:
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
@JsonSerializable()
class _StockCountItemModel implements StockCountItemModel {
  const _StockCountItemModel(
      {required this.id,
      required this.countId,
      required this.productId,
      this.productUnitId,
      required this.unitName,
      this.conversionFactor = 1.0,
      required this.systemQuantity,
      this.countedEnteredQuantity,
      this.countedQuantity,
      this.difference,
      this.unitCost = 0.0,
      this.note,
      this.countedAt,
      this.countedBy,
      required this.createdAt,
      required this.updatedAt});
  factory _StockCountItemModel.fromJson(Map<String, dynamic> json) =>
      _$StockCountItemModelFromJson(json);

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
  @JsonKey()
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
  @JsonKey()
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

  /// Create a copy of StockCountItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockCountItemModelCopyWith<_StockCountItemModel> get copyWith =>
      __$StockCountItemModelCopyWithImpl<_StockCountItemModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StockCountItemModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockCountItemModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'StockCountItemModel(id: $id, countId: $countId, productId: $productId, productUnitId: $productUnitId, unitName: $unitName, conversionFactor: $conversionFactor, systemQuantity: $systemQuantity, countedEnteredQuantity: $countedEnteredQuantity, countedQuantity: $countedQuantity, difference: $difference, unitCost: $unitCost, note: $note, countedAt: $countedAt, countedBy: $countedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$StockCountItemModelCopyWith<$Res>
    implements $StockCountItemModelCopyWith<$Res> {
  factory _$StockCountItemModelCopyWith(_StockCountItemModel value,
          $Res Function(_StockCountItemModel) _then) =
      __$StockCountItemModelCopyWithImpl;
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
class __$StockCountItemModelCopyWithImpl<$Res>
    implements _$StockCountItemModelCopyWith<$Res> {
  __$StockCountItemModelCopyWithImpl(this._self, this._then);

  final _StockCountItemModel _self;
  final $Res Function(_StockCountItemModel) _then;

  /// Create a copy of StockCountItemModel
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
    return _then(_StockCountItemModel(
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
