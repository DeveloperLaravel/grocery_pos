// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_payment_allocation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerPaymentAllocation {
  int get id;
  int get customerPaymentId;
  int get saleId;
  double get amount;
  DateTime get createdAt;

  /// Create a copy of CustomerPaymentAllocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CustomerPaymentAllocationCopyWith<CustomerPaymentAllocation> get copyWith =>
      _$CustomerPaymentAllocationCopyWithImpl<CustomerPaymentAllocation>(
          this as CustomerPaymentAllocation, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CustomerPaymentAllocation &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerPaymentId, customerPaymentId) ||
                other.customerPaymentId == customerPaymentId) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, customerPaymentId, saleId, amount, createdAt);

  @override
  String toString() {
    return 'CustomerPaymentAllocation(id: $id, customerPaymentId: $customerPaymentId, saleId: $saleId, amount: $amount, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $CustomerPaymentAllocationCopyWith<$Res> {
  factory $CustomerPaymentAllocationCopyWith(CustomerPaymentAllocation value,
          $Res Function(CustomerPaymentAllocation) _then) =
      _$CustomerPaymentAllocationCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int customerPaymentId,
      int saleId,
      double amount,
      DateTime createdAt});
}

/// @nodoc
class _$CustomerPaymentAllocationCopyWithImpl<$Res>
    implements $CustomerPaymentAllocationCopyWith<$Res> {
  _$CustomerPaymentAllocationCopyWithImpl(this._self, this._then);

  final CustomerPaymentAllocation _self;
  final $Res Function(CustomerPaymentAllocation) _then;

  /// Create a copy of CustomerPaymentAllocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerPaymentId = null,
    Object? saleId = null,
    Object? amount = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      customerPaymentId: null == customerPaymentId
          ? _self.customerPaymentId
          : customerPaymentId // ignore: cast_nullable_to_non_nullable
              as int,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [CustomerPaymentAllocation].
extension CustomerPaymentAllocationPatterns on CustomerPaymentAllocation {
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
    TResult Function(_CustomerPaymentAllocation value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocation() when $default != null:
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
    TResult Function(_CustomerPaymentAllocation value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocation():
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
    TResult? Function(_CustomerPaymentAllocation value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocation() when $default != null:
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
    TResult Function(int id, int customerPaymentId, int saleId, double amount,
            DateTime createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocation() when $default != null:
        return $default(_that.id, _that.customerPaymentId, _that.saleId,
            _that.amount, _that.createdAt);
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
    TResult Function(int id, int customerPaymentId, int saleId, double amount,
            DateTime createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocation():
        return $default(_that.id, _that.customerPaymentId, _that.saleId,
            _that.amount, _that.createdAt);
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
    TResult? Function(int id, int customerPaymentId, int saleId, double amount,
            DateTime createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocation() when $default != null:
        return $default(_that.id, _that.customerPaymentId, _that.saleId,
            _that.amount, _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CustomerPaymentAllocation implements CustomerPaymentAllocation {
  const _CustomerPaymentAllocation(
      {required this.id,
      required this.customerPaymentId,
      required this.saleId,
      required this.amount,
      required this.createdAt});

  @override
  final int id;
  @override
  final int customerPaymentId;
  @override
  final int saleId;
  @override
  final double amount;
  @override
  final DateTime createdAt;

  /// Create a copy of CustomerPaymentAllocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CustomerPaymentAllocationCopyWith<_CustomerPaymentAllocation>
      get copyWith =>
          __$CustomerPaymentAllocationCopyWithImpl<_CustomerPaymentAllocation>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CustomerPaymentAllocation &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerPaymentId, customerPaymentId) ||
                other.customerPaymentId == customerPaymentId) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, customerPaymentId, saleId, amount, createdAt);

  @override
  String toString() {
    return 'CustomerPaymentAllocation(id: $id, customerPaymentId: $customerPaymentId, saleId: $saleId, amount: $amount, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$CustomerPaymentAllocationCopyWith<$Res>
    implements $CustomerPaymentAllocationCopyWith<$Res> {
  factory _$CustomerPaymentAllocationCopyWith(_CustomerPaymentAllocation value,
          $Res Function(_CustomerPaymentAllocation) _then) =
      __$CustomerPaymentAllocationCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int customerPaymentId,
      int saleId,
      double amount,
      DateTime createdAt});
}

/// @nodoc
class __$CustomerPaymentAllocationCopyWithImpl<$Res>
    implements _$CustomerPaymentAllocationCopyWith<$Res> {
  __$CustomerPaymentAllocationCopyWithImpl(this._self, this._then);

  final _CustomerPaymentAllocation _self;
  final $Res Function(_CustomerPaymentAllocation) _then;

  /// Create a copy of CustomerPaymentAllocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? customerPaymentId = null,
    Object? saleId = null,
    Object? amount = null,
    Object? createdAt = null,
  }) {
    return _then(_CustomerPaymentAllocation(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      customerPaymentId: null == customerPaymentId
          ? _self.customerPaymentId
          : customerPaymentId // ignore: cast_nullable_to_non_nullable
              as int,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
