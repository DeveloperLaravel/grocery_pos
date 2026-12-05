// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_payment_allocations_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerPaymentAllocationsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CustomerPaymentAllocationsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CustomerPaymentAllocationsEvent()';
  }
}

/// @nodoc
class $CustomerPaymentAllocationsEventCopyWith<$Res> {
  $CustomerPaymentAllocationsEventCopyWith(CustomerPaymentAllocationsEvent _,
      $Res Function(CustomerPaymentAllocationsEvent) __);
}

/// Adds pattern-matching-related methods to [CustomerPaymentAllocationsEvent].
extension CustomerPaymentAllocationsEventPatterns
    on CustomerPaymentAllocationsEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AllocateCustomerPaymentEvent value)? allocate,
    TResult Function(LoadAllocationsByPaymentEvent value)? loadByPayment,
    TResult Function(LoadAllocationsBySaleEvent value)? loadBySale,
    TResult Function(WatchAllocationsByPaymentEvent value)? watchByPayment,
    TResult Function(DeleteCustomerPaymentAllocationEvent value)?
        deleteAllocation,
    TResult Function(ClearCustomerPaymentAllocationMessages value)?
        clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AllocateCustomerPaymentEvent() when allocate != null:
        return allocate(_that);
      case LoadAllocationsByPaymentEvent() when loadByPayment != null:
        return loadByPayment(_that);
      case LoadAllocationsBySaleEvent() when loadBySale != null:
        return loadBySale(_that);
      case WatchAllocationsByPaymentEvent() when watchByPayment != null:
        return watchByPayment(_that);
      case DeleteCustomerPaymentAllocationEvent() when deleteAllocation != null:
        return deleteAllocation(_that);
      case ClearCustomerPaymentAllocationMessages() when clearMessages != null:
        return clearMessages(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(AllocateCustomerPaymentEvent value) allocate,
    required TResult Function(LoadAllocationsByPaymentEvent value)
        loadByPayment,
    required TResult Function(LoadAllocationsBySaleEvent value) loadBySale,
    required TResult Function(WatchAllocationsByPaymentEvent value)
        watchByPayment,
    required TResult Function(DeleteCustomerPaymentAllocationEvent value)
        deleteAllocation,
    required TResult Function(ClearCustomerPaymentAllocationMessages value)
        clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case AllocateCustomerPaymentEvent():
        return allocate(_that);
      case LoadAllocationsByPaymentEvent():
        return loadByPayment(_that);
      case LoadAllocationsBySaleEvent():
        return loadBySale(_that);
      case WatchAllocationsByPaymentEvent():
        return watchByPayment(_that);
      case DeleteCustomerPaymentAllocationEvent():
        return deleteAllocation(_that);
      case ClearCustomerPaymentAllocationMessages():
        return clearMessages(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AllocateCustomerPaymentEvent value)? allocate,
    TResult? Function(LoadAllocationsByPaymentEvent value)? loadByPayment,
    TResult? Function(LoadAllocationsBySaleEvent value)? loadBySale,
    TResult? Function(WatchAllocationsByPaymentEvent value)? watchByPayment,
    TResult? Function(DeleteCustomerPaymentAllocationEvent value)?
        deleteAllocation,
    TResult? Function(ClearCustomerPaymentAllocationMessages value)?
        clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case AllocateCustomerPaymentEvent() when allocate != null:
        return allocate(_that);
      case LoadAllocationsByPaymentEvent() when loadByPayment != null:
        return loadByPayment(_that);
      case LoadAllocationsBySaleEvent() when loadBySale != null:
        return loadBySale(_that);
      case WatchAllocationsByPaymentEvent() when watchByPayment != null:
        return watchByPayment(_that);
      case DeleteCustomerPaymentAllocationEvent() when deleteAllocation != null:
        return deleteAllocation(_that);
      case ClearCustomerPaymentAllocationMessages() when clearMessages != null:
        return clearMessages(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int customerPaymentId, int saleId, double amount)?
        allocate,
    TResult Function(int paymentId)? loadByPayment,
    TResult Function(int saleId)? loadBySale,
    TResult Function(int paymentId)? watchByPayment,
    TResult Function(int allocationId)? deleteAllocation,
    TResult Function()? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AllocateCustomerPaymentEvent() when allocate != null:
        return allocate(_that.customerPaymentId, _that.saleId, _that.amount);
      case LoadAllocationsByPaymentEvent() when loadByPayment != null:
        return loadByPayment(_that.paymentId);
      case LoadAllocationsBySaleEvent() when loadBySale != null:
        return loadBySale(_that.saleId);
      case WatchAllocationsByPaymentEvent() when watchByPayment != null:
        return watchByPayment(_that.paymentId);
      case DeleteCustomerPaymentAllocationEvent() when deleteAllocation != null:
        return deleteAllocation(_that.allocationId);
      case ClearCustomerPaymentAllocationMessages() when clearMessages != null:
        return clearMessages();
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
  TResult when<TResult extends Object?>({
    required TResult Function(int customerPaymentId, int saleId, double amount)
        allocate,
    required TResult Function(int paymentId) loadByPayment,
    required TResult Function(int saleId) loadBySale,
    required TResult Function(int paymentId) watchByPayment,
    required TResult Function(int allocationId) deleteAllocation,
    required TResult Function() clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case AllocateCustomerPaymentEvent():
        return allocate(_that.customerPaymentId, _that.saleId, _that.amount);
      case LoadAllocationsByPaymentEvent():
        return loadByPayment(_that.paymentId);
      case LoadAllocationsBySaleEvent():
        return loadBySale(_that.saleId);
      case WatchAllocationsByPaymentEvent():
        return watchByPayment(_that.paymentId);
      case DeleteCustomerPaymentAllocationEvent():
        return deleteAllocation(_that.allocationId);
      case ClearCustomerPaymentAllocationMessages():
        return clearMessages();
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int customerPaymentId, int saleId, double amount)?
        allocate,
    TResult? Function(int paymentId)? loadByPayment,
    TResult? Function(int saleId)? loadBySale,
    TResult? Function(int paymentId)? watchByPayment,
    TResult? Function(int allocationId)? deleteAllocation,
    TResult? Function()? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case AllocateCustomerPaymentEvent() when allocate != null:
        return allocate(_that.customerPaymentId, _that.saleId, _that.amount);
      case LoadAllocationsByPaymentEvent() when loadByPayment != null:
        return loadByPayment(_that.paymentId);
      case LoadAllocationsBySaleEvent() when loadBySale != null:
        return loadBySale(_that.saleId);
      case WatchAllocationsByPaymentEvent() when watchByPayment != null:
        return watchByPayment(_that.paymentId);
      case DeleteCustomerPaymentAllocationEvent() when deleteAllocation != null:
        return deleteAllocation(_that.allocationId);
      case ClearCustomerPaymentAllocationMessages() when clearMessages != null:
        return clearMessages();
      case _:
        return null;
    }
  }
}

/// @nodoc

class AllocateCustomerPaymentEvent implements CustomerPaymentAllocationsEvent {
  const AllocateCustomerPaymentEvent(
      {required this.customerPaymentId,
      required this.saleId,
      required this.amount});

  final int customerPaymentId;
  final int saleId;
  final double amount;

  /// Create a copy of CustomerPaymentAllocationsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AllocateCustomerPaymentEventCopyWith<AllocateCustomerPaymentEvent>
      get copyWith => _$AllocateCustomerPaymentEventCopyWithImpl<
          AllocateCustomerPaymentEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AllocateCustomerPaymentEvent &&
            (identical(other.customerPaymentId, customerPaymentId) ||
                other.customerPaymentId == customerPaymentId) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, customerPaymentId, saleId, amount);

  @override
  String toString() {
    return 'CustomerPaymentAllocationsEvent.allocate(customerPaymentId: $customerPaymentId, saleId: $saleId, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class $AllocateCustomerPaymentEventCopyWith<$Res>
    implements $CustomerPaymentAllocationsEventCopyWith<$Res> {
  factory $AllocateCustomerPaymentEventCopyWith(
          AllocateCustomerPaymentEvent value,
          $Res Function(AllocateCustomerPaymentEvent) _then) =
      _$AllocateCustomerPaymentEventCopyWithImpl;
  @useResult
  $Res call({int customerPaymentId, int saleId, double amount});
}

/// @nodoc
class _$AllocateCustomerPaymentEventCopyWithImpl<$Res>
    implements $AllocateCustomerPaymentEventCopyWith<$Res> {
  _$AllocateCustomerPaymentEventCopyWithImpl(this._self, this._then);

  final AllocateCustomerPaymentEvent _self;
  final $Res Function(AllocateCustomerPaymentEvent) _then;

  /// Create a copy of CustomerPaymentAllocationsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? customerPaymentId = null,
    Object? saleId = null,
    Object? amount = null,
  }) {
    return _then(AllocateCustomerPaymentEvent(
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
    ));
  }
}

/// @nodoc

class LoadAllocationsByPaymentEvent implements CustomerPaymentAllocationsEvent {
  const LoadAllocationsByPaymentEvent({required this.paymentId});

  final int paymentId;

  /// Create a copy of CustomerPaymentAllocationsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadAllocationsByPaymentEventCopyWith<LoadAllocationsByPaymentEvent>
      get copyWith => _$LoadAllocationsByPaymentEventCopyWithImpl<
          LoadAllocationsByPaymentEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadAllocationsByPaymentEvent &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, paymentId);

  @override
  String toString() {
    return 'CustomerPaymentAllocationsEvent.loadByPayment(paymentId: $paymentId)';
  }
}

/// @nodoc
abstract mixin class $LoadAllocationsByPaymentEventCopyWith<$Res>
    implements $CustomerPaymentAllocationsEventCopyWith<$Res> {
  factory $LoadAllocationsByPaymentEventCopyWith(
          LoadAllocationsByPaymentEvent value,
          $Res Function(LoadAllocationsByPaymentEvent) _then) =
      _$LoadAllocationsByPaymentEventCopyWithImpl;
  @useResult
  $Res call({int paymentId});
}

/// @nodoc
class _$LoadAllocationsByPaymentEventCopyWithImpl<$Res>
    implements $LoadAllocationsByPaymentEventCopyWith<$Res> {
  _$LoadAllocationsByPaymentEventCopyWithImpl(this._self, this._then);

  final LoadAllocationsByPaymentEvent _self;
  final $Res Function(LoadAllocationsByPaymentEvent) _then;

  /// Create a copy of CustomerPaymentAllocationsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentId = null,
  }) {
    return _then(LoadAllocationsByPaymentEvent(
      paymentId: null == paymentId
          ? _self.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadAllocationsBySaleEvent implements CustomerPaymentAllocationsEvent {
  const LoadAllocationsBySaleEvent({required this.saleId});

  final int saleId;

  /// Create a copy of CustomerPaymentAllocationsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadAllocationsBySaleEventCopyWith<LoadAllocationsBySaleEvent>
      get copyWith =>
          _$LoadAllocationsBySaleEventCopyWithImpl<LoadAllocationsBySaleEvent>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadAllocationsBySaleEvent &&
            (identical(other.saleId, saleId) || other.saleId == saleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, saleId);

  @override
  String toString() {
    return 'CustomerPaymentAllocationsEvent.loadBySale(saleId: $saleId)';
  }
}

/// @nodoc
abstract mixin class $LoadAllocationsBySaleEventCopyWith<$Res>
    implements $CustomerPaymentAllocationsEventCopyWith<$Res> {
  factory $LoadAllocationsBySaleEventCopyWith(LoadAllocationsBySaleEvent value,
          $Res Function(LoadAllocationsBySaleEvent) _then) =
      _$LoadAllocationsBySaleEventCopyWithImpl;
  @useResult
  $Res call({int saleId});
}

/// @nodoc
class _$LoadAllocationsBySaleEventCopyWithImpl<$Res>
    implements $LoadAllocationsBySaleEventCopyWith<$Res> {
  _$LoadAllocationsBySaleEventCopyWithImpl(this._self, this._then);

  final LoadAllocationsBySaleEvent _self;
  final $Res Function(LoadAllocationsBySaleEvent) _then;

  /// Create a copy of CustomerPaymentAllocationsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleId = null,
  }) {
    return _then(LoadAllocationsBySaleEvent(
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchAllocationsByPaymentEvent
    implements CustomerPaymentAllocationsEvent {
  const WatchAllocationsByPaymentEvent({required this.paymentId});

  final int paymentId;

  /// Create a copy of CustomerPaymentAllocationsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchAllocationsByPaymentEventCopyWith<WatchAllocationsByPaymentEvent>
      get copyWith => _$WatchAllocationsByPaymentEventCopyWithImpl<
          WatchAllocationsByPaymentEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchAllocationsByPaymentEvent &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, paymentId);

  @override
  String toString() {
    return 'CustomerPaymentAllocationsEvent.watchByPayment(paymentId: $paymentId)';
  }
}

/// @nodoc
abstract mixin class $WatchAllocationsByPaymentEventCopyWith<$Res>
    implements $CustomerPaymentAllocationsEventCopyWith<$Res> {
  factory $WatchAllocationsByPaymentEventCopyWith(
          WatchAllocationsByPaymentEvent value,
          $Res Function(WatchAllocationsByPaymentEvent) _then) =
      _$WatchAllocationsByPaymentEventCopyWithImpl;
  @useResult
  $Res call({int paymentId});
}

/// @nodoc
class _$WatchAllocationsByPaymentEventCopyWithImpl<$Res>
    implements $WatchAllocationsByPaymentEventCopyWith<$Res> {
  _$WatchAllocationsByPaymentEventCopyWithImpl(this._self, this._then);

  final WatchAllocationsByPaymentEvent _self;
  final $Res Function(WatchAllocationsByPaymentEvent) _then;

  /// Create a copy of CustomerPaymentAllocationsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentId = null,
  }) {
    return _then(WatchAllocationsByPaymentEvent(
      paymentId: null == paymentId
          ? _self.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeleteCustomerPaymentAllocationEvent
    implements CustomerPaymentAllocationsEvent {
  const DeleteCustomerPaymentAllocationEvent({required this.allocationId});

  final int allocationId;

  /// Create a copy of CustomerPaymentAllocationsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteCustomerPaymentAllocationEventCopyWith<
          DeleteCustomerPaymentAllocationEvent>
      get copyWith => _$DeleteCustomerPaymentAllocationEventCopyWithImpl<
          DeleteCustomerPaymentAllocationEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteCustomerPaymentAllocationEvent &&
            (identical(other.allocationId, allocationId) ||
                other.allocationId == allocationId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, allocationId);

  @override
  String toString() {
    return 'CustomerPaymentAllocationsEvent.deleteAllocation(allocationId: $allocationId)';
  }
}

/// @nodoc
abstract mixin class $DeleteCustomerPaymentAllocationEventCopyWith<$Res>
    implements $CustomerPaymentAllocationsEventCopyWith<$Res> {
  factory $DeleteCustomerPaymentAllocationEventCopyWith(
          DeleteCustomerPaymentAllocationEvent value,
          $Res Function(DeleteCustomerPaymentAllocationEvent) _then) =
      _$DeleteCustomerPaymentAllocationEventCopyWithImpl;
  @useResult
  $Res call({int allocationId});
}

/// @nodoc
class _$DeleteCustomerPaymentAllocationEventCopyWithImpl<$Res>
    implements $DeleteCustomerPaymentAllocationEventCopyWith<$Res> {
  _$DeleteCustomerPaymentAllocationEventCopyWithImpl(this._self, this._then);

  final DeleteCustomerPaymentAllocationEvent _self;
  final $Res Function(DeleteCustomerPaymentAllocationEvent) _then;

  /// Create a copy of CustomerPaymentAllocationsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? allocationId = null,
  }) {
    return _then(DeleteCustomerPaymentAllocationEvent(
      allocationId: null == allocationId
          ? _self.allocationId
          : allocationId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ClearCustomerPaymentAllocationMessages
    implements CustomerPaymentAllocationsEvent {
  const ClearCustomerPaymentAllocationMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClearCustomerPaymentAllocationMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CustomerPaymentAllocationsEvent.clearMessages()';
  }
}

// dart format on
