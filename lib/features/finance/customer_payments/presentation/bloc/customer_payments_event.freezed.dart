// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_payments_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerPaymentsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CustomerPaymentsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CustomerPaymentsEvent()';
  }
}

/// @nodoc
class $CustomerPaymentsEventCopyWith<$Res> {
  $CustomerPaymentsEventCopyWith(
      CustomerPaymentsEvent _, $Res Function(CustomerPaymentsEvent) __);
}

/// Adds pattern-matching-related methods to [CustomerPaymentsEvent].
extension CustomerPaymentsEventPatterns on CustomerPaymentsEvent {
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
    TResult Function(LoadAllCustomerPayments value)? loadAll,
    TResult Function(LoadCustomerPaymentById value)? loadById,
    TResult Function(LoadCustomerPaymentsByCustomer value)? loadByCustomer,
    TResult Function(WatchCustomerPayments value)? watchByCustomer,
    TResult Function(CustomerPaymentsStreamUpdated value)? streamUpdated,
    TResult Function(CustomerPaymentsWatchFailed value)? watchFailed,
    TResult Function(InsertCustomerPayment value)? insert,
    TResult Function(LoadCustomerTotalPayments value)? loadTotal,
    TResult Function(LoadCustomerPaymentAllocatedAmount value)?
        loadAllocatedAmount,
    TResult Function(LoadCustomerPaymentUnallocatedAmount value)?
        loadUnallocatedAmount,
    TResult Function(VoidCustomerPaymentEvent value)? voidPayment,
    TResult Function(ClearCustomerPaymentMessages value)? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCustomerPayments() when loadAll != null:
        return loadAll(_that);
      case LoadCustomerPaymentById() when loadById != null:
        return loadById(_that);
      case LoadCustomerPaymentsByCustomer() when loadByCustomer != null:
        return loadByCustomer(_that);
      case WatchCustomerPayments() when watchByCustomer != null:
        return watchByCustomer(_that);
      case CustomerPaymentsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that);
      case CustomerPaymentsWatchFailed() when watchFailed != null:
        return watchFailed(_that);
      case InsertCustomerPayment() when insert != null:
        return insert(_that);
      case LoadCustomerTotalPayments() when loadTotal != null:
        return loadTotal(_that);
      case LoadCustomerPaymentAllocatedAmount()
          when loadAllocatedAmount != null:
        return loadAllocatedAmount(_that);
      case LoadCustomerPaymentUnallocatedAmount()
          when loadUnallocatedAmount != null:
        return loadUnallocatedAmount(_that);
      case VoidCustomerPaymentEvent() when voidPayment != null:
        return voidPayment(_that);
      case ClearCustomerPaymentMessages() when clearMessages != null:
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
    required TResult Function(LoadAllCustomerPayments value) loadAll,
    required TResult Function(LoadCustomerPaymentById value) loadById,
    required TResult Function(LoadCustomerPaymentsByCustomer value)
        loadByCustomer,
    required TResult Function(WatchCustomerPayments value) watchByCustomer,
    required TResult Function(CustomerPaymentsStreamUpdated value)
        streamUpdated,
    required TResult Function(CustomerPaymentsWatchFailed value) watchFailed,
    required TResult Function(InsertCustomerPayment value) insert,
    required TResult Function(LoadCustomerTotalPayments value) loadTotal,
    required TResult Function(LoadCustomerPaymentAllocatedAmount value)
        loadAllocatedAmount,
    required TResult Function(LoadCustomerPaymentUnallocatedAmount value)
        loadUnallocatedAmount,
    required TResult Function(VoidCustomerPaymentEvent value) voidPayment,
    required TResult Function(ClearCustomerPaymentMessages value) clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCustomerPayments():
        return loadAll(_that);
      case LoadCustomerPaymentById():
        return loadById(_that);
      case LoadCustomerPaymentsByCustomer():
        return loadByCustomer(_that);
      case WatchCustomerPayments():
        return watchByCustomer(_that);
      case CustomerPaymentsStreamUpdated():
        return streamUpdated(_that);
      case CustomerPaymentsWatchFailed():
        return watchFailed(_that);
      case InsertCustomerPayment():
        return insert(_that);
      case LoadCustomerTotalPayments():
        return loadTotal(_that);
      case LoadCustomerPaymentAllocatedAmount():
        return loadAllocatedAmount(_that);
      case LoadCustomerPaymentUnallocatedAmount():
        return loadUnallocatedAmount(_that);
      case VoidCustomerPaymentEvent():
        return voidPayment(_that);
      case ClearCustomerPaymentMessages():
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
    TResult? Function(LoadAllCustomerPayments value)? loadAll,
    TResult? Function(LoadCustomerPaymentById value)? loadById,
    TResult? Function(LoadCustomerPaymentsByCustomer value)? loadByCustomer,
    TResult? Function(WatchCustomerPayments value)? watchByCustomer,
    TResult? Function(CustomerPaymentsStreamUpdated value)? streamUpdated,
    TResult? Function(CustomerPaymentsWatchFailed value)? watchFailed,
    TResult? Function(InsertCustomerPayment value)? insert,
    TResult? Function(LoadCustomerTotalPayments value)? loadTotal,
    TResult? Function(LoadCustomerPaymentAllocatedAmount value)?
        loadAllocatedAmount,
    TResult? Function(LoadCustomerPaymentUnallocatedAmount value)?
        loadUnallocatedAmount,
    TResult? Function(VoidCustomerPaymentEvent value)? voidPayment,
    TResult? Function(ClearCustomerPaymentMessages value)? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCustomerPayments() when loadAll != null:
        return loadAll(_that);
      case LoadCustomerPaymentById() when loadById != null:
        return loadById(_that);
      case LoadCustomerPaymentsByCustomer() when loadByCustomer != null:
        return loadByCustomer(_that);
      case WatchCustomerPayments() when watchByCustomer != null:
        return watchByCustomer(_that);
      case CustomerPaymentsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that);
      case CustomerPaymentsWatchFailed() when watchFailed != null:
        return watchFailed(_that);
      case InsertCustomerPayment() when insert != null:
        return insert(_that);
      case LoadCustomerTotalPayments() when loadTotal != null:
        return loadTotal(_that);
      case LoadCustomerPaymentAllocatedAmount()
          when loadAllocatedAmount != null:
        return loadAllocatedAmount(_that);
      case LoadCustomerPaymentUnallocatedAmount()
          when loadUnallocatedAmount != null:
        return loadUnallocatedAmount(_that);
      case VoidCustomerPaymentEvent() when voidPayment != null:
        return voidPayment(_that);
      case ClearCustomerPaymentMessages() when clearMessages != null:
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
    TResult Function()? loadAll,
    TResult Function(int paymentId)? loadById,
    TResult Function(int customerId)? loadByCustomer,
    TResult Function(int customerId)? watchByCustomer,
    TResult Function(int customerId, List<CustomerPayment> payments)?
        streamUpdated,
    TResult Function(String message)? watchFailed,
    TResult Function(
            int customerId,
            int paymentMethodId,
            double amount,
            String? referenceNumber,
            String? transactionReference,
            DateTime? paymentDate,
            String? notes)?
        insert,
    TResult Function(int customerId)? loadTotal,
    TResult Function(int paymentId)? loadAllocatedAmount,
    TResult Function(int paymentId)? loadUnallocatedAmount,
    TResult Function(int paymentId)? voidPayment,
    TResult Function()? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCustomerPayments() when loadAll != null:
        return loadAll();
      case LoadCustomerPaymentById() when loadById != null:
        return loadById(_that.paymentId);
      case LoadCustomerPaymentsByCustomer() when loadByCustomer != null:
        return loadByCustomer(_that.customerId);
      case WatchCustomerPayments() when watchByCustomer != null:
        return watchByCustomer(_that.customerId);
      case CustomerPaymentsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that.customerId, _that.payments);
      case CustomerPaymentsWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case InsertCustomerPayment() when insert != null:
        return insert(
            _that.customerId,
            _that.paymentMethodId,
            _that.amount,
            _that.referenceNumber,
            _that.transactionReference,
            _that.paymentDate,
            _that.notes);
      case LoadCustomerTotalPayments() when loadTotal != null:
        return loadTotal(_that.customerId);
      case LoadCustomerPaymentAllocatedAmount()
          when loadAllocatedAmount != null:
        return loadAllocatedAmount(_that.paymentId);
      case LoadCustomerPaymentUnallocatedAmount()
          when loadUnallocatedAmount != null:
        return loadUnallocatedAmount(_that.paymentId);
      case VoidCustomerPaymentEvent() when voidPayment != null:
        return voidPayment(_that.paymentId);
      case ClearCustomerPaymentMessages() when clearMessages != null:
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
    required TResult Function() loadAll,
    required TResult Function(int paymentId) loadById,
    required TResult Function(int customerId) loadByCustomer,
    required TResult Function(int customerId) watchByCustomer,
    required TResult Function(int customerId, List<CustomerPayment> payments)
        streamUpdated,
    required TResult Function(String message) watchFailed,
    required TResult Function(
            int customerId,
            int paymentMethodId,
            double amount,
            String? referenceNumber,
            String? transactionReference,
            DateTime? paymentDate,
            String? notes)
        insert,
    required TResult Function(int customerId) loadTotal,
    required TResult Function(int paymentId) loadAllocatedAmount,
    required TResult Function(int paymentId) loadUnallocatedAmount,
    required TResult Function(int paymentId) voidPayment,
    required TResult Function() clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCustomerPayments():
        return loadAll();
      case LoadCustomerPaymentById():
        return loadById(_that.paymentId);
      case LoadCustomerPaymentsByCustomer():
        return loadByCustomer(_that.customerId);
      case WatchCustomerPayments():
        return watchByCustomer(_that.customerId);
      case CustomerPaymentsStreamUpdated():
        return streamUpdated(_that.customerId, _that.payments);
      case CustomerPaymentsWatchFailed():
        return watchFailed(_that.message);
      case InsertCustomerPayment():
        return insert(
            _that.customerId,
            _that.paymentMethodId,
            _that.amount,
            _that.referenceNumber,
            _that.transactionReference,
            _that.paymentDate,
            _that.notes);
      case LoadCustomerTotalPayments():
        return loadTotal(_that.customerId);
      case LoadCustomerPaymentAllocatedAmount():
        return loadAllocatedAmount(_that.paymentId);
      case LoadCustomerPaymentUnallocatedAmount():
        return loadUnallocatedAmount(_that.paymentId);
      case VoidCustomerPaymentEvent():
        return voidPayment(_that.paymentId);
      case ClearCustomerPaymentMessages():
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
    TResult? Function()? loadAll,
    TResult? Function(int paymentId)? loadById,
    TResult? Function(int customerId)? loadByCustomer,
    TResult? Function(int customerId)? watchByCustomer,
    TResult? Function(int customerId, List<CustomerPayment> payments)?
        streamUpdated,
    TResult? Function(String message)? watchFailed,
    TResult? Function(
            int customerId,
            int paymentMethodId,
            double amount,
            String? referenceNumber,
            String? transactionReference,
            DateTime? paymentDate,
            String? notes)?
        insert,
    TResult? Function(int customerId)? loadTotal,
    TResult? Function(int paymentId)? loadAllocatedAmount,
    TResult? Function(int paymentId)? loadUnallocatedAmount,
    TResult? Function(int paymentId)? voidPayment,
    TResult? Function()? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCustomerPayments() when loadAll != null:
        return loadAll();
      case LoadCustomerPaymentById() when loadById != null:
        return loadById(_that.paymentId);
      case LoadCustomerPaymentsByCustomer() when loadByCustomer != null:
        return loadByCustomer(_that.customerId);
      case WatchCustomerPayments() when watchByCustomer != null:
        return watchByCustomer(_that.customerId);
      case CustomerPaymentsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that.customerId, _that.payments);
      case CustomerPaymentsWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case InsertCustomerPayment() when insert != null:
        return insert(
            _that.customerId,
            _that.paymentMethodId,
            _that.amount,
            _that.referenceNumber,
            _that.transactionReference,
            _that.paymentDate,
            _that.notes);
      case LoadCustomerTotalPayments() when loadTotal != null:
        return loadTotal(_that.customerId);
      case LoadCustomerPaymentAllocatedAmount()
          when loadAllocatedAmount != null:
        return loadAllocatedAmount(_that.paymentId);
      case LoadCustomerPaymentUnallocatedAmount()
          when loadUnallocatedAmount != null:
        return loadUnallocatedAmount(_that.paymentId);
      case VoidCustomerPaymentEvent() when voidPayment != null:
        return voidPayment(_that.paymentId);
      case ClearCustomerPaymentMessages() when clearMessages != null:
        return clearMessages();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllCustomerPayments implements CustomerPaymentsEvent {
  const LoadAllCustomerPayments();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAllCustomerPayments);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CustomerPaymentsEvent.loadAll()';
  }
}

/// @nodoc

class LoadCustomerPaymentById implements CustomerPaymentsEvent {
  const LoadCustomerPaymentById({required this.paymentId});

  final int paymentId;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCustomerPaymentByIdCopyWith<LoadCustomerPaymentById> get copyWith =>
      _$LoadCustomerPaymentByIdCopyWithImpl<LoadCustomerPaymentById>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCustomerPaymentById &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, paymentId);

  @override
  String toString() {
    return 'CustomerPaymentsEvent.loadById(paymentId: $paymentId)';
  }
}

/// @nodoc
abstract mixin class $LoadCustomerPaymentByIdCopyWith<$Res>
    implements $CustomerPaymentsEventCopyWith<$Res> {
  factory $LoadCustomerPaymentByIdCopyWith(LoadCustomerPaymentById value,
          $Res Function(LoadCustomerPaymentById) _then) =
      _$LoadCustomerPaymentByIdCopyWithImpl;
  @useResult
  $Res call({int paymentId});
}

/// @nodoc
class _$LoadCustomerPaymentByIdCopyWithImpl<$Res>
    implements $LoadCustomerPaymentByIdCopyWith<$Res> {
  _$LoadCustomerPaymentByIdCopyWithImpl(this._self, this._then);

  final LoadCustomerPaymentById _self;
  final $Res Function(LoadCustomerPaymentById) _then;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentId = null,
  }) {
    return _then(LoadCustomerPaymentById(
      paymentId: null == paymentId
          ? _self.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadCustomerPaymentsByCustomer implements CustomerPaymentsEvent {
  const LoadCustomerPaymentsByCustomer({required this.customerId});

  final int customerId;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCustomerPaymentsByCustomerCopyWith<LoadCustomerPaymentsByCustomer>
      get copyWith => _$LoadCustomerPaymentsByCustomerCopyWithImpl<
          LoadCustomerPaymentsByCustomer>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCustomerPaymentsByCustomer &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, customerId);

  @override
  String toString() {
    return 'CustomerPaymentsEvent.loadByCustomer(customerId: $customerId)';
  }
}

/// @nodoc
abstract mixin class $LoadCustomerPaymentsByCustomerCopyWith<$Res>
    implements $CustomerPaymentsEventCopyWith<$Res> {
  factory $LoadCustomerPaymentsByCustomerCopyWith(
          LoadCustomerPaymentsByCustomer value,
          $Res Function(LoadCustomerPaymentsByCustomer) _then) =
      _$LoadCustomerPaymentsByCustomerCopyWithImpl;
  @useResult
  $Res call({int customerId});
}

/// @nodoc
class _$LoadCustomerPaymentsByCustomerCopyWithImpl<$Res>
    implements $LoadCustomerPaymentsByCustomerCopyWith<$Res> {
  _$LoadCustomerPaymentsByCustomerCopyWithImpl(this._self, this._then);

  final LoadCustomerPaymentsByCustomer _self;
  final $Res Function(LoadCustomerPaymentsByCustomer) _then;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? customerId = null,
  }) {
    return _then(LoadCustomerPaymentsByCustomer(
      customerId: null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchCustomerPayments implements CustomerPaymentsEvent {
  const WatchCustomerPayments({required this.customerId});

  final int customerId;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchCustomerPaymentsCopyWith<WatchCustomerPayments> get copyWith =>
      _$WatchCustomerPaymentsCopyWithImpl<WatchCustomerPayments>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchCustomerPayments &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, customerId);

  @override
  String toString() {
    return 'CustomerPaymentsEvent.watchByCustomer(customerId: $customerId)';
  }
}

/// @nodoc
abstract mixin class $WatchCustomerPaymentsCopyWith<$Res>
    implements $CustomerPaymentsEventCopyWith<$Res> {
  factory $WatchCustomerPaymentsCopyWith(WatchCustomerPayments value,
          $Res Function(WatchCustomerPayments) _then) =
      _$WatchCustomerPaymentsCopyWithImpl;
  @useResult
  $Res call({int customerId});
}

/// @nodoc
class _$WatchCustomerPaymentsCopyWithImpl<$Res>
    implements $WatchCustomerPaymentsCopyWith<$Res> {
  _$WatchCustomerPaymentsCopyWithImpl(this._self, this._then);

  final WatchCustomerPayments _self;
  final $Res Function(WatchCustomerPayments) _then;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? customerId = null,
  }) {
    return _then(WatchCustomerPayments(
      customerId: null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CustomerPaymentsStreamUpdated implements CustomerPaymentsEvent {
  const CustomerPaymentsStreamUpdated(
      {required this.customerId, required final List<CustomerPayment> payments})
      : _payments = payments;

  final int customerId;
  final List<CustomerPayment> _payments;
  List<CustomerPayment> get payments {
    if (_payments is EqualUnmodifiableListView) return _payments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_payments);
  }

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CustomerPaymentsStreamUpdatedCopyWith<CustomerPaymentsStreamUpdated>
      get copyWith => _$CustomerPaymentsStreamUpdatedCopyWithImpl<
          CustomerPaymentsStreamUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CustomerPaymentsStreamUpdated &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            const DeepCollectionEquality().equals(other._payments, _payments));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, customerId, const DeepCollectionEquality().hash(_payments));

  @override
  String toString() {
    return 'CustomerPaymentsEvent.streamUpdated(customerId: $customerId, payments: $payments)';
  }
}

/// @nodoc
abstract mixin class $CustomerPaymentsStreamUpdatedCopyWith<$Res>
    implements $CustomerPaymentsEventCopyWith<$Res> {
  factory $CustomerPaymentsStreamUpdatedCopyWith(
          CustomerPaymentsStreamUpdated value,
          $Res Function(CustomerPaymentsStreamUpdated) _then) =
      _$CustomerPaymentsStreamUpdatedCopyWithImpl;
  @useResult
  $Res call({int customerId, List<CustomerPayment> payments});
}

/// @nodoc
class _$CustomerPaymentsStreamUpdatedCopyWithImpl<$Res>
    implements $CustomerPaymentsStreamUpdatedCopyWith<$Res> {
  _$CustomerPaymentsStreamUpdatedCopyWithImpl(this._self, this._then);

  final CustomerPaymentsStreamUpdated _self;
  final $Res Function(CustomerPaymentsStreamUpdated) _then;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? customerId = null,
    Object? payments = null,
  }) {
    return _then(CustomerPaymentsStreamUpdated(
      customerId: null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      payments: null == payments
          ? _self._payments
          : payments // ignore: cast_nullable_to_non_nullable
              as List<CustomerPayment>,
    ));
  }
}

/// @nodoc

class CustomerPaymentsWatchFailed implements CustomerPaymentsEvent {
  const CustomerPaymentsWatchFailed({required this.message});

  final String message;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CustomerPaymentsWatchFailedCopyWith<CustomerPaymentsWatchFailed>
      get copyWith => _$CustomerPaymentsWatchFailedCopyWithImpl<
          CustomerPaymentsWatchFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CustomerPaymentsWatchFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CustomerPaymentsEvent.watchFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CustomerPaymentsWatchFailedCopyWith<$Res>
    implements $CustomerPaymentsEventCopyWith<$Res> {
  factory $CustomerPaymentsWatchFailedCopyWith(
          CustomerPaymentsWatchFailed value,
          $Res Function(CustomerPaymentsWatchFailed) _then) =
      _$CustomerPaymentsWatchFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CustomerPaymentsWatchFailedCopyWithImpl<$Res>
    implements $CustomerPaymentsWatchFailedCopyWith<$Res> {
  _$CustomerPaymentsWatchFailedCopyWithImpl(this._self, this._then);

  final CustomerPaymentsWatchFailed _self;
  final $Res Function(CustomerPaymentsWatchFailed) _then;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CustomerPaymentsWatchFailed(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class InsertCustomerPayment implements CustomerPaymentsEvent {
  const InsertCustomerPayment(
      {required this.customerId,
      required this.paymentMethodId,
      required this.amount,
      this.referenceNumber,
      this.transactionReference,
      this.paymentDate,
      this.notes});

  final int customerId;
  final int paymentMethodId;
  final double amount;
  final String? referenceNumber;
  final String? transactionReference;
  final DateTime? paymentDate;
  final String? notes;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InsertCustomerPaymentCopyWith<InsertCustomerPayment> get copyWith =>
      _$InsertCustomerPaymentCopyWithImpl<InsertCustomerPayment>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InsertCustomerPayment &&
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
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, customerId, paymentMethodId,
      amount, referenceNumber, transactionReference, paymentDate, notes);

  @override
  String toString() {
    return 'CustomerPaymentsEvent.insert(customerId: $customerId, paymentMethodId: $paymentMethodId, amount: $amount, referenceNumber: $referenceNumber, transactionReference: $transactionReference, paymentDate: $paymentDate, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $InsertCustomerPaymentCopyWith<$Res>
    implements $CustomerPaymentsEventCopyWith<$Res> {
  factory $InsertCustomerPaymentCopyWith(InsertCustomerPayment value,
          $Res Function(InsertCustomerPayment) _then) =
      _$InsertCustomerPaymentCopyWithImpl;
  @useResult
  $Res call(
      {int customerId,
      int paymentMethodId,
      double amount,
      String? referenceNumber,
      String? transactionReference,
      DateTime? paymentDate,
      String? notes});
}

/// @nodoc
class _$InsertCustomerPaymentCopyWithImpl<$Res>
    implements $InsertCustomerPaymentCopyWith<$Res> {
  _$InsertCustomerPaymentCopyWithImpl(this._self, this._then);

  final InsertCustomerPayment _self;
  final $Res Function(InsertCustomerPayment) _then;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? customerId = null,
    Object? paymentMethodId = null,
    Object? amount = null,
    Object? referenceNumber = freezed,
    Object? transactionReference = freezed,
    Object? paymentDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(InsertCustomerPayment(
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
      paymentDate: freezed == paymentDate
          ? _self.paymentDate
          : paymentDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class LoadCustomerTotalPayments implements CustomerPaymentsEvent {
  const LoadCustomerTotalPayments({required this.customerId});

  final int customerId;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCustomerTotalPaymentsCopyWith<LoadCustomerTotalPayments> get copyWith =>
      _$LoadCustomerTotalPaymentsCopyWithImpl<LoadCustomerTotalPayments>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCustomerTotalPayments &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, customerId);

  @override
  String toString() {
    return 'CustomerPaymentsEvent.loadTotal(customerId: $customerId)';
  }
}

/// @nodoc
abstract mixin class $LoadCustomerTotalPaymentsCopyWith<$Res>
    implements $CustomerPaymentsEventCopyWith<$Res> {
  factory $LoadCustomerTotalPaymentsCopyWith(LoadCustomerTotalPayments value,
          $Res Function(LoadCustomerTotalPayments) _then) =
      _$LoadCustomerTotalPaymentsCopyWithImpl;
  @useResult
  $Res call({int customerId});
}

/// @nodoc
class _$LoadCustomerTotalPaymentsCopyWithImpl<$Res>
    implements $LoadCustomerTotalPaymentsCopyWith<$Res> {
  _$LoadCustomerTotalPaymentsCopyWithImpl(this._self, this._then);

  final LoadCustomerTotalPayments _self;
  final $Res Function(LoadCustomerTotalPayments) _then;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? customerId = null,
  }) {
    return _then(LoadCustomerTotalPayments(
      customerId: null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadCustomerPaymentAllocatedAmount implements CustomerPaymentsEvent {
  const LoadCustomerPaymentAllocatedAmount({required this.paymentId});

  final int paymentId;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCustomerPaymentAllocatedAmountCopyWith<
          LoadCustomerPaymentAllocatedAmount>
      get copyWith => _$LoadCustomerPaymentAllocatedAmountCopyWithImpl<
          LoadCustomerPaymentAllocatedAmount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCustomerPaymentAllocatedAmount &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, paymentId);

  @override
  String toString() {
    return 'CustomerPaymentsEvent.loadAllocatedAmount(paymentId: $paymentId)';
  }
}

/// @nodoc
abstract mixin class $LoadCustomerPaymentAllocatedAmountCopyWith<$Res>
    implements $CustomerPaymentsEventCopyWith<$Res> {
  factory $LoadCustomerPaymentAllocatedAmountCopyWith(
          LoadCustomerPaymentAllocatedAmount value,
          $Res Function(LoadCustomerPaymentAllocatedAmount) _then) =
      _$LoadCustomerPaymentAllocatedAmountCopyWithImpl;
  @useResult
  $Res call({int paymentId});
}

/// @nodoc
class _$LoadCustomerPaymentAllocatedAmountCopyWithImpl<$Res>
    implements $LoadCustomerPaymentAllocatedAmountCopyWith<$Res> {
  _$LoadCustomerPaymentAllocatedAmountCopyWithImpl(this._self, this._then);

  final LoadCustomerPaymentAllocatedAmount _self;
  final $Res Function(LoadCustomerPaymentAllocatedAmount) _then;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentId = null,
  }) {
    return _then(LoadCustomerPaymentAllocatedAmount(
      paymentId: null == paymentId
          ? _self.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadCustomerPaymentUnallocatedAmount implements CustomerPaymentsEvent {
  const LoadCustomerPaymentUnallocatedAmount({required this.paymentId});

  final int paymentId;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCustomerPaymentUnallocatedAmountCopyWith<
          LoadCustomerPaymentUnallocatedAmount>
      get copyWith => _$LoadCustomerPaymentUnallocatedAmountCopyWithImpl<
          LoadCustomerPaymentUnallocatedAmount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCustomerPaymentUnallocatedAmount &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, paymentId);

  @override
  String toString() {
    return 'CustomerPaymentsEvent.loadUnallocatedAmount(paymentId: $paymentId)';
  }
}

/// @nodoc
abstract mixin class $LoadCustomerPaymentUnallocatedAmountCopyWith<$Res>
    implements $CustomerPaymentsEventCopyWith<$Res> {
  factory $LoadCustomerPaymentUnallocatedAmountCopyWith(
          LoadCustomerPaymentUnallocatedAmount value,
          $Res Function(LoadCustomerPaymentUnallocatedAmount) _then) =
      _$LoadCustomerPaymentUnallocatedAmountCopyWithImpl;
  @useResult
  $Res call({int paymentId});
}

/// @nodoc
class _$LoadCustomerPaymentUnallocatedAmountCopyWithImpl<$Res>
    implements $LoadCustomerPaymentUnallocatedAmountCopyWith<$Res> {
  _$LoadCustomerPaymentUnallocatedAmountCopyWithImpl(this._self, this._then);

  final LoadCustomerPaymentUnallocatedAmount _self;
  final $Res Function(LoadCustomerPaymentUnallocatedAmount) _then;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentId = null,
  }) {
    return _then(LoadCustomerPaymentUnallocatedAmount(
      paymentId: null == paymentId
          ? _self.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class VoidCustomerPaymentEvent implements CustomerPaymentsEvent {
  const VoidCustomerPaymentEvent({required this.paymentId});

  final int paymentId;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VoidCustomerPaymentEventCopyWith<VoidCustomerPaymentEvent> get copyWith =>
      _$VoidCustomerPaymentEventCopyWithImpl<VoidCustomerPaymentEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VoidCustomerPaymentEvent &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, paymentId);

  @override
  String toString() {
    return 'CustomerPaymentsEvent.voidPayment(paymentId: $paymentId)';
  }
}

/// @nodoc
abstract mixin class $VoidCustomerPaymentEventCopyWith<$Res>
    implements $CustomerPaymentsEventCopyWith<$Res> {
  factory $VoidCustomerPaymentEventCopyWith(VoidCustomerPaymentEvent value,
          $Res Function(VoidCustomerPaymentEvent) _then) =
      _$VoidCustomerPaymentEventCopyWithImpl;
  @useResult
  $Res call({int paymentId});
}

/// @nodoc
class _$VoidCustomerPaymentEventCopyWithImpl<$Res>
    implements $VoidCustomerPaymentEventCopyWith<$Res> {
  _$VoidCustomerPaymentEventCopyWithImpl(this._self, this._then);

  final VoidCustomerPaymentEvent _self;
  final $Res Function(VoidCustomerPaymentEvent) _then;

  /// Create a copy of CustomerPaymentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? paymentId = null,
  }) {
    return _then(VoidCustomerPaymentEvent(
      paymentId: null == paymentId
          ? _self.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ClearCustomerPaymentMessages implements CustomerPaymentsEvent {
  const ClearCustomerPaymentMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClearCustomerPaymentMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CustomerPaymentsEvent.clearMessages()';
  }
}

// dart format on
