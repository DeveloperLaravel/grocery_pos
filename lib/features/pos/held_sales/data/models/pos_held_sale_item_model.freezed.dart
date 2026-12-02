// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_held_sale_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosHeldSaleItemModel {
  int get id;
  int get heldSaleId;
  int get productId;
  int? get productUnitId;
  String get productName;
  String? get productCode;
  String? get barcode;
  String get unitName;
  double get quantity;
  double get conversionFactor;
  double get baseQuantity;
  double get unitPrice;
  double get baseUnitPrice;
  double get discountPercent;
  double get discountAmount;
  double get taxPercent;
  double get taxAmount;
  double get subtotal;
  double get total;
  int get sortOrder;
  String? get notes;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of PosHeldSaleItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PosHeldSaleItemModelCopyWith<PosHeldSaleItemModel> get copyWith =>
      _$PosHeldSaleItemModelCopyWithImpl<PosHeldSaleItemModel>(
          this as PosHeldSaleItemModel, _$identity);

  /// Serializes this PosHeldSaleItemModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PosHeldSaleItemModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.heldSaleId, heldSaleId) ||
                other.heldSaleId == heldSaleId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productCode, productCode) ||
                other.productCode == productCode) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.baseQuantity, baseQuantity) ||
                other.baseQuantity == baseQuantity) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.baseUnitPrice, baseUnitPrice) ||
                other.baseUnitPrice == baseUnitPrice) &&
            (identical(other.discountPercent, discountPercent) ||
                other.discountPercent == discountPercent) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxPercent, taxPercent) ||
                other.taxPercent == taxPercent) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        heldSaleId,
        productId,
        productUnitId,
        productName,
        productCode,
        barcode,
        unitName,
        quantity,
        conversionFactor,
        baseQuantity,
        unitPrice,
        baseUnitPrice,
        discountPercent,
        discountAmount,
        taxPercent,
        taxAmount,
        subtotal,
        total,
        sortOrder,
        notes,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'PosHeldSaleItemModel(id: $id, heldSaleId: $heldSaleId, productId: $productId, productUnitId: $productUnitId, productName: $productName, productCode: $productCode, barcode: $barcode, unitName: $unitName, quantity: $quantity, conversionFactor: $conversionFactor, baseQuantity: $baseQuantity, unitPrice: $unitPrice, baseUnitPrice: $baseUnitPrice, discountPercent: $discountPercent, discountAmount: $discountAmount, taxPercent: $taxPercent, taxAmount: $taxAmount, subtotal: $subtotal, total: $total, sortOrder: $sortOrder, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $PosHeldSaleItemModelCopyWith<$Res> {
  factory $PosHeldSaleItemModelCopyWith(PosHeldSaleItemModel value,
          $Res Function(PosHeldSaleItemModel) _then) =
      _$PosHeldSaleItemModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int heldSaleId,
      int productId,
      int? productUnitId,
      String productName,
      String? productCode,
      String? barcode,
      String unitName,
      double quantity,
      double conversionFactor,
      double baseQuantity,
      double unitPrice,
      double baseUnitPrice,
      double discountPercent,
      double discountAmount,
      double taxPercent,
      double taxAmount,
      double subtotal,
      double total,
      int sortOrder,
      String? notes,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$PosHeldSaleItemModelCopyWithImpl<$Res>
    implements $PosHeldSaleItemModelCopyWith<$Res> {
  _$PosHeldSaleItemModelCopyWithImpl(this._self, this._then);

  final PosHeldSaleItemModel _self;
  final $Res Function(PosHeldSaleItemModel) _then;

  /// Create a copy of PosHeldSaleItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? heldSaleId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? productName = null,
    Object? productCode = freezed,
    Object? barcode = freezed,
    Object? unitName = null,
    Object? quantity = null,
    Object? conversionFactor = null,
    Object? baseQuantity = null,
    Object? unitPrice = null,
    Object? baseUnitPrice = null,
    Object? discountPercent = null,
    Object? discountAmount = null,
    Object? taxPercent = null,
    Object? taxAmount = null,
    Object? subtotal = null,
    Object? total = null,
    Object? sortOrder = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      heldSaleId: null == heldSaleId
          ? _self.heldSaleId
          : heldSaleId // ignore: cast_nullable_to_non_nullable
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
      productCode: freezed == productCode
          ? _self.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      barcode: freezed == barcode
          ? _self.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String?,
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
      unitPrice: null == unitPrice
          ? _self.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      baseUnitPrice: null == baseUnitPrice
          ? _self.baseUnitPrice
          : baseUnitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      discountPercent: null == discountPercent
          ? _self.discountPercent
          : discountPercent // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _self.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxPercent: null == taxPercent
          ? _self.taxPercent
          : taxPercent // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _self.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      subtotal: null == subtotal
          ? _self.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      sortOrder: null == sortOrder
          ? _self.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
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

/// Adds pattern-matching-related methods to [PosHeldSaleItemModel].
extension PosHeldSaleItemModelPatterns on PosHeldSaleItemModel {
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
    TResult Function(_PosHeldSaleItemModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleItemModel() when $default != null:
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
    TResult Function(_PosHeldSaleItemModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleItemModel():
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
    TResult? Function(_PosHeldSaleItemModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleItemModel() when $default != null:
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
            int heldSaleId,
            int productId,
            int? productUnitId,
            String productName,
            String? productCode,
            String? barcode,
            String unitName,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            double unitPrice,
            double baseUnitPrice,
            double discountPercent,
            double discountAmount,
            double taxPercent,
            double taxAmount,
            double subtotal,
            double total,
            int sortOrder,
            String? notes,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleItemModel() when $default != null:
        return $default(
            _that.id,
            _that.heldSaleId,
            _that.productId,
            _that.productUnitId,
            _that.productName,
            _that.productCode,
            _that.barcode,
            _that.unitName,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.unitPrice,
            _that.baseUnitPrice,
            _that.discountPercent,
            _that.discountAmount,
            _that.taxPercent,
            _that.taxAmount,
            _that.subtotal,
            _that.total,
            _that.sortOrder,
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
            int heldSaleId,
            int productId,
            int? productUnitId,
            String productName,
            String? productCode,
            String? barcode,
            String unitName,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            double unitPrice,
            double baseUnitPrice,
            double discountPercent,
            double discountAmount,
            double taxPercent,
            double taxAmount,
            double subtotal,
            double total,
            int sortOrder,
            String? notes,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleItemModel():
        return $default(
            _that.id,
            _that.heldSaleId,
            _that.productId,
            _that.productUnitId,
            _that.productName,
            _that.productCode,
            _that.barcode,
            _that.unitName,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.unitPrice,
            _that.baseUnitPrice,
            _that.discountPercent,
            _that.discountAmount,
            _that.taxPercent,
            _that.taxAmount,
            _that.subtotal,
            _that.total,
            _that.sortOrder,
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
            int heldSaleId,
            int productId,
            int? productUnitId,
            String productName,
            String? productCode,
            String? barcode,
            String unitName,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            double unitPrice,
            double baseUnitPrice,
            double discountPercent,
            double discountAmount,
            double taxPercent,
            double taxAmount,
            double subtotal,
            double total,
            int sortOrder,
            String? notes,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleItemModel() when $default != null:
        return $default(
            _that.id,
            _that.heldSaleId,
            _that.productId,
            _that.productUnitId,
            _that.productName,
            _that.productCode,
            _that.barcode,
            _that.unitName,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.unitPrice,
            _that.baseUnitPrice,
            _that.discountPercent,
            _that.discountAmount,
            _that.taxPercent,
            _that.taxAmount,
            _that.subtotal,
            _that.total,
            _that.sortOrder,
            _that.notes,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PosHeldSaleItemModel extends PosHeldSaleItemModel {
  const _PosHeldSaleItemModel(
      {required this.id,
      required this.heldSaleId,
      required this.productId,
      this.productUnitId,
      required this.productName,
      this.productCode,
      this.barcode,
      required this.unitName,
      required this.quantity,
      required this.conversionFactor,
      required this.baseQuantity,
      required this.unitPrice,
      required this.baseUnitPrice,
      required this.discountPercent,
      required this.discountAmount,
      required this.taxPercent,
      required this.taxAmount,
      required this.subtotal,
      required this.total,
      required this.sortOrder,
      this.notes,
      required this.createdAt,
      this.updatedAt})
      : super._();
  factory _PosHeldSaleItemModel.fromJson(Map<String, dynamic> json) =>
      _$PosHeldSaleItemModelFromJson(json);

  @override
  final int id;
  @override
  final int heldSaleId;
  @override
  final int productId;
  @override
  final int? productUnitId;
  @override
  final String productName;
  @override
  final String? productCode;
  @override
  final String? barcode;
  @override
  final String unitName;
  @override
  final double quantity;
  @override
  final double conversionFactor;
  @override
  final double baseQuantity;
  @override
  final double unitPrice;
  @override
  final double baseUnitPrice;
  @override
  final double discountPercent;
  @override
  final double discountAmount;
  @override
  final double taxPercent;
  @override
  final double taxAmount;
  @override
  final double subtotal;
  @override
  final double total;
  @override
  final int sortOrder;
  @override
  final String? notes;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of PosHeldSaleItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PosHeldSaleItemModelCopyWith<_PosHeldSaleItemModel> get copyWith =>
      __$PosHeldSaleItemModelCopyWithImpl<_PosHeldSaleItemModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PosHeldSaleItemModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PosHeldSaleItemModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.heldSaleId, heldSaleId) ||
                other.heldSaleId == heldSaleId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productCode, productCode) ||
                other.productCode == productCode) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.baseQuantity, baseQuantity) ||
                other.baseQuantity == baseQuantity) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.baseUnitPrice, baseUnitPrice) ||
                other.baseUnitPrice == baseUnitPrice) &&
            (identical(other.discountPercent, discountPercent) ||
                other.discountPercent == discountPercent) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxPercent, taxPercent) ||
                other.taxPercent == taxPercent) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        heldSaleId,
        productId,
        productUnitId,
        productName,
        productCode,
        barcode,
        unitName,
        quantity,
        conversionFactor,
        baseQuantity,
        unitPrice,
        baseUnitPrice,
        discountPercent,
        discountAmount,
        taxPercent,
        taxAmount,
        subtotal,
        total,
        sortOrder,
        notes,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'PosHeldSaleItemModel(id: $id, heldSaleId: $heldSaleId, productId: $productId, productUnitId: $productUnitId, productName: $productName, productCode: $productCode, barcode: $barcode, unitName: $unitName, quantity: $quantity, conversionFactor: $conversionFactor, baseQuantity: $baseQuantity, unitPrice: $unitPrice, baseUnitPrice: $baseUnitPrice, discountPercent: $discountPercent, discountAmount: $discountAmount, taxPercent: $taxPercent, taxAmount: $taxAmount, subtotal: $subtotal, total: $total, sortOrder: $sortOrder, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$PosHeldSaleItemModelCopyWith<$Res>
    implements $PosHeldSaleItemModelCopyWith<$Res> {
  factory _$PosHeldSaleItemModelCopyWith(_PosHeldSaleItemModel value,
          $Res Function(_PosHeldSaleItemModel) _then) =
      __$PosHeldSaleItemModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int heldSaleId,
      int productId,
      int? productUnitId,
      String productName,
      String? productCode,
      String? barcode,
      String unitName,
      double quantity,
      double conversionFactor,
      double baseQuantity,
      double unitPrice,
      double baseUnitPrice,
      double discountPercent,
      double discountAmount,
      double taxPercent,
      double taxAmount,
      double subtotal,
      double total,
      int sortOrder,
      String? notes,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$PosHeldSaleItemModelCopyWithImpl<$Res>
    implements _$PosHeldSaleItemModelCopyWith<$Res> {
  __$PosHeldSaleItemModelCopyWithImpl(this._self, this._then);

  final _PosHeldSaleItemModel _self;
  final $Res Function(_PosHeldSaleItemModel) _then;

  /// Create a copy of PosHeldSaleItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? heldSaleId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? productName = null,
    Object? productCode = freezed,
    Object? barcode = freezed,
    Object? unitName = null,
    Object? quantity = null,
    Object? conversionFactor = null,
    Object? baseQuantity = null,
    Object? unitPrice = null,
    Object? baseUnitPrice = null,
    Object? discountPercent = null,
    Object? discountAmount = null,
    Object? taxPercent = null,
    Object? taxAmount = null,
    Object? subtotal = null,
    Object? total = null,
    Object? sortOrder = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_PosHeldSaleItemModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      heldSaleId: null == heldSaleId
          ? _self.heldSaleId
          : heldSaleId // ignore: cast_nullable_to_non_nullable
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
      productCode: freezed == productCode
          ? _self.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      barcode: freezed == barcode
          ? _self.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String?,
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
      unitPrice: null == unitPrice
          ? _self.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      baseUnitPrice: null == baseUnitPrice
          ? _self.baseUnitPrice
          : baseUnitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      discountPercent: null == discountPercent
          ? _self.discountPercent
          : discountPercent // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _self.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxPercent: null == taxPercent
          ? _self.taxPercent
          : taxPercent // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _self.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      subtotal: null == subtotal
          ? _self.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      sortOrder: null == sortOrder
          ? _self.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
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
