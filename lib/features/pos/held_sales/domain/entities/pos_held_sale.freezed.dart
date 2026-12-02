// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_held_sale.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosHeldSale {
  int get id;
  int get terminalId;
  int get registerId;
  int? get shiftId;
  int? get customerId;
  int get cashierId;
  String get heldNumber;
  String? get title;
  double get subtotal;
  double get discountAmount;
  double get taxAmount;
  double get total;
  String? get customerName;
  String? get customerPhone;
  String get status;
  DateTime get heldAt;
  DateTime? get resumedAt;
  DateTime? get cancelledAt;
  String? get notes;
  String? get cancellationReason;
  int? get createdBy;
  int? get updatedBy;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of PosHeldSale
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PosHeldSaleCopyWith<PosHeldSale> get copyWith =>
      _$PosHeldSaleCopyWithImpl<PosHeldSale>(this as PosHeldSale, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PosHeldSale &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId) &&
            (identical(other.heldNumber, heldNumber) ||
                other.heldNumber == heldNumber) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.customerPhone, customerPhone) ||
                other.customerPhone == customerPhone) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.heldAt, heldAt) || other.heldAt == heldAt) &&
            (identical(other.resumedAt, resumedAt) ||
                other.resumedAt == resumedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.cancellationReason, cancellationReason) ||
                other.cancellationReason == cancellationReason) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        terminalId,
        registerId,
        shiftId,
        customerId,
        cashierId,
        heldNumber,
        title,
        subtotal,
        discountAmount,
        taxAmount,
        total,
        customerName,
        customerPhone,
        status,
        heldAt,
        resumedAt,
        cancelledAt,
        notes,
        cancellationReason,
        createdBy,
        updatedBy,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'PosHeldSale(id: $id, terminalId: $terminalId, registerId: $registerId, shiftId: $shiftId, customerId: $customerId, cashierId: $cashierId, heldNumber: $heldNumber, title: $title, subtotal: $subtotal, discountAmount: $discountAmount, taxAmount: $taxAmount, total: $total, customerName: $customerName, customerPhone: $customerPhone, status: $status, heldAt: $heldAt, resumedAt: $resumedAt, cancelledAt: $cancelledAt, notes: $notes, cancellationReason: $cancellationReason, createdBy: $createdBy, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $PosHeldSaleCopyWith<$Res> {
  factory $PosHeldSaleCopyWith(
          PosHeldSale value, $Res Function(PosHeldSale) _then) =
      _$PosHeldSaleCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int terminalId,
      int registerId,
      int? shiftId,
      int? customerId,
      int cashierId,
      String heldNumber,
      String? title,
      double subtotal,
      double discountAmount,
      double taxAmount,
      double total,
      String? customerName,
      String? customerPhone,
      String status,
      DateTime heldAt,
      DateTime? resumedAt,
      DateTime? cancelledAt,
      String? notes,
      String? cancellationReason,
      int? createdBy,
      int? updatedBy,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$PosHeldSaleCopyWithImpl<$Res> implements $PosHeldSaleCopyWith<$Res> {
  _$PosHeldSaleCopyWithImpl(this._self, this._then);

  final PosHeldSale _self;
  final $Res Function(PosHeldSale) _then;

  /// Create a copy of PosHeldSale
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? terminalId = null,
    Object? registerId = null,
    Object? shiftId = freezed,
    Object? customerId = freezed,
    Object? cashierId = null,
    Object? heldNumber = null,
    Object? title = freezed,
    Object? subtotal = null,
    Object? discountAmount = null,
    Object? taxAmount = null,
    Object? total = null,
    Object? customerName = freezed,
    Object? customerPhone = freezed,
    Object? status = null,
    Object? heldAt = null,
    Object? resumedAt = freezed,
    Object? cancelledAt = freezed,
    Object? notes = freezed,
    Object? cancellationReason = freezed,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
      registerId: null == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int,
      shiftId: freezed == shiftId
          ? _self.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int?,
      customerId: freezed == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      cashierId: null == cashierId
          ? _self.cashierId
          : cashierId // ignore: cast_nullable_to_non_nullable
              as int,
      heldNumber: null == heldNumber
          ? _self.heldNumber
          : heldNumber // ignore: cast_nullable_to_non_nullable
              as String,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      subtotal: null == subtotal
          ? _self.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _self.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _self.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      customerName: freezed == customerName
          ? _self.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String?,
      customerPhone: freezed == customerPhone
          ? _self.customerPhone
          : customerPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      heldAt: null == heldAt
          ? _self.heldAt
          : heldAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      resumedAt: freezed == resumedAt
          ? _self.resumedAt
          : resumedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancelledAt: freezed == cancelledAt
          ? _self.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      cancellationReason: freezed == cancellationReason
          ? _self.cancellationReason
          : cancellationReason // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedBy: freezed == updatedBy
          ? _self.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as int?,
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

/// Adds pattern-matching-related methods to [PosHeldSale].
extension PosHeldSalePatterns on PosHeldSale {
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
    TResult Function(_PosHeldSale value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosHeldSale() when $default != null:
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
    TResult Function(_PosHeldSale value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSale():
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
    TResult? Function(_PosHeldSale value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSale() when $default != null:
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
            int terminalId,
            int registerId,
            int? shiftId,
            int? customerId,
            int cashierId,
            String heldNumber,
            String? title,
            double subtotal,
            double discountAmount,
            double taxAmount,
            double total,
            String? customerName,
            String? customerPhone,
            String status,
            DateTime heldAt,
            DateTime? resumedAt,
            DateTime? cancelledAt,
            String? notes,
            String? cancellationReason,
            int? createdBy,
            int? updatedBy,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosHeldSale() when $default != null:
        return $default(
            _that.id,
            _that.terminalId,
            _that.registerId,
            _that.shiftId,
            _that.customerId,
            _that.cashierId,
            _that.heldNumber,
            _that.title,
            _that.subtotal,
            _that.discountAmount,
            _that.taxAmount,
            _that.total,
            _that.customerName,
            _that.customerPhone,
            _that.status,
            _that.heldAt,
            _that.resumedAt,
            _that.cancelledAt,
            _that.notes,
            _that.cancellationReason,
            _that.createdBy,
            _that.updatedBy,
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
            int terminalId,
            int registerId,
            int? shiftId,
            int? customerId,
            int cashierId,
            String heldNumber,
            String? title,
            double subtotal,
            double discountAmount,
            double taxAmount,
            double total,
            String? customerName,
            String? customerPhone,
            String status,
            DateTime heldAt,
            DateTime? resumedAt,
            DateTime? cancelledAt,
            String? notes,
            String? cancellationReason,
            int? createdBy,
            int? updatedBy,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSale():
        return $default(
            _that.id,
            _that.terminalId,
            _that.registerId,
            _that.shiftId,
            _that.customerId,
            _that.cashierId,
            _that.heldNumber,
            _that.title,
            _that.subtotal,
            _that.discountAmount,
            _that.taxAmount,
            _that.total,
            _that.customerName,
            _that.customerPhone,
            _that.status,
            _that.heldAt,
            _that.resumedAt,
            _that.cancelledAt,
            _that.notes,
            _that.cancellationReason,
            _that.createdBy,
            _that.updatedBy,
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
            int terminalId,
            int registerId,
            int? shiftId,
            int? customerId,
            int cashierId,
            String heldNumber,
            String? title,
            double subtotal,
            double discountAmount,
            double taxAmount,
            double total,
            String? customerName,
            String? customerPhone,
            String status,
            DateTime heldAt,
            DateTime? resumedAt,
            DateTime? cancelledAt,
            String? notes,
            String? cancellationReason,
            int? createdBy,
            int? updatedBy,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSale() when $default != null:
        return $default(
            _that.id,
            _that.terminalId,
            _that.registerId,
            _that.shiftId,
            _that.customerId,
            _that.cashierId,
            _that.heldNumber,
            _that.title,
            _that.subtotal,
            _that.discountAmount,
            _that.taxAmount,
            _that.total,
            _that.customerName,
            _that.customerPhone,
            _that.status,
            _that.heldAt,
            _that.resumedAt,
            _that.cancelledAt,
            _that.notes,
            _that.cancellationReason,
            _that.createdBy,
            _that.updatedBy,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PosHeldSale implements PosHeldSale {
  const _PosHeldSale(
      {required this.id,
      required this.terminalId,
      required this.registerId,
      this.shiftId,
      this.customerId,
      required this.cashierId,
      required this.heldNumber,
      this.title,
      required this.subtotal,
      required this.discountAmount,
      required this.taxAmount,
      required this.total,
      this.customerName,
      this.customerPhone,
      required this.status,
      required this.heldAt,
      this.resumedAt,
      this.cancelledAt,
      this.notes,
      this.cancellationReason,
      this.createdBy,
      this.updatedBy,
      required this.createdAt,
      this.updatedAt});

  @override
  final int id;
  @override
  final int terminalId;
  @override
  final int registerId;
  @override
  final int? shiftId;
  @override
  final int? customerId;
  @override
  final int cashierId;
  @override
  final String heldNumber;
  @override
  final String? title;
  @override
  final double subtotal;
  @override
  final double discountAmount;
  @override
  final double taxAmount;
  @override
  final double total;
  @override
  final String? customerName;
  @override
  final String? customerPhone;
  @override
  final String status;
  @override
  final DateTime heldAt;
  @override
  final DateTime? resumedAt;
  @override
  final DateTime? cancelledAt;
  @override
  final String? notes;
  @override
  final String? cancellationReason;
  @override
  final int? createdBy;
  @override
  final int? updatedBy;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of PosHeldSale
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PosHeldSaleCopyWith<_PosHeldSale> get copyWith =>
      __$PosHeldSaleCopyWithImpl<_PosHeldSale>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PosHeldSale &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId) &&
            (identical(other.heldNumber, heldNumber) ||
                other.heldNumber == heldNumber) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.customerPhone, customerPhone) ||
                other.customerPhone == customerPhone) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.heldAt, heldAt) || other.heldAt == heldAt) &&
            (identical(other.resumedAt, resumedAt) ||
                other.resumedAt == resumedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.cancellationReason, cancellationReason) ||
                other.cancellationReason == cancellationReason) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        terminalId,
        registerId,
        shiftId,
        customerId,
        cashierId,
        heldNumber,
        title,
        subtotal,
        discountAmount,
        taxAmount,
        total,
        customerName,
        customerPhone,
        status,
        heldAt,
        resumedAt,
        cancelledAt,
        notes,
        cancellationReason,
        createdBy,
        updatedBy,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'PosHeldSale(id: $id, terminalId: $terminalId, registerId: $registerId, shiftId: $shiftId, customerId: $customerId, cashierId: $cashierId, heldNumber: $heldNumber, title: $title, subtotal: $subtotal, discountAmount: $discountAmount, taxAmount: $taxAmount, total: $total, customerName: $customerName, customerPhone: $customerPhone, status: $status, heldAt: $heldAt, resumedAt: $resumedAt, cancelledAt: $cancelledAt, notes: $notes, cancellationReason: $cancellationReason, createdBy: $createdBy, updatedBy: $updatedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$PosHeldSaleCopyWith<$Res>
    implements $PosHeldSaleCopyWith<$Res> {
  factory _$PosHeldSaleCopyWith(
          _PosHeldSale value, $Res Function(_PosHeldSale) _then) =
      __$PosHeldSaleCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int terminalId,
      int registerId,
      int? shiftId,
      int? customerId,
      int cashierId,
      String heldNumber,
      String? title,
      double subtotal,
      double discountAmount,
      double taxAmount,
      double total,
      String? customerName,
      String? customerPhone,
      String status,
      DateTime heldAt,
      DateTime? resumedAt,
      DateTime? cancelledAt,
      String? notes,
      String? cancellationReason,
      int? createdBy,
      int? updatedBy,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$PosHeldSaleCopyWithImpl<$Res> implements _$PosHeldSaleCopyWith<$Res> {
  __$PosHeldSaleCopyWithImpl(this._self, this._then);

  final _PosHeldSale _self;
  final $Res Function(_PosHeldSale) _then;

  /// Create a copy of PosHeldSale
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? terminalId = null,
    Object? registerId = null,
    Object? shiftId = freezed,
    Object? customerId = freezed,
    Object? cashierId = null,
    Object? heldNumber = null,
    Object? title = freezed,
    Object? subtotal = null,
    Object? discountAmount = null,
    Object? taxAmount = null,
    Object? total = null,
    Object? customerName = freezed,
    Object? customerPhone = freezed,
    Object? status = null,
    Object? heldAt = null,
    Object? resumedAt = freezed,
    Object? cancelledAt = freezed,
    Object? notes = freezed,
    Object? cancellationReason = freezed,
    Object? createdBy = freezed,
    Object? updatedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_PosHeldSale(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
      registerId: null == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int,
      shiftId: freezed == shiftId
          ? _self.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int?,
      customerId: freezed == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      cashierId: null == cashierId
          ? _self.cashierId
          : cashierId // ignore: cast_nullable_to_non_nullable
              as int,
      heldNumber: null == heldNumber
          ? _self.heldNumber
          : heldNumber // ignore: cast_nullable_to_non_nullable
              as String,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      subtotal: null == subtotal
          ? _self.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _self.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _self.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      customerName: freezed == customerName
          ? _self.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String?,
      customerPhone: freezed == customerPhone
          ? _self.customerPhone
          : customerPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      heldAt: null == heldAt
          ? _self.heldAt
          : heldAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      resumedAt: freezed == resumedAt
          ? _self.resumedAt
          : resumedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancelledAt: freezed == cancelledAt
          ? _self.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      cancellationReason: freezed == cancellationReason
          ? _self.cancellationReason
          : cancellationReason // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedBy: freezed == updatedBy
          ? _self.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as int?,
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
