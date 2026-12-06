// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnEntity {
  int get id;
  String get returnNumber;
  int get saleId;
  int? get customerId;
  String get returnType;
  String get status;
  String? get refundMethod;
  String get refundStatus;
  double get subtotal;
  double get discountAmount;
  double get taxAmount;
  double get totalAmount;
  double get refundedAmount;
  double get remainingRefundAmount;
  String? get reason;
  String? get notes;
  int? get createdBy;
  int? get confirmedBy;
  int? get cancelledBy;
  DateTime? get confirmedAt;
  DateTime? get cancelledAt;
  DateTime? get refundedAt;
  DateTime get createdAt;
  DateTime get updatedAt;

  /// Create a copy of ReturnEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnEntityCopyWith<ReturnEntity> get copyWith =>
      _$ReturnEntityCopyWithImpl<ReturnEntity>(
          this as ReturnEntity, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnEntity &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.returnNumber, returnNumber) ||
                other.returnNumber == returnNumber) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.returnType, returnType) ||
                other.returnType == returnType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.refundMethod, refundMethod) ||
                other.refundMethod == refundMethod) &&
            (identical(other.refundStatus, refundStatus) ||
                other.refundStatus == refundStatus) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.refundedAmount, refundedAmount) ||
                other.refundedAmount == refundedAmount) &&
            (identical(other.remainingRefundAmount, remainingRefundAmount) ||
                other.remainingRefundAmount == remainingRefundAmount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.confirmedBy, confirmedBy) ||
                other.confirmedBy == confirmedBy) &&
            (identical(other.cancelledBy, cancelledBy) ||
                other.cancelledBy == cancelledBy) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.refundedAt, refundedAt) ||
                other.refundedAt == refundedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        returnNumber,
        saleId,
        customerId,
        returnType,
        status,
        refundMethod,
        refundStatus,
        subtotal,
        discountAmount,
        taxAmount,
        totalAmount,
        refundedAmount,
        remainingRefundAmount,
        reason,
        notes,
        createdBy,
        confirmedBy,
        cancelledBy,
        confirmedAt,
        cancelledAt,
        refundedAt,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'ReturnEntity(id: $id, returnNumber: $returnNumber, saleId: $saleId, customerId: $customerId, returnType: $returnType, status: $status, refundMethod: $refundMethod, refundStatus: $refundStatus, subtotal: $subtotal, discountAmount: $discountAmount, taxAmount: $taxAmount, totalAmount: $totalAmount, refundedAmount: $refundedAmount, remainingRefundAmount: $remainingRefundAmount, reason: $reason, notes: $notes, createdBy: $createdBy, confirmedBy: $confirmedBy, cancelledBy: $cancelledBy, confirmedAt: $confirmedAt, cancelledAt: $cancelledAt, refundedAt: $refundedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $ReturnEntityCopyWith<$Res> {
  factory $ReturnEntityCopyWith(
          ReturnEntity value, $Res Function(ReturnEntity) _then) =
      _$ReturnEntityCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String returnNumber,
      int saleId,
      int? customerId,
      String returnType,
      String status,
      String? refundMethod,
      String refundStatus,
      double subtotal,
      double discountAmount,
      double taxAmount,
      double totalAmount,
      double refundedAmount,
      double remainingRefundAmount,
      String? reason,
      String? notes,
      int? createdBy,
      int? confirmedBy,
      int? cancelledBy,
      DateTime? confirmedAt,
      DateTime? cancelledAt,
      DateTime? refundedAt,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$ReturnEntityCopyWithImpl<$Res> implements $ReturnEntityCopyWith<$Res> {
  _$ReturnEntityCopyWithImpl(this._self, this._then);

  final ReturnEntity _self;
  final $Res Function(ReturnEntity) _then;

  /// Create a copy of ReturnEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? returnNumber = null,
    Object? saleId = null,
    Object? customerId = freezed,
    Object? returnType = null,
    Object? status = null,
    Object? refundMethod = freezed,
    Object? refundStatus = null,
    Object? subtotal = null,
    Object? discountAmount = null,
    Object? taxAmount = null,
    Object? totalAmount = null,
    Object? refundedAmount = null,
    Object? remainingRefundAmount = null,
    Object? reason = freezed,
    Object? notes = freezed,
    Object? createdBy = freezed,
    Object? confirmedBy = freezed,
    Object? cancelledBy = freezed,
    Object? confirmedAt = freezed,
    Object? cancelledAt = freezed,
    Object? refundedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      returnNumber: null == returnNumber
          ? _self.returnNumber
          : returnNumber // ignore: cast_nullable_to_non_nullable
              as String,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: freezed == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      returnType: null == returnType
          ? _self.returnType
          : returnType // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      refundMethod: freezed == refundMethod
          ? _self.refundMethod
          : refundMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      refundStatus: null == refundStatus
          ? _self.refundStatus
          : refundStatus // ignore: cast_nullable_to_non_nullable
              as String,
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
      totalAmount: null == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      refundedAmount: null == refundedAmount
          ? _self.refundedAmount
          : refundedAmount // ignore: cast_nullable_to_non_nullable
              as double,
      remainingRefundAmount: null == remainingRefundAmount
          ? _self.remainingRefundAmount
          : remainingRefundAmount // ignore: cast_nullable_to_non_nullable
              as double,
      reason: freezed == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      confirmedBy: freezed == confirmedBy
          ? _self.confirmedBy
          : confirmedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      cancelledBy: freezed == cancelledBy
          ? _self.cancelledBy
          : cancelledBy // ignore: cast_nullable_to_non_nullable
              as int?,
      confirmedAt: freezed == confirmedAt
          ? _self.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancelledAt: freezed == cancelledAt
          ? _self.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      refundedAt: freezed == refundedAt
          ? _self.refundedAt
          : refundedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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

/// Adds pattern-matching-related methods to [ReturnEntity].
extension ReturnEntityPatterns on ReturnEntity {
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
    TResult Function(_ReturnEntity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReturnEntity() when $default != null:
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
    TResult Function(_ReturnEntity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnEntity():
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
    TResult? Function(_ReturnEntity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnEntity() when $default != null:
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
            String returnNumber,
            int saleId,
            int? customerId,
            String returnType,
            String status,
            String? refundMethod,
            String refundStatus,
            double subtotal,
            double discountAmount,
            double taxAmount,
            double totalAmount,
            double refundedAmount,
            double remainingRefundAmount,
            String? reason,
            String? notes,
            int? createdBy,
            int? confirmedBy,
            int? cancelledBy,
            DateTime? confirmedAt,
            DateTime? cancelledAt,
            DateTime? refundedAt,
            DateTime createdAt,
            DateTime updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReturnEntity() when $default != null:
        return $default(
            _that.id,
            _that.returnNumber,
            _that.saleId,
            _that.customerId,
            _that.returnType,
            _that.status,
            _that.refundMethod,
            _that.refundStatus,
            _that.subtotal,
            _that.discountAmount,
            _that.taxAmount,
            _that.totalAmount,
            _that.refundedAmount,
            _that.remainingRefundAmount,
            _that.reason,
            _that.notes,
            _that.createdBy,
            _that.confirmedBy,
            _that.cancelledBy,
            _that.confirmedAt,
            _that.cancelledAt,
            _that.refundedAt,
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
            String returnNumber,
            int saleId,
            int? customerId,
            String returnType,
            String status,
            String? refundMethod,
            String refundStatus,
            double subtotal,
            double discountAmount,
            double taxAmount,
            double totalAmount,
            double refundedAmount,
            double remainingRefundAmount,
            String? reason,
            String? notes,
            int? createdBy,
            int? confirmedBy,
            int? cancelledBy,
            DateTime? confirmedAt,
            DateTime? cancelledAt,
            DateTime? refundedAt,
            DateTime createdAt,
            DateTime updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnEntity():
        return $default(
            _that.id,
            _that.returnNumber,
            _that.saleId,
            _that.customerId,
            _that.returnType,
            _that.status,
            _that.refundMethod,
            _that.refundStatus,
            _that.subtotal,
            _that.discountAmount,
            _that.taxAmount,
            _that.totalAmount,
            _that.refundedAmount,
            _that.remainingRefundAmount,
            _that.reason,
            _that.notes,
            _that.createdBy,
            _that.confirmedBy,
            _that.cancelledBy,
            _that.confirmedAt,
            _that.cancelledAt,
            _that.refundedAt,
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
            String returnNumber,
            int saleId,
            int? customerId,
            String returnType,
            String status,
            String? refundMethod,
            String refundStatus,
            double subtotal,
            double discountAmount,
            double taxAmount,
            double totalAmount,
            double refundedAmount,
            double remainingRefundAmount,
            String? reason,
            String? notes,
            int? createdBy,
            int? confirmedBy,
            int? cancelledBy,
            DateTime? confirmedAt,
            DateTime? cancelledAt,
            DateTime? refundedAt,
            DateTime createdAt,
            DateTime updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnEntity() when $default != null:
        return $default(
            _that.id,
            _that.returnNumber,
            _that.saleId,
            _that.customerId,
            _that.returnType,
            _that.status,
            _that.refundMethod,
            _that.refundStatus,
            _that.subtotal,
            _that.discountAmount,
            _that.taxAmount,
            _that.totalAmount,
            _that.refundedAmount,
            _that.remainingRefundAmount,
            _that.reason,
            _that.notes,
            _that.createdBy,
            _that.confirmedBy,
            _that.cancelledBy,
            _that.confirmedAt,
            _that.cancelledAt,
            _that.refundedAt,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReturnEntity implements ReturnEntity {
  const _ReturnEntity(
      {required this.id,
      required this.returnNumber,
      required this.saleId,
      this.customerId,
      required this.returnType,
      required this.status,
      this.refundMethod,
      required this.refundStatus,
      required this.subtotal,
      required this.discountAmount,
      required this.taxAmount,
      required this.totalAmount,
      required this.refundedAmount,
      required this.remainingRefundAmount,
      this.reason,
      this.notes,
      this.createdBy,
      this.confirmedBy,
      this.cancelledBy,
      this.confirmedAt,
      this.cancelledAt,
      this.refundedAt,
      required this.createdAt,
      required this.updatedAt});

  @override
  final int id;
  @override
  final String returnNumber;
  @override
  final int saleId;
  @override
  final int? customerId;
  @override
  final String returnType;
  @override
  final String status;
  @override
  final String? refundMethod;
  @override
  final String refundStatus;
  @override
  final double subtotal;
  @override
  final double discountAmount;
  @override
  final double taxAmount;
  @override
  final double totalAmount;
  @override
  final double refundedAmount;
  @override
  final double remainingRefundAmount;
  @override
  final String? reason;
  @override
  final String? notes;
  @override
  final int? createdBy;
  @override
  final int? confirmedBy;
  @override
  final int? cancelledBy;
  @override
  final DateTime? confirmedAt;
  @override
  final DateTime? cancelledAt;
  @override
  final DateTime? refundedAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  /// Create a copy of ReturnEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReturnEntityCopyWith<_ReturnEntity> get copyWith =>
      __$ReturnEntityCopyWithImpl<_ReturnEntity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReturnEntity &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.returnNumber, returnNumber) ||
                other.returnNumber == returnNumber) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.returnType, returnType) ||
                other.returnType == returnType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.refundMethod, refundMethod) ||
                other.refundMethod == refundMethod) &&
            (identical(other.refundStatus, refundStatus) ||
                other.refundStatus == refundStatus) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.refundedAmount, refundedAmount) ||
                other.refundedAmount == refundedAmount) &&
            (identical(other.remainingRefundAmount, remainingRefundAmount) ||
                other.remainingRefundAmount == remainingRefundAmount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.confirmedBy, confirmedBy) ||
                other.confirmedBy == confirmedBy) &&
            (identical(other.cancelledBy, cancelledBy) ||
                other.cancelledBy == cancelledBy) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.refundedAt, refundedAt) ||
                other.refundedAt == refundedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        returnNumber,
        saleId,
        customerId,
        returnType,
        status,
        refundMethod,
        refundStatus,
        subtotal,
        discountAmount,
        taxAmount,
        totalAmount,
        refundedAmount,
        remainingRefundAmount,
        reason,
        notes,
        createdBy,
        confirmedBy,
        cancelledBy,
        confirmedAt,
        cancelledAt,
        refundedAt,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'ReturnEntity(id: $id, returnNumber: $returnNumber, saleId: $saleId, customerId: $customerId, returnType: $returnType, status: $status, refundMethod: $refundMethod, refundStatus: $refundStatus, subtotal: $subtotal, discountAmount: $discountAmount, taxAmount: $taxAmount, totalAmount: $totalAmount, refundedAmount: $refundedAmount, remainingRefundAmount: $remainingRefundAmount, reason: $reason, notes: $notes, createdBy: $createdBy, confirmedBy: $confirmedBy, cancelledBy: $cancelledBy, confirmedAt: $confirmedAt, cancelledAt: $cancelledAt, refundedAt: $refundedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$ReturnEntityCopyWith<$Res>
    implements $ReturnEntityCopyWith<$Res> {
  factory _$ReturnEntityCopyWith(
          _ReturnEntity value, $Res Function(_ReturnEntity) _then) =
      __$ReturnEntityCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String returnNumber,
      int saleId,
      int? customerId,
      String returnType,
      String status,
      String? refundMethod,
      String refundStatus,
      double subtotal,
      double discountAmount,
      double taxAmount,
      double totalAmount,
      double refundedAmount,
      double remainingRefundAmount,
      String? reason,
      String? notes,
      int? createdBy,
      int? confirmedBy,
      int? cancelledBy,
      DateTime? confirmedAt,
      DateTime? cancelledAt,
      DateTime? refundedAt,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$ReturnEntityCopyWithImpl<$Res>
    implements _$ReturnEntityCopyWith<$Res> {
  __$ReturnEntityCopyWithImpl(this._self, this._then);

  final _ReturnEntity _self;
  final $Res Function(_ReturnEntity) _then;

  /// Create a copy of ReturnEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? returnNumber = null,
    Object? saleId = null,
    Object? customerId = freezed,
    Object? returnType = null,
    Object? status = null,
    Object? refundMethod = freezed,
    Object? refundStatus = null,
    Object? subtotal = null,
    Object? discountAmount = null,
    Object? taxAmount = null,
    Object? totalAmount = null,
    Object? refundedAmount = null,
    Object? remainingRefundAmount = null,
    Object? reason = freezed,
    Object? notes = freezed,
    Object? createdBy = freezed,
    Object? confirmedBy = freezed,
    Object? cancelledBy = freezed,
    Object? confirmedAt = freezed,
    Object? cancelledAt = freezed,
    Object? refundedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_ReturnEntity(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      returnNumber: null == returnNumber
          ? _self.returnNumber
          : returnNumber // ignore: cast_nullable_to_non_nullable
              as String,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: freezed == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      returnType: null == returnType
          ? _self.returnType
          : returnType // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      refundMethod: freezed == refundMethod
          ? _self.refundMethod
          : refundMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      refundStatus: null == refundStatus
          ? _self.refundStatus
          : refundStatus // ignore: cast_nullable_to_non_nullable
              as String,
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
      totalAmount: null == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      refundedAmount: null == refundedAmount
          ? _self.refundedAmount
          : refundedAmount // ignore: cast_nullable_to_non_nullable
              as double,
      remainingRefundAmount: null == remainingRefundAmount
          ? _self.remainingRefundAmount
          : remainingRefundAmount // ignore: cast_nullable_to_non_nullable
              as double,
      reason: freezed == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      confirmedBy: freezed == confirmedBy
          ? _self.confirmedBy
          : confirmedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      cancelledBy: freezed == cancelledBy
          ? _self.cancelledBy
          : cancelledBy // ignore: cast_nullable_to_non_nullable
              as int?,
      confirmedAt: freezed == confirmedAt
          ? _self.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancelledAt: freezed == cancelledAt
          ? _self.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      refundedAt: freezed == refundedAt
          ? _self.refundedAt
          : refundedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
