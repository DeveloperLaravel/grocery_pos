// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_stock_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductStockModel {
  int get id;
  int get storeId;
  int get productId;
  double get quantity;
  double get reservedQuantity;
  double get availableQuantity;
  double get minStock;
  double? get maxStock;
  double get averageCost;
  double get totalCost;
  bool get isActive;
  DateTime? get lastMovementAt;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of ProductStockModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductStockModelCopyWith<ProductStockModel> get copyWith =>
      _$ProductStockModelCopyWithImpl<ProductStockModel>(
          this as ProductStockModel, _$identity);

  /// Serializes this ProductStockModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductStockModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.reservedQuantity, reservedQuantity) ||
                other.reservedQuantity == reservedQuantity) &&
            (identical(other.availableQuantity, availableQuantity) ||
                other.availableQuantity == availableQuantity) &&
            (identical(other.minStock, minStock) ||
                other.minStock == minStock) &&
            (identical(other.maxStock, maxStock) ||
                other.maxStock == maxStock) &&
            (identical(other.averageCost, averageCost) ||
                other.averageCost == averageCost) &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.lastMovementAt, lastMovementAt) ||
                other.lastMovementAt == lastMovementAt) &&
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
      storeId,
      productId,
      quantity,
      reservedQuantity,
      availableQuantity,
      minStock,
      maxStock,
      averageCost,
      totalCost,
      isActive,
      lastMovementAt,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'ProductStockModel(id: $id, storeId: $storeId, productId: $productId, quantity: $quantity, reservedQuantity: $reservedQuantity, availableQuantity: $availableQuantity, minStock: $minStock, maxStock: $maxStock, averageCost: $averageCost, totalCost: $totalCost, isActive: $isActive, lastMovementAt: $lastMovementAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $ProductStockModelCopyWith<$Res> {
  factory $ProductStockModelCopyWith(
          ProductStockModel value, $Res Function(ProductStockModel) _then) =
      _$ProductStockModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int storeId,
      int productId,
      double quantity,
      double reservedQuantity,
      double availableQuantity,
      double minStock,
      double? maxStock,
      double averageCost,
      double totalCost,
      bool isActive,
      DateTime? lastMovementAt,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$ProductStockModelCopyWithImpl<$Res>
    implements $ProductStockModelCopyWith<$Res> {
  _$ProductStockModelCopyWithImpl(this._self, this._then);

  final ProductStockModel _self;
  final $Res Function(ProductStockModel) _then;

  /// Create a copy of ProductStockModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storeId = null,
    Object? productId = null,
    Object? quantity = null,
    Object? reservedQuantity = null,
    Object? availableQuantity = null,
    Object? minStock = null,
    Object? maxStock = freezed,
    Object? averageCost = null,
    Object? totalCost = null,
    Object? isActive = null,
    Object? lastMovementAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      reservedQuantity: null == reservedQuantity
          ? _self.reservedQuantity
          : reservedQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      availableQuantity: null == availableQuantity
          ? _self.availableQuantity
          : availableQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      minStock: null == minStock
          ? _self.minStock
          : minStock // ignore: cast_nullable_to_non_nullable
              as double,
      maxStock: freezed == maxStock
          ? _self.maxStock
          : maxStock // ignore: cast_nullable_to_non_nullable
              as double?,
      averageCost: null == averageCost
          ? _self.averageCost
          : averageCost // ignore: cast_nullable_to_non_nullable
              as double,
      totalCost: null == totalCost
          ? _self.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      lastMovementAt: freezed == lastMovementAt
          ? _self.lastMovementAt
          : lastMovementAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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

/// Adds pattern-matching-related methods to [ProductStockModel].
extension ProductStockModelPatterns on ProductStockModel {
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
    TResult Function(_ProductStockModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductStockModel() when $default != null:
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
    TResult Function(_ProductStockModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductStockModel():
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
    TResult? Function(_ProductStockModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductStockModel() when $default != null:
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
            int storeId,
            int productId,
            double quantity,
            double reservedQuantity,
            double availableQuantity,
            double minStock,
            double? maxStock,
            double averageCost,
            double totalCost,
            bool isActive,
            DateTime? lastMovementAt,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductStockModel() when $default != null:
        return $default(
            _that.id,
            _that.storeId,
            _that.productId,
            _that.quantity,
            _that.reservedQuantity,
            _that.availableQuantity,
            _that.minStock,
            _that.maxStock,
            _that.averageCost,
            _that.totalCost,
            _that.isActive,
            _that.lastMovementAt,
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
            int storeId,
            int productId,
            double quantity,
            double reservedQuantity,
            double availableQuantity,
            double minStock,
            double? maxStock,
            double averageCost,
            double totalCost,
            bool isActive,
            DateTime? lastMovementAt,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductStockModel():
        return $default(
            _that.id,
            _that.storeId,
            _that.productId,
            _that.quantity,
            _that.reservedQuantity,
            _that.availableQuantity,
            _that.minStock,
            _that.maxStock,
            _that.averageCost,
            _that.totalCost,
            _that.isActive,
            _that.lastMovementAt,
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
            int storeId,
            int productId,
            double quantity,
            double reservedQuantity,
            double availableQuantity,
            double minStock,
            double? maxStock,
            double averageCost,
            double totalCost,
            bool isActive,
            DateTime? lastMovementAt,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductStockModel() when $default != null:
        return $default(
            _that.id,
            _that.storeId,
            _that.productId,
            _that.quantity,
            _that.reservedQuantity,
            _that.availableQuantity,
            _that.minStock,
            _that.maxStock,
            _that.averageCost,
            _that.totalCost,
            _that.isActive,
            _that.lastMovementAt,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ProductStockModel implements ProductStockModel {
  const _ProductStockModel(
      {required this.id,
      required this.storeId,
      required this.productId,
      this.quantity = 0.0,
      this.reservedQuantity = 0.0,
      this.availableQuantity = 0.0,
      this.minStock = 0.0,
      this.maxStock,
      this.averageCost = 0.0,
      this.totalCost = 0.0,
      this.isActive = true,
      this.lastMovementAt,
      required this.createdAt,
      this.updatedAt});
  factory _ProductStockModel.fromJson(Map<String, dynamic> json) =>
      _$ProductStockModelFromJson(json);

  @override
  final int id;
  @override
  final int storeId;
  @override
  final int productId;
  @override
  @JsonKey()
  final double quantity;
  @override
  @JsonKey()
  final double reservedQuantity;
  @override
  @JsonKey()
  final double availableQuantity;
  @override
  @JsonKey()
  final double minStock;
  @override
  final double? maxStock;
  @override
  @JsonKey()
  final double averageCost;
  @override
  @JsonKey()
  final double totalCost;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final DateTime? lastMovementAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of ProductStockModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProductStockModelCopyWith<_ProductStockModel> get copyWith =>
      __$ProductStockModelCopyWithImpl<_ProductStockModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ProductStockModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProductStockModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.reservedQuantity, reservedQuantity) ||
                other.reservedQuantity == reservedQuantity) &&
            (identical(other.availableQuantity, availableQuantity) ||
                other.availableQuantity == availableQuantity) &&
            (identical(other.minStock, minStock) ||
                other.minStock == minStock) &&
            (identical(other.maxStock, maxStock) ||
                other.maxStock == maxStock) &&
            (identical(other.averageCost, averageCost) ||
                other.averageCost == averageCost) &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.lastMovementAt, lastMovementAt) ||
                other.lastMovementAt == lastMovementAt) &&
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
      storeId,
      productId,
      quantity,
      reservedQuantity,
      availableQuantity,
      minStock,
      maxStock,
      averageCost,
      totalCost,
      isActive,
      lastMovementAt,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'ProductStockModel(id: $id, storeId: $storeId, productId: $productId, quantity: $quantity, reservedQuantity: $reservedQuantity, availableQuantity: $availableQuantity, minStock: $minStock, maxStock: $maxStock, averageCost: $averageCost, totalCost: $totalCost, isActive: $isActive, lastMovementAt: $lastMovementAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$ProductStockModelCopyWith<$Res>
    implements $ProductStockModelCopyWith<$Res> {
  factory _$ProductStockModelCopyWith(
          _ProductStockModel value, $Res Function(_ProductStockModel) _then) =
      __$ProductStockModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int storeId,
      int productId,
      double quantity,
      double reservedQuantity,
      double availableQuantity,
      double minStock,
      double? maxStock,
      double averageCost,
      double totalCost,
      bool isActive,
      DateTime? lastMovementAt,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$ProductStockModelCopyWithImpl<$Res>
    implements _$ProductStockModelCopyWith<$Res> {
  __$ProductStockModelCopyWithImpl(this._self, this._then);

  final _ProductStockModel _self;
  final $Res Function(_ProductStockModel) _then;

  /// Create a copy of ProductStockModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? storeId = null,
    Object? productId = null,
    Object? quantity = null,
    Object? reservedQuantity = null,
    Object? availableQuantity = null,
    Object? minStock = null,
    Object? maxStock = freezed,
    Object? averageCost = null,
    Object? totalCost = null,
    Object? isActive = null,
    Object? lastMovementAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_ProductStockModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      reservedQuantity: null == reservedQuantity
          ? _self.reservedQuantity
          : reservedQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      availableQuantity: null == availableQuantity
          ? _self.availableQuantity
          : availableQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      minStock: null == minStock
          ? _self.minStock
          : minStock // ignore: cast_nullable_to_non_nullable
              as double,
      maxStock: freezed == maxStock
          ? _self.maxStock
          : maxStock // ignore: cast_nullable_to_non_nullable
              as double?,
      averageCost: null == averageCost
          ? _self.averageCost
          : averageCost // ignore: cast_nullable_to_non_nullable
              as double,
      totalCost: null == totalCost
          ? _self.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      lastMovementAt: freezed == lastMovementAt
          ? _self.lastMovementAt
          : lastMovementAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
