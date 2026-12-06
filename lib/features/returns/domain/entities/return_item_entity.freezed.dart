// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_item_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnItemEntity {
  int get id;
  int get returnId;
  int get saleItemId;
  int get productId;
  int? get productUnitId;
  String get productName;
  String get unitName;
  double get quantity;
  double get conversionFactor;
  double get baseQuantity;
  String get baseUnit;
  double get unitPrice;
  double get originalQuantity;
  double get originalBaseQuantity;
  double get discountPercentage;
  double get discountAmount;
  double get taxPercentage;
  double get taxAmount;
  double get subtotal;
  double get totalAmount;
  String get itemCondition;
  String get inventoryDisposition;
  bool get addedToStock;
  String? get reason;
  String? get notes;
  DateTime get createdAt;
  DateTime get updatedAt;

  /// Create a copy of ReturnItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnItemEntityCopyWith<ReturnItemEntity> get copyWith =>
      _$ReturnItemEntityCopyWithImpl<ReturnItemEntity>(
          this as ReturnItemEntity, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnItemEntity &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId) &&
            (identical(other.saleItemId, saleItemId) ||
                other.saleItemId == saleItemId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.baseQuantity, baseQuantity) ||
                other.baseQuantity == baseQuantity) &&
            (identical(other.baseUnit, baseUnit) ||
                other.baseUnit == baseUnit) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.originalQuantity, originalQuantity) ||
                other.originalQuantity == originalQuantity) &&
            (identical(other.originalBaseQuantity, originalBaseQuantity) ||
                other.originalBaseQuantity == originalBaseQuantity) &&
            (identical(other.discountPercentage, discountPercentage) ||
                other.discountPercentage == discountPercentage) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxPercentage, taxPercentage) ||
                other.taxPercentage == taxPercentage) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.itemCondition, itemCondition) ||
                other.itemCondition == itemCondition) &&
            (identical(other.inventoryDisposition, inventoryDisposition) ||
                other.inventoryDisposition == inventoryDisposition) &&
            (identical(other.addedToStock, addedToStock) ||
                other.addedToStock == addedToStock) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        returnId,
        saleItemId,
        productId,
        productUnitId,
        productName,
        unitName,
        quantity,
        conversionFactor,
        baseQuantity,
        baseUnit,
        unitPrice,
        originalQuantity,
        originalBaseQuantity,
        discountPercentage,
        discountAmount,
        taxPercentage,
        taxAmount,
        subtotal,
        totalAmount,
        itemCondition,
        inventoryDisposition,
        addedToStock,
        reason,
        notes,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'ReturnItemEntity(id: $id, returnId: $returnId, saleItemId: $saleItemId, productId: $productId, productUnitId: $productUnitId, productName: $productName, unitName: $unitName, quantity: $quantity, conversionFactor: $conversionFactor, baseQuantity: $baseQuantity, baseUnit: $baseUnit, unitPrice: $unitPrice, originalQuantity: $originalQuantity, originalBaseQuantity: $originalBaseQuantity, discountPercentage: $discountPercentage, discountAmount: $discountAmount, taxPercentage: $taxPercentage, taxAmount: $taxAmount, subtotal: $subtotal, totalAmount: $totalAmount, itemCondition: $itemCondition, inventoryDisposition: $inventoryDisposition, addedToStock: $addedToStock, reason: $reason, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $ReturnItemEntityCopyWith<$Res> {
  factory $ReturnItemEntityCopyWith(
          ReturnItemEntity value, $Res Function(ReturnItemEntity) _then) =
      _$ReturnItemEntityCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int returnId,
      int saleItemId,
      int productId,
      int? productUnitId,
      String productName,
      String unitName,
      double quantity,
      double conversionFactor,
      double baseQuantity,
      String baseUnit,
      double unitPrice,
      double originalQuantity,
      double originalBaseQuantity,
      double discountPercentage,
      double discountAmount,
      double taxPercentage,
      double taxAmount,
      double subtotal,
      double totalAmount,
      String itemCondition,
      String inventoryDisposition,
      bool addedToStock,
      String? reason,
      String? notes,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$ReturnItemEntityCopyWithImpl<$Res>
    implements $ReturnItemEntityCopyWith<$Res> {
  _$ReturnItemEntityCopyWithImpl(this._self, this._then);

  final ReturnItemEntity _self;
  final $Res Function(ReturnItemEntity) _then;

  /// Create a copy of ReturnItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? returnId = null,
    Object? saleItemId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? productName = null,
    Object? unitName = null,
    Object? quantity = null,
    Object? conversionFactor = null,
    Object? baseQuantity = null,
    Object? baseUnit = null,
    Object? unitPrice = null,
    Object? originalQuantity = null,
    Object? originalBaseQuantity = null,
    Object? discountPercentage = null,
    Object? discountAmount = null,
    Object? taxPercentage = null,
    Object? taxAmount = null,
    Object? subtotal = null,
    Object? totalAmount = null,
    Object? itemCondition = null,
    Object? inventoryDisposition = null,
    Object? addedToStock = null,
    Object? reason = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
      saleItemId: null == saleItemId
          ? _self.saleItemId
          : saleItemId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      productName: null == productName
          ? _self.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      unitName: null == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      baseQuantity: null == baseQuantity
          ? _self.baseQuantity
          : baseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      baseUnit: null == baseUnit
          ? _self.baseUnit
          : baseUnit // ignore: cast_nullable_to_non_nullable
              as String,
      unitPrice: null == unitPrice
          ? _self.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      originalQuantity: null == originalQuantity
          ? _self.originalQuantity
          : originalQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      originalBaseQuantity: null == originalBaseQuantity
          ? _self.originalBaseQuantity
          : originalBaseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      discountPercentage: null == discountPercentage
          ? _self.discountPercentage
          : discountPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _self.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxPercentage: null == taxPercentage
          ? _self.taxPercentage
          : taxPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _self.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      subtotal: null == subtotal
          ? _self.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      itemCondition: null == itemCondition
          ? _self.itemCondition
          : itemCondition // ignore: cast_nullable_to_non_nullable
              as String,
      inventoryDisposition: null == inventoryDisposition
          ? _self.inventoryDisposition
          : inventoryDisposition // ignore: cast_nullable_to_non_nullable
              as String,
      addedToStock: null == addedToStock
          ? _self.addedToStock
          : addedToStock // ignore: cast_nullable_to_non_nullable
              as bool,
      reason: freezed == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [ReturnItemEntity].
extension ReturnItemEntityPatterns on ReturnItemEntity {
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
    TResult Function(_ReturnItemEntity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReturnItemEntity() when $default != null:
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
    TResult Function(_ReturnItemEntity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnItemEntity():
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
    TResult? Function(_ReturnItemEntity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnItemEntity() when $default != null:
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
            int returnId,
            int saleItemId,
            int productId,
            int? productUnitId,
            String productName,
            String unitName,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            String baseUnit,
            double unitPrice,
            double originalQuantity,
            double originalBaseQuantity,
            double discountPercentage,
            double discountAmount,
            double taxPercentage,
            double taxAmount,
            double subtotal,
            double totalAmount,
            String itemCondition,
            String inventoryDisposition,
            bool addedToStock,
            String? reason,
            String? notes,
            DateTime createdAt,
            DateTime updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReturnItemEntity() when $default != null:
        return $default(
            _that.id,
            _that.returnId,
            _that.saleItemId,
            _that.productId,
            _that.productUnitId,
            _that.productName,
            _that.unitName,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.baseUnit,
            _that.unitPrice,
            _that.originalQuantity,
            _that.originalBaseQuantity,
            _that.discountPercentage,
            _that.discountAmount,
            _that.taxPercentage,
            _that.taxAmount,
            _that.subtotal,
            _that.totalAmount,
            _that.itemCondition,
            _that.inventoryDisposition,
            _that.addedToStock,
            _that.reason,
            _that.notes,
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
            int returnId,
            int saleItemId,
            int productId,
            int? productUnitId,
            String productName,
            String unitName,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            String baseUnit,
            double unitPrice,
            double originalQuantity,
            double originalBaseQuantity,
            double discountPercentage,
            double discountAmount,
            double taxPercentage,
            double taxAmount,
            double subtotal,
            double totalAmount,
            String itemCondition,
            String inventoryDisposition,
            bool addedToStock,
            String? reason,
            String? notes,
            DateTime createdAt,
            DateTime updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnItemEntity():
        return $default(
            _that.id,
            _that.returnId,
            _that.saleItemId,
            _that.productId,
            _that.productUnitId,
            _that.productName,
            _that.unitName,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.baseUnit,
            _that.unitPrice,
            _that.originalQuantity,
            _that.originalBaseQuantity,
            _that.discountPercentage,
            _that.discountAmount,
            _that.taxPercentage,
            _that.taxAmount,
            _that.subtotal,
            _that.totalAmount,
            _that.itemCondition,
            _that.inventoryDisposition,
            _that.addedToStock,
            _that.reason,
            _that.notes,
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
            int returnId,
            int saleItemId,
            int productId,
            int? productUnitId,
            String productName,
            String unitName,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            String baseUnit,
            double unitPrice,
            double originalQuantity,
            double originalBaseQuantity,
            double discountPercentage,
            double discountAmount,
            double taxPercentage,
            double taxAmount,
            double subtotal,
            double totalAmount,
            String itemCondition,
            String inventoryDisposition,
            bool addedToStock,
            String? reason,
            String? notes,
            DateTime createdAt,
            DateTime updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnItemEntity() when $default != null:
        return $default(
            _that.id,
            _that.returnId,
            _that.saleItemId,
            _that.productId,
            _that.productUnitId,
            _that.productName,
            _that.unitName,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.baseUnit,
            _that.unitPrice,
            _that.originalQuantity,
            _that.originalBaseQuantity,
            _that.discountPercentage,
            _that.discountAmount,
            _that.taxPercentage,
            _that.taxAmount,
            _that.subtotal,
            _that.totalAmount,
            _that.itemCondition,
            _that.inventoryDisposition,
            _that.addedToStock,
            _that.reason,
            _that.notes,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReturnItemEntity implements ReturnItemEntity {
  const _ReturnItemEntity(
      {required this.id,
      required this.returnId,
      required this.saleItemId,
      required this.productId,
      this.productUnitId,
      required this.productName,
      required this.unitName,
      required this.quantity,
      required this.conversionFactor,
      required this.baseQuantity,
      required this.baseUnit,
      required this.unitPrice,
      required this.originalQuantity,
      required this.originalBaseQuantity,
      required this.discountPercentage,
      required this.discountAmount,
      required this.taxPercentage,
      required this.taxAmount,
      required this.subtotal,
      required this.totalAmount,
      required this.itemCondition,
      required this.inventoryDisposition,
      required this.addedToStock,
      this.reason,
      this.notes,
      required this.createdAt,
      required this.updatedAt});

  @override
  final int id;
  @override
  final int returnId;
  @override
  final int saleItemId;
  @override
  final int productId;
  @override
  final int? productUnitId;
  @override
  final String productName;
  @override
  final String unitName;
  @override
  final double quantity;
  @override
  final double conversionFactor;
  @override
  final double baseQuantity;
  @override
  final String baseUnit;
  @override
  final double unitPrice;
  @override
  final double originalQuantity;
  @override
  final double originalBaseQuantity;
  @override
  final double discountPercentage;
  @override
  final double discountAmount;
  @override
  final double taxPercentage;
  @override
  final double taxAmount;
  @override
  final double subtotal;
  @override
  final double totalAmount;
  @override
  final String itemCondition;
  @override
  final String inventoryDisposition;
  @override
  final bool addedToStock;
  @override
  final String? reason;
  @override
  final String? notes;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  /// Create a copy of ReturnItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReturnItemEntityCopyWith<_ReturnItemEntity> get copyWith =>
      __$ReturnItemEntityCopyWithImpl<_ReturnItemEntity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReturnItemEntity &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId) &&
            (identical(other.saleItemId, saleItemId) ||
                other.saleItemId == saleItemId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.baseQuantity, baseQuantity) ||
                other.baseQuantity == baseQuantity) &&
            (identical(other.baseUnit, baseUnit) ||
                other.baseUnit == baseUnit) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.originalQuantity, originalQuantity) ||
                other.originalQuantity == originalQuantity) &&
            (identical(other.originalBaseQuantity, originalBaseQuantity) ||
                other.originalBaseQuantity == originalBaseQuantity) &&
            (identical(other.discountPercentage, discountPercentage) ||
                other.discountPercentage == discountPercentage) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxPercentage, taxPercentage) ||
                other.taxPercentage == taxPercentage) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.itemCondition, itemCondition) ||
                other.itemCondition == itemCondition) &&
            (identical(other.inventoryDisposition, inventoryDisposition) ||
                other.inventoryDisposition == inventoryDisposition) &&
            (identical(other.addedToStock, addedToStock) ||
                other.addedToStock == addedToStock) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        returnId,
        saleItemId,
        productId,
        productUnitId,
        productName,
        unitName,
        quantity,
        conversionFactor,
        baseQuantity,
        baseUnit,
        unitPrice,
        originalQuantity,
        originalBaseQuantity,
        discountPercentage,
        discountAmount,
        taxPercentage,
        taxAmount,
        subtotal,
        totalAmount,
        itemCondition,
        inventoryDisposition,
        addedToStock,
        reason,
        notes,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'ReturnItemEntity(id: $id, returnId: $returnId, saleItemId: $saleItemId, productId: $productId, productUnitId: $productUnitId, productName: $productName, unitName: $unitName, quantity: $quantity, conversionFactor: $conversionFactor, baseQuantity: $baseQuantity, baseUnit: $baseUnit, unitPrice: $unitPrice, originalQuantity: $originalQuantity, originalBaseQuantity: $originalBaseQuantity, discountPercentage: $discountPercentage, discountAmount: $discountAmount, taxPercentage: $taxPercentage, taxAmount: $taxAmount, subtotal: $subtotal, totalAmount: $totalAmount, itemCondition: $itemCondition, inventoryDisposition: $inventoryDisposition, addedToStock: $addedToStock, reason: $reason, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$ReturnItemEntityCopyWith<$Res>
    implements $ReturnItemEntityCopyWith<$Res> {
  factory _$ReturnItemEntityCopyWith(
          _ReturnItemEntity value, $Res Function(_ReturnItemEntity) _then) =
      __$ReturnItemEntityCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int returnId,
      int saleItemId,
      int productId,
      int? productUnitId,
      String productName,
      String unitName,
      double quantity,
      double conversionFactor,
      double baseQuantity,
      String baseUnit,
      double unitPrice,
      double originalQuantity,
      double originalBaseQuantity,
      double discountPercentage,
      double discountAmount,
      double taxPercentage,
      double taxAmount,
      double subtotal,
      double totalAmount,
      String itemCondition,
      String inventoryDisposition,
      bool addedToStock,
      String? reason,
      String? notes,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$ReturnItemEntityCopyWithImpl<$Res>
    implements _$ReturnItemEntityCopyWith<$Res> {
  __$ReturnItemEntityCopyWithImpl(this._self, this._then);

  final _ReturnItemEntity _self;
  final $Res Function(_ReturnItemEntity) _then;

  /// Create a copy of ReturnItemEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? returnId = null,
    Object? saleItemId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? productName = null,
    Object? unitName = null,
    Object? quantity = null,
    Object? conversionFactor = null,
    Object? baseQuantity = null,
    Object? baseUnit = null,
    Object? unitPrice = null,
    Object? originalQuantity = null,
    Object? originalBaseQuantity = null,
    Object? discountPercentage = null,
    Object? discountAmount = null,
    Object? taxPercentage = null,
    Object? taxAmount = null,
    Object? subtotal = null,
    Object? totalAmount = null,
    Object? itemCondition = null,
    Object? inventoryDisposition = null,
    Object? addedToStock = null,
    Object? reason = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_ReturnItemEntity(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
      saleItemId: null == saleItemId
          ? _self.saleItemId
          : saleItemId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      productName: null == productName
          ? _self.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      unitName: null == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      baseQuantity: null == baseQuantity
          ? _self.baseQuantity
          : baseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      baseUnit: null == baseUnit
          ? _self.baseUnit
          : baseUnit // ignore: cast_nullable_to_non_nullable
              as String,
      unitPrice: null == unitPrice
          ? _self.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      originalQuantity: null == originalQuantity
          ? _self.originalQuantity
          : originalQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      originalBaseQuantity: null == originalBaseQuantity
          ? _self.originalBaseQuantity
          : originalBaseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      discountPercentage: null == discountPercentage
          ? _self.discountPercentage
          : discountPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _self.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxPercentage: null == taxPercentage
          ? _self.taxPercentage
          : taxPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _self.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      subtotal: null == subtotal
          ? _self.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      itemCondition: null == itemCondition
          ? _self.itemCondition
          : itemCondition // ignore: cast_nullable_to_non_nullable
              as String,
      inventoryDisposition: null == inventoryDisposition
          ? _self.inventoryDisposition
          : inventoryDisposition // ignore: cast_nullable_to_non_nullable
              as String,
      addedToStock: null == addedToStock
          ? _self.addedToStock
          : addedToStock // ignore: cast_nullable_to_non_nullable
              as bool,
      reason: freezed == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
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
