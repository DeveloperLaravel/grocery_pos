// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_payment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerPaymentModel {
  int get id;
  int get customerId;
  int get paymentMethodId;
  double get amount;
  String? get referenceNumber;
  String? get transactionReference;
  DateTime get paymentDate;
  String get status;
  String? get notes;
  DateTime get createdAt;
  DateTime get updatedAt;

  /// Create a copy of CustomerPaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CustomerPaymentModelCopyWith<CustomerPaymentModel> get copyWith =>
      _$CustomerPaymentModelCopyWithImpl<CustomerPaymentModel>(
          this as CustomerPaymentModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CustomerPaymentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.paymentMethodId, paymentMethodId) ||
                other.paymentMethodId == paymentMethodId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.referenceNumber, referenceNumber) ||
                other.referenceNumber == referenceNumber) &&
            (identical(other.transactionReference, transactionReference) ||
                other.transactionReference == transactionReference) &&
            (identical(other.paymentDate, paymentDate) ||
                other.paymentDate == paymentDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      customerId,
      paymentMethodId,
      amount,
      referenceNumber,
      transactionReference,
      paymentDate,
      status,
      notes,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'CustomerPaymentModel(id: $id, customerId: $customerId, paymentMethodId: $paymentMethodId, amount: $amount, referenceNumber: $referenceNumber, transactionReference: $transactionReference, paymentDate: $paymentDate, status: $status, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $CustomerPaymentModelCopyWith<$Res> {
  factory $CustomerPaymentModelCopyWith(CustomerPaymentModel value,
          $Res Function(CustomerPaymentModel) _then) =
      _$CustomerPaymentModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int customerId,
      int paymentMethodId,
      double amount,
      String? referenceNumber,
      String? transactionReference,
      DateTime paymentDate,
      String status,
      String? notes,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$CustomerPaymentModelCopyWithImpl<$Res>
    implements $CustomerPaymentModelCopyWith<$Res> {
  _$CustomerPaymentModelCopyWithImpl(this._self, this._then);

  final CustomerPaymentModel _self;
  final $Res Function(CustomerPaymentModel) _then;

  /// Create a copy of CustomerPaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? paymentMethodId = null,
    Object? amount = null,
    Object? referenceNumber = freezed,
    Object? transactionReference = freezed,
    Object? paymentDate = null,
    Object? status = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      paymentMethodId: null == paymentMethodId
          ? _self.paymentMethodId
          : paymentMethodId // ignore: cast_nullable_to_non_nullable
              as int,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      referenceNumber: freezed == referenceNumber
          ? _self.referenceNumber
          : referenceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionReference: freezed == transactionReference
          ? _self.transactionReference
          : transactionReference // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentDate: null == paymentDate
          ? _self.paymentDate
          : paymentDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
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

/// Adds pattern-matching-related methods to [CustomerPaymentModel].
extension CustomerPaymentModelPatterns on CustomerPaymentModel {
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
    TResult Function(_CustomerPaymentModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentModel() when $default != null:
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
    TResult Function(_CustomerPaymentModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentModel():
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
    TResult? Function(_CustomerPaymentModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentModel() when $default != null:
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
            int customerId,
            int paymentMethodId,
            double amount,
            String? referenceNumber,
            String? transactionReference,
            DateTime paymentDate,
            String status,
            String? notes,
            DateTime createdAt,
            DateTime updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentModel() when $default != null:
        return $default(
            _that.id,
            _that.customerId,
            _that.paymentMethodId,
            _that.amount,
            _that.referenceNumber,
            _that.transactionReference,
            _that.paymentDate,
            _that.status,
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
            int customerId,
            int paymentMethodId,
            double amount,
            String? referenceNumber,
            String? transactionReference,
            DateTime paymentDate,
            String status,
            String? notes,
            DateTime createdAt,
            DateTime updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentModel():
        return $default(
            _that.id,
            _that.customerId,
            _that.paymentMethodId,
            _that.amount,
            _that.referenceNumber,
            _that.transactionReference,
            _that.paymentDate,
            _that.status,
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
            int customerId,
            int paymentMethodId,
            double amount,
            String? referenceNumber,
            String? transactionReference,
            DateTime paymentDate,
            String status,
            String? notes,
            DateTime createdAt,
            DateTime updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentModel() when $default != null:
        return $default(
            _that.id,
            _that.customerId,
            _that.paymentMethodId,
            _that.amount,
            _that.referenceNumber,
            _that.transactionReference,
            _that.paymentDate,
            _that.status,
            _that.notes,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CustomerPaymentModel implements CustomerPaymentModel {
  const _CustomerPaymentModel(
      {required this.id,
      required this.customerId,
      required this.paymentMethodId,
      required this.amount,
      this.referenceNumber,
      this.transactionReference,
      required this.paymentDate,
      this.status = 'posted',
      this.notes,
      required this.createdAt,
      required this.updatedAt});

  @override
  final int id;
  @override
  final int customerId;
  @override
  final int paymentMethodId;
  @override
  final double amount;
  @override
  final String? referenceNumber;
  @override
  final String? transactionReference;
  @override
  final DateTime paymentDate;
  @override
  @JsonKey()
  final String status;
  @override
  final String? notes;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  /// Create a copy of CustomerPaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CustomerPaymentModelCopyWith<_CustomerPaymentModel> get copyWith =>
      __$CustomerPaymentModelCopyWithImpl<_CustomerPaymentModel>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CustomerPaymentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.paymentMethodId, paymentMethodId) ||
                other.paymentMethodId == paymentMethodId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.referenceNumber, referenceNumber) ||
                other.referenceNumber == referenceNumber) &&
            (identical(other.transactionReference, transactionReference) ||
                other.transactionReference == transactionReference) &&
            (identical(other.paymentDate, paymentDate) ||
                other.paymentDate == paymentDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      customerId,
      paymentMethodId,
      amount,
      referenceNumber,
      transactionReference,
      paymentDate,
      status,
      notes,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'CustomerPaymentModel(id: $id, customerId: $customerId, paymentMethodId: $paymentMethodId, amount: $amount, referenceNumber: $referenceNumber, transactionReference: $transactionReference, paymentDate: $paymentDate, status: $status, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$CustomerPaymentModelCopyWith<$Res>
    implements $CustomerPaymentModelCopyWith<$Res> {
  factory _$CustomerPaymentModelCopyWith(_CustomerPaymentModel value,
          $Res Function(_CustomerPaymentModel) _then) =
      __$CustomerPaymentModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int customerId,
      int paymentMethodId,
      double amount,
      String? referenceNumber,
      String? transactionReference,
      DateTime paymentDate,
      String status,
      String? notes,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$CustomerPaymentModelCopyWithImpl<$Res>
    implements _$CustomerPaymentModelCopyWith<$Res> {
  __$CustomerPaymentModelCopyWithImpl(this._self, this._then);

  final _CustomerPaymentModel _self;
  final $Res Function(_CustomerPaymentModel) _then;

  /// Create a copy of CustomerPaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? paymentMethodId = null,
    Object? amount = null,
    Object? referenceNumber = freezed,
    Object? transactionReference = freezed,
    Object? paymentDate = null,
    Object? status = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_CustomerPaymentModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      paymentMethodId: null == paymentMethodId
          ? _self.paymentMethodId
          : paymentMethodId // ignore: cast_nullable_to_non_nullable
              as int,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      referenceNumber: freezed == referenceNumber
          ? _self.referenceNumber
          : referenceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionReference: freezed == transactionReference
          ? _self.transactionReference
          : transactionReference // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentDate: null == paymentDate
          ? _self.paymentDate
          : paymentDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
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
