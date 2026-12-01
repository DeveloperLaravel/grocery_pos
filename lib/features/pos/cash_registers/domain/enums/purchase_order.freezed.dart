// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseOrder {
  int get id;
  int get supplierId;
  String get invoiceNumber;
  String? get supplierInvoiceNumber;
  DateTime get purchaseDate;
  DateTime? get expectedDeliveryDate;
  DateTime? get completedAt;
  double get subtotal;
  double get discount;
  double get tax;
  double get shippingCost;
  double get additionalCost;
  double get total;
  double get paidAmount;
  double get remainingAmount;
  PurchaseOrderStatus get status;
  PurchasePaymentStatus get paymentStatus;
  String? get notes;
  String? get internalNotes;
  DateTime get createdAt;
  DateTime get updatedAt;
  List<PurchaseItem> get items;

  /// Create a copy of PurchaseOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderCopyWith<PurchaseOrder> get copyWith =>
      _$PurchaseOrderCopyWithImpl<PurchaseOrder>(
          this as PurchaseOrder, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrder &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.supplierId, supplierId) ||
                other.supplierId == supplierId) &&
            (identical(other.invoiceNumber, invoiceNumber) ||
                other.invoiceNumber == invoiceNumber) &&
            (identical(other.supplierInvoiceNumber, supplierInvoiceNumber) ||
                other.supplierInvoiceNumber == supplierInvoiceNumber) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.expectedDeliveryDate, expectedDeliveryDate) ||
                other.expectedDeliveryDate == expectedDeliveryDate) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.discount, discount) ||
                other.discount == discount) &&
            (identical(other.tax, tax) || other.tax == tax) &&
            (identical(other.shippingCost, shippingCost) ||
                other.shippingCost == shippingCost) &&
            (identical(other.additionalCost, additionalCost) ||
                other.additionalCost == additionalCost) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.paidAmount, paidAmount) ||
                other.paidAmount == paidAmount) &&
            (identical(other.remainingAmount, remainingAmount) ||
                other.remainingAmount == remainingAmount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.internalNotes, internalNotes) ||
                other.internalNotes == internalNotes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other.items, items));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        supplierId,
        invoiceNumber,
        supplierInvoiceNumber,
        purchaseDate,
        expectedDeliveryDate,
        completedAt,
        subtotal,
        discount,
        tax,
        shippingCost,
        additionalCost,
        total,
        paidAmount,
        remainingAmount,
        status,
        paymentStatus,
        notes,
        internalNotes,
        createdAt,
        updatedAt,
        const DeepCollectionEquality().hash(items)
      ]);

  @override
  String toString() {
    return 'PurchaseOrder(id: $id, supplierId: $supplierId, invoiceNumber: $invoiceNumber, supplierInvoiceNumber: $supplierInvoiceNumber, purchaseDate: $purchaseDate, expectedDeliveryDate: $expectedDeliveryDate, completedAt: $completedAt, subtotal: $subtotal, discount: $discount, tax: $tax, shippingCost: $shippingCost, additionalCost: $additionalCost, total: $total, paidAmount: $paidAmount, remainingAmount: $remainingAmount, status: $status, paymentStatus: $paymentStatus, notes: $notes, internalNotes: $internalNotes, createdAt: $createdAt, updatedAt: $updatedAt, items: $items)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderCopyWith<$Res> {
  factory $PurchaseOrderCopyWith(
          PurchaseOrder value, $Res Function(PurchaseOrder) _then) =
      _$PurchaseOrderCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int supplierId,
      String invoiceNumber,
      String? supplierInvoiceNumber,
      DateTime purchaseDate,
      DateTime? expectedDeliveryDate,
      DateTime? completedAt,
      double subtotal,
      double discount,
      double tax,
      double shippingCost,
      double additionalCost,
      double total,
      double paidAmount,
      double remainingAmount,
      PurchaseOrderStatus status,
      PurchasePaymentStatus paymentStatus,
      String? notes,
      String? internalNotes,
      DateTime createdAt,
      DateTime updatedAt,
      List<PurchaseItem> items});
}

/// @nodoc
class _$PurchaseOrderCopyWithImpl<$Res>
    implements $PurchaseOrderCopyWith<$Res> {
  _$PurchaseOrderCopyWithImpl(this._self, this._then);

  final PurchaseOrder _self;
  final $Res Function(PurchaseOrder) _then;

  /// Create a copy of PurchaseOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? supplierId = null,
    Object? invoiceNumber = null,
    Object? supplierInvoiceNumber = freezed,
    Object? purchaseDate = null,
    Object? expectedDeliveryDate = freezed,
    Object? completedAt = freezed,
    Object? subtotal = null,
    Object? discount = null,
    Object? tax = null,
    Object? shippingCost = null,
    Object? additionalCost = null,
    Object? total = null,
    Object? paidAmount = null,
    Object? remainingAmount = null,
    Object? status = null,
    Object? paymentStatus = null,
    Object? notes = freezed,
    Object? internalNotes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? items = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      supplierId: null == supplierId
          ? _self.supplierId
          : supplierId // ignore: cast_nullable_to_non_nullable
              as int,
      invoiceNumber: null == invoiceNumber
          ? _self.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      supplierInvoiceNumber: freezed == supplierInvoiceNumber
          ? _self.supplierInvoiceNumber
          : supplierInvoiceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      purchaseDate: null == purchaseDate
          ? _self.purchaseDate
          : purchaseDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expectedDeliveryDate: freezed == expectedDeliveryDate
          ? _self.expectedDeliveryDate
          : expectedDeliveryDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      subtotal: null == subtotal
          ? _self.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      discount: null == discount
          ? _self.discount
          : discount // ignore: cast_nullable_to_non_nullable
              as double,
      tax: null == tax
          ? _self.tax
          : tax // ignore: cast_nullable_to_non_nullable
              as double,
      shippingCost: null == shippingCost
          ? _self.shippingCost
          : shippingCost // ignore: cast_nullable_to_non_nullable
              as double,
      additionalCost: null == additionalCost
          ? _self.additionalCost
          : additionalCost // ignore: cast_nullable_to_non_nullable
              as double,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      paidAmount: null == paidAmount
          ? _self.paidAmount
          : paidAmount // ignore: cast_nullable_to_non_nullable
              as double,
      remainingAmount: null == remainingAmount
          ? _self.remainingAmount
          : remainingAmount // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as PurchaseOrderStatus,
      paymentStatus: null == paymentStatus
          ? _self.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as PurchasePaymentStatus,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      internalNotes: freezed == internalNotes
          ? _self.internalNotes
          : internalNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PurchaseItem>,
    ));
  }
}

/// Adds pattern-matching-related methods to [PurchaseOrder].
extension PurchaseOrderPatterns on PurchaseOrder {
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
    TResult Function(_PurchaseOrder value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrder() when $default != null:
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
    TResult Function(_PurchaseOrder value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrder():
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
    TResult? Function(_PurchaseOrder value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrder() when $default != null:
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
            int supplierId,
            String invoiceNumber,
            String? supplierInvoiceNumber,
            DateTime purchaseDate,
            DateTime? expectedDeliveryDate,
            DateTime? completedAt,
            double subtotal,
            double discount,
            double tax,
            double shippingCost,
            double additionalCost,
            double total,
            double paidAmount,
            double remainingAmount,
            PurchaseOrderStatus status,
            PurchasePaymentStatus paymentStatus,
            String? notes,
            String? internalNotes,
            DateTime createdAt,
            DateTime updatedAt,
            List<PurchaseItem> items)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrder() when $default != null:
        return $default(
            _that.id,
            _that.supplierId,
            _that.invoiceNumber,
            _that.supplierInvoiceNumber,
            _that.purchaseDate,
            _that.expectedDeliveryDate,
            _that.completedAt,
            _that.subtotal,
            _that.discount,
            _that.tax,
            _that.shippingCost,
            _that.additionalCost,
            _that.total,
            _that.paidAmount,
            _that.remainingAmount,
            _that.status,
            _that.paymentStatus,
            _that.notes,
            _that.internalNotes,
            _that.createdAt,
            _that.updatedAt,
            _that.items);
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
            int supplierId,
            String invoiceNumber,
            String? supplierInvoiceNumber,
            DateTime purchaseDate,
            DateTime? expectedDeliveryDate,
            DateTime? completedAt,
            double subtotal,
            double discount,
            double tax,
            double shippingCost,
            double additionalCost,
            double total,
            double paidAmount,
            double remainingAmount,
            PurchaseOrderStatus status,
            PurchasePaymentStatus paymentStatus,
            String? notes,
            String? internalNotes,
            DateTime createdAt,
            DateTime updatedAt,
            List<PurchaseItem> items)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrder():
        return $default(
            _that.id,
            _that.supplierId,
            _that.invoiceNumber,
            _that.supplierInvoiceNumber,
            _that.purchaseDate,
            _that.expectedDeliveryDate,
            _that.completedAt,
            _that.subtotal,
            _that.discount,
            _that.tax,
            _that.shippingCost,
            _that.additionalCost,
            _that.total,
            _that.paidAmount,
            _that.remainingAmount,
            _that.status,
            _that.paymentStatus,
            _that.notes,
            _that.internalNotes,
            _that.createdAt,
            _that.updatedAt,
            _that.items);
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
            int supplierId,
            String invoiceNumber,
            String? supplierInvoiceNumber,
            DateTime purchaseDate,
            DateTime? expectedDeliveryDate,
            DateTime? completedAt,
            double subtotal,
            double discount,
            double tax,
            double shippingCost,
            double additionalCost,
            double total,
            double paidAmount,
            double remainingAmount,
            PurchaseOrderStatus status,
            PurchasePaymentStatus paymentStatus,
            String? notes,
            String? internalNotes,
            DateTime createdAt,
            DateTime updatedAt,
            List<PurchaseItem> items)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrder() when $default != null:
        return $default(
            _that.id,
            _that.supplierId,
            _that.invoiceNumber,
            _that.supplierInvoiceNumber,
            _that.purchaseDate,
            _that.expectedDeliveryDate,
            _that.completedAt,
            _that.subtotal,
            _that.discount,
            _that.tax,
            _that.shippingCost,
            _that.additionalCost,
            _that.total,
            _that.paidAmount,
            _that.remainingAmount,
            _that.status,
            _that.paymentStatus,
            _that.notes,
            _that.internalNotes,
            _that.createdAt,
            _that.updatedAt,
            _that.items);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PurchaseOrder extends PurchaseOrder {
  const _PurchaseOrder(
      {required this.id,
      required this.supplierId,
      required this.invoiceNumber,
      this.supplierInvoiceNumber,
      required this.purchaseDate,
      this.expectedDeliveryDate,
      this.completedAt,
      required this.subtotal,
      required this.discount,
      required this.tax,
      required this.shippingCost,
      required this.additionalCost,
      required this.total,
      required this.paidAmount,
      required this.remainingAmount,
      this.status = PurchaseOrderStatus.draft,
      this.paymentStatus = PurchasePaymentStatus.unpaid,
      this.notes,
      this.internalNotes,
      required this.createdAt,
      required this.updatedAt,
      final List<PurchaseItem> items = const []})
      : _items = items,
        super._();

  @override
  final int id;
  @override
  final int supplierId;
  @override
  final String invoiceNumber;
  @override
  final String? supplierInvoiceNumber;
  @override
  final DateTime purchaseDate;
  @override
  final DateTime? expectedDeliveryDate;
  @override
  final DateTime? completedAt;
  @override
  final double subtotal;
  @override
  final double discount;
  @override
  final double tax;
  @override
  final double shippingCost;
  @override
  final double additionalCost;
  @override
  final double total;
  @override
  final double paidAmount;
  @override
  final double remainingAmount;
  @override
  @JsonKey()
  final PurchaseOrderStatus status;
  @override
  @JsonKey()
  final PurchasePaymentStatus paymentStatus;
  @override
  final String? notes;
  @override
  final String? internalNotes;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  final List<PurchaseItem> _items;
  @override
  @JsonKey()
  List<PurchaseItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of PurchaseOrder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PurchaseOrderCopyWith<_PurchaseOrder> get copyWith =>
      __$PurchaseOrderCopyWithImpl<_PurchaseOrder>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PurchaseOrder &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.supplierId, supplierId) ||
                other.supplierId == supplierId) &&
            (identical(other.invoiceNumber, invoiceNumber) ||
                other.invoiceNumber == invoiceNumber) &&
            (identical(other.supplierInvoiceNumber, supplierInvoiceNumber) ||
                other.supplierInvoiceNumber == supplierInvoiceNumber) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.expectedDeliveryDate, expectedDeliveryDate) ||
                other.expectedDeliveryDate == expectedDeliveryDate) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.discount, discount) ||
                other.discount == discount) &&
            (identical(other.tax, tax) || other.tax == tax) &&
            (identical(other.shippingCost, shippingCost) ||
                other.shippingCost == shippingCost) &&
            (identical(other.additionalCost, additionalCost) ||
                other.additionalCost == additionalCost) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.paidAmount, paidAmount) ||
                other.paidAmount == paidAmount) &&
            (identical(other.remainingAmount, remainingAmount) ||
                other.remainingAmount == remainingAmount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.internalNotes, internalNotes) ||
                other.internalNotes == internalNotes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        supplierId,
        invoiceNumber,
        supplierInvoiceNumber,
        purchaseDate,
        expectedDeliveryDate,
        completedAt,
        subtotal,
        discount,
        tax,
        shippingCost,
        additionalCost,
        total,
        paidAmount,
        remainingAmount,
        status,
        paymentStatus,
        notes,
        internalNotes,
        createdAt,
        updatedAt,
        const DeepCollectionEquality().hash(_items)
      ]);

  @override
  String toString() {
    return 'PurchaseOrder(id: $id, supplierId: $supplierId, invoiceNumber: $invoiceNumber, supplierInvoiceNumber: $supplierInvoiceNumber, purchaseDate: $purchaseDate, expectedDeliveryDate: $expectedDeliveryDate, completedAt: $completedAt, subtotal: $subtotal, discount: $discount, tax: $tax, shippingCost: $shippingCost, additionalCost: $additionalCost, total: $total, paidAmount: $paidAmount, remainingAmount: $remainingAmount, status: $status, paymentStatus: $paymentStatus, notes: $notes, internalNotes: $internalNotes, createdAt: $createdAt, updatedAt: $updatedAt, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$PurchaseOrderCopyWith<$Res>
    implements $PurchaseOrderCopyWith<$Res> {
  factory _$PurchaseOrderCopyWith(
          _PurchaseOrder value, $Res Function(_PurchaseOrder) _then) =
      __$PurchaseOrderCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int supplierId,
      String invoiceNumber,
      String? supplierInvoiceNumber,
      DateTime purchaseDate,
      DateTime? expectedDeliveryDate,
      DateTime? completedAt,
      double subtotal,
      double discount,
      double tax,
      double shippingCost,
      double additionalCost,
      double total,
      double paidAmount,
      double remainingAmount,
      PurchaseOrderStatus status,
      PurchasePaymentStatus paymentStatus,
      String? notes,
      String? internalNotes,
      DateTime createdAt,
      DateTime updatedAt,
      List<PurchaseItem> items});
}

/// @nodoc
class __$PurchaseOrderCopyWithImpl<$Res>
    implements _$PurchaseOrderCopyWith<$Res> {
  __$PurchaseOrderCopyWithImpl(this._self, this._then);

  final _PurchaseOrder _self;
  final $Res Function(_PurchaseOrder) _then;

  /// Create a copy of PurchaseOrder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? supplierId = null,
    Object? invoiceNumber = null,
    Object? supplierInvoiceNumber = freezed,
    Object? purchaseDate = null,
    Object? expectedDeliveryDate = freezed,
    Object? completedAt = freezed,
    Object? subtotal = null,
    Object? discount = null,
    Object? tax = null,
    Object? shippingCost = null,
    Object? additionalCost = null,
    Object? total = null,
    Object? paidAmount = null,
    Object? remainingAmount = null,
    Object? status = null,
    Object? paymentStatus = null,
    Object? notes = freezed,
    Object? internalNotes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? items = null,
  }) {
    return _then(_PurchaseOrder(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      supplierId: null == supplierId
          ? _self.supplierId
          : supplierId // ignore: cast_nullable_to_non_nullable
              as int,
      invoiceNumber: null == invoiceNumber
          ? _self.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      supplierInvoiceNumber: freezed == supplierInvoiceNumber
          ? _self.supplierInvoiceNumber
          : supplierInvoiceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      purchaseDate: null == purchaseDate
          ? _self.purchaseDate
          : purchaseDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expectedDeliveryDate: freezed == expectedDeliveryDate
          ? _self.expectedDeliveryDate
          : expectedDeliveryDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      subtotal: null == subtotal
          ? _self.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      discount: null == discount
          ? _self.discount
          : discount // ignore: cast_nullable_to_non_nullable
              as double,
      tax: null == tax
          ? _self.tax
          : tax // ignore: cast_nullable_to_non_nullable
              as double,
      shippingCost: null == shippingCost
          ? _self.shippingCost
          : shippingCost // ignore: cast_nullable_to_non_nullable
              as double,
      additionalCost: null == additionalCost
          ? _self.additionalCost
          : additionalCost // ignore: cast_nullable_to_non_nullable
              as double,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      paidAmount: null == paidAmount
          ? _self.paidAmount
          : paidAmount // ignore: cast_nullable_to_non_nullable
              as double,
      remainingAmount: null == remainingAmount
          ? _self.remainingAmount
          : remainingAmount // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as PurchaseOrderStatus,
      paymentStatus: null == paymentStatus
          ? _self.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as PurchasePaymentStatus,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      internalNotes: freezed == internalNotes
          ? _self.internalNotes
          : internalNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PurchaseItem>,
    ));
  }
}

// dart format on
