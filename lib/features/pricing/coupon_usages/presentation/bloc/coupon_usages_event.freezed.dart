// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon_usages_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CouponUsagesEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CouponUsagesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponUsagesEvent()';
  }
}

/// @nodoc
class $CouponUsagesEventCopyWith<$Res> {
  $CouponUsagesEventCopyWith(
      CouponUsagesEvent _, $Res Function(CouponUsagesEvent) __);
}

/// Adds pattern-matching-related methods to [CouponUsagesEvent].
extension CouponUsagesEventPatterns on CouponUsagesEvent {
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
    TResult Function(LoadAllCouponUsagesEvent value)? loadAll,
    TResult Function(LoadCouponUsagesByCouponEvent value)? loadByCoupon,
    TResult Function(LoadCouponUsagesBySaleEvent value)? loadBySale,
    TResult Function(LoadCouponUsagesByCustomerEvent value)? loadByCustomer,
    TResult Function(WatchCouponUsagesEvent value)? watchByCoupon,
    TResult Function(WatchUpdatedCouponUsagesEvent value)? watchUpdated,
    TResult Function(GetCustomerCouponUsageCountEvent value)?
        getCustomerUsageCount,
    TResult Function(GetTotalCouponUsageCountEvent value)? getTotalUsageCount,
    TResult Function(RegisterCouponUsageEvent value)? register,
    TResult Function(ReverseCouponUsageEvent value)? reverse,
    TResult Function(WatchFailedCouponUsagesEvent value)? watchFailed,
    TResult Function(ClearCouponUsagesEvent value)? clear,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponUsagesEvent() when loadAll != null:
        return loadAll(_that);
      case LoadCouponUsagesByCouponEvent() when loadByCoupon != null:
        return loadByCoupon(_that);
      case LoadCouponUsagesBySaleEvent() when loadBySale != null:
        return loadBySale(_that);
      case LoadCouponUsagesByCustomerEvent() when loadByCustomer != null:
        return loadByCustomer(_that);
      case WatchCouponUsagesEvent() when watchByCoupon != null:
        return watchByCoupon(_that);
      case WatchUpdatedCouponUsagesEvent() when watchUpdated != null:
        return watchUpdated(_that);
      case GetCustomerCouponUsageCountEvent()
          when getCustomerUsageCount != null:
        return getCustomerUsageCount(_that);
      case GetTotalCouponUsageCountEvent() when getTotalUsageCount != null:
        return getTotalUsageCount(_that);
      case RegisterCouponUsageEvent() when register != null:
        return register(_that);
      case ReverseCouponUsageEvent() when reverse != null:
        return reverse(_that);
      case WatchFailedCouponUsagesEvent() when watchFailed != null:
        return watchFailed(_that);
      case ClearCouponUsagesEvent() when clear != null:
        return clear(_that);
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
    required TResult Function(LoadAllCouponUsagesEvent value) loadAll,
    required TResult Function(LoadCouponUsagesByCouponEvent value) loadByCoupon,
    required TResult Function(LoadCouponUsagesBySaleEvent value) loadBySale,
    required TResult Function(LoadCouponUsagesByCustomerEvent value)
        loadByCustomer,
    required TResult Function(WatchCouponUsagesEvent value) watchByCoupon,
    required TResult Function(WatchUpdatedCouponUsagesEvent value) watchUpdated,
    required TResult Function(GetCustomerCouponUsageCountEvent value)
        getCustomerUsageCount,
    required TResult Function(GetTotalCouponUsageCountEvent value)
        getTotalUsageCount,
    required TResult Function(RegisterCouponUsageEvent value) register,
    required TResult Function(ReverseCouponUsageEvent value) reverse,
    required TResult Function(WatchFailedCouponUsagesEvent value) watchFailed,
    required TResult Function(ClearCouponUsagesEvent value) clear,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponUsagesEvent():
        return loadAll(_that);
      case LoadCouponUsagesByCouponEvent():
        return loadByCoupon(_that);
      case LoadCouponUsagesBySaleEvent():
        return loadBySale(_that);
      case LoadCouponUsagesByCustomerEvent():
        return loadByCustomer(_that);
      case WatchCouponUsagesEvent():
        return watchByCoupon(_that);
      case WatchUpdatedCouponUsagesEvent():
        return watchUpdated(_that);
      case GetCustomerCouponUsageCountEvent():
        return getCustomerUsageCount(_that);
      case GetTotalCouponUsageCountEvent():
        return getTotalUsageCount(_that);
      case RegisterCouponUsageEvent():
        return register(_that);
      case ReverseCouponUsageEvent():
        return reverse(_that);
      case WatchFailedCouponUsagesEvent():
        return watchFailed(_that);
      case ClearCouponUsagesEvent():
        return clear(_that);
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
    TResult? Function(LoadAllCouponUsagesEvent value)? loadAll,
    TResult? Function(LoadCouponUsagesByCouponEvent value)? loadByCoupon,
    TResult? Function(LoadCouponUsagesBySaleEvent value)? loadBySale,
    TResult? Function(LoadCouponUsagesByCustomerEvent value)? loadByCustomer,
    TResult? Function(WatchCouponUsagesEvent value)? watchByCoupon,
    TResult? Function(WatchUpdatedCouponUsagesEvent value)? watchUpdated,
    TResult? Function(GetCustomerCouponUsageCountEvent value)?
        getCustomerUsageCount,
    TResult? Function(GetTotalCouponUsageCountEvent value)? getTotalUsageCount,
    TResult? Function(RegisterCouponUsageEvent value)? register,
    TResult? Function(ReverseCouponUsageEvent value)? reverse,
    TResult? Function(WatchFailedCouponUsagesEvent value)? watchFailed,
    TResult? Function(ClearCouponUsagesEvent value)? clear,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponUsagesEvent() when loadAll != null:
        return loadAll(_that);
      case LoadCouponUsagesByCouponEvent() when loadByCoupon != null:
        return loadByCoupon(_that);
      case LoadCouponUsagesBySaleEvent() when loadBySale != null:
        return loadBySale(_that);
      case LoadCouponUsagesByCustomerEvent() when loadByCustomer != null:
        return loadByCustomer(_that);
      case WatchCouponUsagesEvent() when watchByCoupon != null:
        return watchByCoupon(_that);
      case WatchUpdatedCouponUsagesEvent() when watchUpdated != null:
        return watchUpdated(_that);
      case GetCustomerCouponUsageCountEvent()
          when getCustomerUsageCount != null:
        return getCustomerUsageCount(_that);
      case GetTotalCouponUsageCountEvent() when getTotalUsageCount != null:
        return getTotalUsageCount(_that);
      case RegisterCouponUsageEvent() when register != null:
        return register(_that);
      case ReverseCouponUsageEvent() when reverse != null:
        return reverse(_that);
      case WatchFailedCouponUsagesEvent() when watchFailed != null:
        return watchFailed(_that);
      case ClearCouponUsagesEvent() when clear != null:
        return clear(_that);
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
    TResult Function(int couponId)? loadByCoupon,
    TResult Function(int saleId)? loadBySale,
    TResult Function(int customerId)? loadByCustomer,
    TResult Function(int couponId)? watchByCoupon,
    TResult Function(List<CouponUsage> usages)? watchUpdated,
    TResult Function(int couponId, int customerId)? getCustomerUsageCount,
    TResult Function(int couponId)? getTotalUsageCount,
    TResult Function(CouponUsageInput input)? register,
    TResult Function(int usageId)? reverse,
    TResult Function(String message)? watchFailed,
    TResult Function()? clear,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponUsagesEvent() when loadAll != null:
        return loadAll();
      case LoadCouponUsagesByCouponEvent() when loadByCoupon != null:
        return loadByCoupon(_that.couponId);
      case LoadCouponUsagesBySaleEvent() when loadBySale != null:
        return loadBySale(_that.saleId);
      case LoadCouponUsagesByCustomerEvent() when loadByCustomer != null:
        return loadByCustomer(_that.customerId);
      case WatchCouponUsagesEvent() when watchByCoupon != null:
        return watchByCoupon(_that.couponId);
      case WatchUpdatedCouponUsagesEvent() when watchUpdated != null:
        return watchUpdated(_that.usages);
      case GetCustomerCouponUsageCountEvent()
          when getCustomerUsageCount != null:
        return getCustomerUsageCount(_that.couponId, _that.customerId);
      case GetTotalCouponUsageCountEvent() when getTotalUsageCount != null:
        return getTotalUsageCount(_that.couponId);
      case RegisterCouponUsageEvent() when register != null:
        return register(_that.input);
      case ReverseCouponUsageEvent() when reverse != null:
        return reverse(_that.usageId);
      case WatchFailedCouponUsagesEvent() when watchFailed != null:
        return watchFailed(_that.message);
      case ClearCouponUsagesEvent() when clear != null:
        return clear();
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
    required TResult Function(int couponId) loadByCoupon,
    required TResult Function(int saleId) loadBySale,
    required TResult Function(int customerId) loadByCustomer,
    required TResult Function(int couponId) watchByCoupon,
    required TResult Function(List<CouponUsage> usages) watchUpdated,
    required TResult Function(int couponId, int customerId)
        getCustomerUsageCount,
    required TResult Function(int couponId) getTotalUsageCount,
    required TResult Function(CouponUsageInput input) register,
    required TResult Function(int usageId) reverse,
    required TResult Function(String message) watchFailed,
    required TResult Function() clear,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponUsagesEvent():
        return loadAll();
      case LoadCouponUsagesByCouponEvent():
        return loadByCoupon(_that.couponId);
      case LoadCouponUsagesBySaleEvent():
        return loadBySale(_that.saleId);
      case LoadCouponUsagesByCustomerEvent():
        return loadByCustomer(_that.customerId);
      case WatchCouponUsagesEvent():
        return watchByCoupon(_that.couponId);
      case WatchUpdatedCouponUsagesEvent():
        return watchUpdated(_that.usages);
      case GetCustomerCouponUsageCountEvent():
        return getCustomerUsageCount(_that.couponId, _that.customerId);
      case GetTotalCouponUsageCountEvent():
        return getTotalUsageCount(_that.couponId);
      case RegisterCouponUsageEvent():
        return register(_that.input);
      case ReverseCouponUsageEvent():
        return reverse(_that.usageId);
      case WatchFailedCouponUsagesEvent():
        return watchFailed(_that.message);
      case ClearCouponUsagesEvent():
        return clear();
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
    TResult? Function(int couponId)? loadByCoupon,
    TResult? Function(int saleId)? loadBySale,
    TResult? Function(int customerId)? loadByCustomer,
    TResult? Function(int couponId)? watchByCoupon,
    TResult? Function(List<CouponUsage> usages)? watchUpdated,
    TResult? Function(int couponId, int customerId)? getCustomerUsageCount,
    TResult? Function(int couponId)? getTotalUsageCount,
    TResult? Function(CouponUsageInput input)? register,
    TResult? Function(int usageId)? reverse,
    TResult? Function(String message)? watchFailed,
    TResult? Function()? clear,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponUsagesEvent() when loadAll != null:
        return loadAll();
      case LoadCouponUsagesByCouponEvent() when loadByCoupon != null:
        return loadByCoupon(_that.couponId);
      case LoadCouponUsagesBySaleEvent() when loadBySale != null:
        return loadBySale(_that.saleId);
      case LoadCouponUsagesByCustomerEvent() when loadByCustomer != null:
        return loadByCustomer(_that.customerId);
      case WatchCouponUsagesEvent() when watchByCoupon != null:
        return watchByCoupon(_that.couponId);
      case WatchUpdatedCouponUsagesEvent() when watchUpdated != null:
        return watchUpdated(_that.usages);
      case GetCustomerCouponUsageCountEvent()
          when getCustomerUsageCount != null:
        return getCustomerUsageCount(_that.couponId, _that.customerId);
      case GetTotalCouponUsageCountEvent() when getTotalUsageCount != null:
        return getTotalUsageCount(_that.couponId);
      case RegisterCouponUsageEvent() when register != null:
        return register(_that.input);
      case ReverseCouponUsageEvent() when reverse != null:
        return reverse(_that.usageId);
      case WatchFailedCouponUsagesEvent() when watchFailed != null:
        return watchFailed(_that.message);
      case ClearCouponUsagesEvent() when clear != null:
        return clear();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllCouponUsagesEvent implements CouponUsagesEvent {
  const LoadAllCouponUsagesEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAllCouponUsagesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponUsagesEvent.loadAll()';
  }
}

/// @nodoc

class LoadCouponUsagesByCouponEvent implements CouponUsagesEvent {
  const LoadCouponUsagesByCouponEvent(this.couponId);

  final int couponId;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCouponUsagesByCouponEventCopyWith<LoadCouponUsagesByCouponEvent>
      get copyWith => _$LoadCouponUsagesByCouponEventCopyWithImpl<
          LoadCouponUsagesByCouponEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCouponUsagesByCouponEvent &&
            (identical(other.couponId, couponId) ||
                other.couponId == couponId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, couponId);

  @override
  String toString() {
    return 'CouponUsagesEvent.loadByCoupon(couponId: $couponId)';
  }
}

/// @nodoc
abstract mixin class $LoadCouponUsagesByCouponEventCopyWith<$Res>
    implements $CouponUsagesEventCopyWith<$Res> {
  factory $LoadCouponUsagesByCouponEventCopyWith(
          LoadCouponUsagesByCouponEvent value,
          $Res Function(LoadCouponUsagesByCouponEvent) _then) =
      _$LoadCouponUsagesByCouponEventCopyWithImpl;
  @useResult
  $Res call({int couponId});
}

/// @nodoc
class _$LoadCouponUsagesByCouponEventCopyWithImpl<$Res>
    implements $LoadCouponUsagesByCouponEventCopyWith<$Res> {
  _$LoadCouponUsagesByCouponEventCopyWithImpl(this._self, this._then);

  final LoadCouponUsagesByCouponEvent _self;
  final $Res Function(LoadCouponUsagesByCouponEvent) _then;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? couponId = null,
  }) {
    return _then(LoadCouponUsagesByCouponEvent(
      null == couponId
          ? _self.couponId
          : couponId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadCouponUsagesBySaleEvent implements CouponUsagesEvent {
  const LoadCouponUsagesBySaleEvent(this.saleId);

  final int saleId;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCouponUsagesBySaleEventCopyWith<LoadCouponUsagesBySaleEvent>
      get copyWith => _$LoadCouponUsagesBySaleEventCopyWithImpl<
          LoadCouponUsagesBySaleEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCouponUsagesBySaleEvent &&
            (identical(other.saleId, saleId) || other.saleId == saleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, saleId);

  @override
  String toString() {
    return 'CouponUsagesEvent.loadBySale(saleId: $saleId)';
  }
}

/// @nodoc
abstract mixin class $LoadCouponUsagesBySaleEventCopyWith<$Res>
    implements $CouponUsagesEventCopyWith<$Res> {
  factory $LoadCouponUsagesBySaleEventCopyWith(
          LoadCouponUsagesBySaleEvent value,
          $Res Function(LoadCouponUsagesBySaleEvent) _then) =
      _$LoadCouponUsagesBySaleEventCopyWithImpl;
  @useResult
  $Res call({int saleId});
}

/// @nodoc
class _$LoadCouponUsagesBySaleEventCopyWithImpl<$Res>
    implements $LoadCouponUsagesBySaleEventCopyWith<$Res> {
  _$LoadCouponUsagesBySaleEventCopyWithImpl(this._self, this._then);

  final LoadCouponUsagesBySaleEvent _self;
  final $Res Function(LoadCouponUsagesBySaleEvent) _then;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleId = null,
  }) {
    return _then(LoadCouponUsagesBySaleEvent(
      null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadCouponUsagesByCustomerEvent implements CouponUsagesEvent {
  const LoadCouponUsagesByCustomerEvent(this.customerId);

  final int customerId;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCouponUsagesByCustomerEventCopyWith<LoadCouponUsagesByCustomerEvent>
      get copyWith => _$LoadCouponUsagesByCustomerEventCopyWithImpl<
          LoadCouponUsagesByCustomerEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCouponUsagesByCustomerEvent &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, customerId);

  @override
  String toString() {
    return 'CouponUsagesEvent.loadByCustomer(customerId: $customerId)';
  }
}

/// @nodoc
abstract mixin class $LoadCouponUsagesByCustomerEventCopyWith<$Res>
    implements $CouponUsagesEventCopyWith<$Res> {
  factory $LoadCouponUsagesByCustomerEventCopyWith(
          LoadCouponUsagesByCustomerEvent value,
          $Res Function(LoadCouponUsagesByCustomerEvent) _then) =
      _$LoadCouponUsagesByCustomerEventCopyWithImpl;
  @useResult
  $Res call({int customerId});
}

/// @nodoc
class _$LoadCouponUsagesByCustomerEventCopyWithImpl<$Res>
    implements $LoadCouponUsagesByCustomerEventCopyWith<$Res> {
  _$LoadCouponUsagesByCustomerEventCopyWithImpl(this._self, this._then);

  final LoadCouponUsagesByCustomerEvent _self;
  final $Res Function(LoadCouponUsagesByCustomerEvent) _then;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? customerId = null,
  }) {
    return _then(LoadCouponUsagesByCustomerEvent(
      null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchCouponUsagesEvent implements CouponUsagesEvent {
  const WatchCouponUsagesEvent(this.couponId);

  final int couponId;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchCouponUsagesEventCopyWith<WatchCouponUsagesEvent> get copyWith =>
      _$WatchCouponUsagesEventCopyWithImpl<WatchCouponUsagesEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchCouponUsagesEvent &&
            (identical(other.couponId, couponId) ||
                other.couponId == couponId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, couponId);

  @override
  String toString() {
    return 'CouponUsagesEvent.watchByCoupon(couponId: $couponId)';
  }
}

/// @nodoc
abstract mixin class $WatchCouponUsagesEventCopyWith<$Res>
    implements $CouponUsagesEventCopyWith<$Res> {
  factory $WatchCouponUsagesEventCopyWith(WatchCouponUsagesEvent value,
          $Res Function(WatchCouponUsagesEvent) _then) =
      _$WatchCouponUsagesEventCopyWithImpl;
  @useResult
  $Res call({int couponId});
}

/// @nodoc
class _$WatchCouponUsagesEventCopyWithImpl<$Res>
    implements $WatchCouponUsagesEventCopyWith<$Res> {
  _$WatchCouponUsagesEventCopyWithImpl(this._self, this._then);

  final WatchCouponUsagesEvent _self;
  final $Res Function(WatchCouponUsagesEvent) _then;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? couponId = null,
  }) {
    return _then(WatchCouponUsagesEvent(
      null == couponId
          ? _self.couponId
          : couponId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchUpdatedCouponUsagesEvent implements CouponUsagesEvent {
  const WatchUpdatedCouponUsagesEvent(final List<CouponUsage> usages)
      : _usages = usages;

  final List<CouponUsage> _usages;
  List<CouponUsage> get usages {
    if (_usages is EqualUnmodifiableListView) return _usages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_usages);
  }

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchUpdatedCouponUsagesEventCopyWith<WatchUpdatedCouponUsagesEvent>
      get copyWith => _$WatchUpdatedCouponUsagesEventCopyWithImpl<
          WatchUpdatedCouponUsagesEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchUpdatedCouponUsagesEvent &&
            const DeepCollectionEquality().equals(other._usages, _usages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_usages));

  @override
  String toString() {
    return 'CouponUsagesEvent.watchUpdated(usages: $usages)';
  }
}

/// @nodoc
abstract mixin class $WatchUpdatedCouponUsagesEventCopyWith<$Res>
    implements $CouponUsagesEventCopyWith<$Res> {
  factory $WatchUpdatedCouponUsagesEventCopyWith(
          WatchUpdatedCouponUsagesEvent value,
          $Res Function(WatchUpdatedCouponUsagesEvent) _then) =
      _$WatchUpdatedCouponUsagesEventCopyWithImpl;
  @useResult
  $Res call({List<CouponUsage> usages});
}

/// @nodoc
class _$WatchUpdatedCouponUsagesEventCopyWithImpl<$Res>
    implements $WatchUpdatedCouponUsagesEventCopyWith<$Res> {
  _$WatchUpdatedCouponUsagesEventCopyWithImpl(this._self, this._then);

  final WatchUpdatedCouponUsagesEvent _self;
  final $Res Function(WatchUpdatedCouponUsagesEvent) _then;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? usages = null,
  }) {
    return _then(WatchUpdatedCouponUsagesEvent(
      null == usages
          ? _self._usages
          : usages // ignore: cast_nullable_to_non_nullable
              as List<CouponUsage>,
    ));
  }
}

/// @nodoc

class GetCustomerCouponUsageCountEvent implements CouponUsagesEvent {
  const GetCustomerCouponUsageCountEvent(
      {required this.couponId, required this.customerId});

  final int couponId;
  final int customerId;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetCustomerCouponUsageCountEventCopyWith<GetCustomerCouponUsageCountEvent>
      get copyWith => _$GetCustomerCouponUsageCountEventCopyWithImpl<
          GetCustomerCouponUsageCountEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetCustomerCouponUsageCountEvent &&
            (identical(other.couponId, couponId) ||
                other.couponId == couponId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, couponId, customerId);

  @override
  String toString() {
    return 'CouponUsagesEvent.getCustomerUsageCount(couponId: $couponId, customerId: $customerId)';
  }
}

/// @nodoc
abstract mixin class $GetCustomerCouponUsageCountEventCopyWith<$Res>
    implements $CouponUsagesEventCopyWith<$Res> {
  factory $GetCustomerCouponUsageCountEventCopyWith(
          GetCustomerCouponUsageCountEvent value,
          $Res Function(GetCustomerCouponUsageCountEvent) _then) =
      _$GetCustomerCouponUsageCountEventCopyWithImpl;
  @useResult
  $Res call({int couponId, int customerId});
}

/// @nodoc
class _$GetCustomerCouponUsageCountEventCopyWithImpl<$Res>
    implements $GetCustomerCouponUsageCountEventCopyWith<$Res> {
  _$GetCustomerCouponUsageCountEventCopyWithImpl(this._self, this._then);

  final GetCustomerCouponUsageCountEvent _self;
  final $Res Function(GetCustomerCouponUsageCountEvent) _then;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? couponId = null,
    Object? customerId = null,
  }) {
    return _then(GetCustomerCouponUsageCountEvent(
      couponId: null == couponId
          ? _self.couponId
          : couponId // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetTotalCouponUsageCountEvent implements CouponUsagesEvent {
  const GetTotalCouponUsageCountEvent(this.couponId);

  final int couponId;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetTotalCouponUsageCountEventCopyWith<GetTotalCouponUsageCountEvent>
      get copyWith => _$GetTotalCouponUsageCountEventCopyWithImpl<
          GetTotalCouponUsageCountEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetTotalCouponUsageCountEvent &&
            (identical(other.couponId, couponId) ||
                other.couponId == couponId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, couponId);

  @override
  String toString() {
    return 'CouponUsagesEvent.getTotalUsageCount(couponId: $couponId)';
  }
}

/// @nodoc
abstract mixin class $GetTotalCouponUsageCountEventCopyWith<$Res>
    implements $CouponUsagesEventCopyWith<$Res> {
  factory $GetTotalCouponUsageCountEventCopyWith(
          GetTotalCouponUsageCountEvent value,
          $Res Function(GetTotalCouponUsageCountEvent) _then) =
      _$GetTotalCouponUsageCountEventCopyWithImpl;
  @useResult
  $Res call({int couponId});
}

/// @nodoc
class _$GetTotalCouponUsageCountEventCopyWithImpl<$Res>
    implements $GetTotalCouponUsageCountEventCopyWith<$Res> {
  _$GetTotalCouponUsageCountEventCopyWithImpl(this._self, this._then);

  final GetTotalCouponUsageCountEvent _self;
  final $Res Function(GetTotalCouponUsageCountEvent) _then;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? couponId = null,
  }) {
    return _then(GetTotalCouponUsageCountEvent(
      null == couponId
          ? _self.couponId
          : couponId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class RegisterCouponUsageEvent implements CouponUsagesEvent {
  const RegisterCouponUsageEvent(this.input);

  final CouponUsageInput input;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RegisterCouponUsageEventCopyWith<RegisterCouponUsageEvent> get copyWith =>
      _$RegisterCouponUsageEventCopyWithImpl<RegisterCouponUsageEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RegisterCouponUsageEvent &&
            (identical(other.input, input) || other.input == input));
  }

  @override
  int get hashCode => Object.hash(runtimeType, input);

  @override
  String toString() {
    return 'CouponUsagesEvent.register(input: $input)';
  }
}

/// @nodoc
abstract mixin class $RegisterCouponUsageEventCopyWith<$Res>
    implements $CouponUsagesEventCopyWith<$Res> {
  factory $RegisterCouponUsageEventCopyWith(RegisterCouponUsageEvent value,
          $Res Function(RegisterCouponUsageEvent) _then) =
      _$RegisterCouponUsageEventCopyWithImpl;
  @useResult
  $Res call({CouponUsageInput input});

  $CouponUsageInputCopyWith<$Res> get input;
}

/// @nodoc
class _$RegisterCouponUsageEventCopyWithImpl<$Res>
    implements $RegisterCouponUsageEventCopyWith<$Res> {
  _$RegisterCouponUsageEventCopyWithImpl(this._self, this._then);

  final RegisterCouponUsageEvent _self;
  final $Res Function(RegisterCouponUsageEvent) _then;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? input = null,
  }) {
    return _then(RegisterCouponUsageEvent(
      null == input
          ? _self.input
          : input // ignore: cast_nullable_to_non_nullable
              as CouponUsageInput,
    ));
  }

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CouponUsageInputCopyWith<$Res> get input {
    return $CouponUsageInputCopyWith<$Res>(_self.input, (value) {
      return _then(_self.copyWith(input: value));
    });
  }
}

/// @nodoc

class ReverseCouponUsageEvent implements CouponUsagesEvent {
  const ReverseCouponUsageEvent(this.usageId);

  final int usageId;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReverseCouponUsageEventCopyWith<ReverseCouponUsageEvent> get copyWith =>
      _$ReverseCouponUsageEventCopyWithImpl<ReverseCouponUsageEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReverseCouponUsageEvent &&
            (identical(other.usageId, usageId) || other.usageId == usageId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, usageId);

  @override
  String toString() {
    return 'CouponUsagesEvent.reverse(usageId: $usageId)';
  }
}

/// @nodoc
abstract mixin class $ReverseCouponUsageEventCopyWith<$Res>
    implements $CouponUsagesEventCopyWith<$Res> {
  factory $ReverseCouponUsageEventCopyWith(ReverseCouponUsageEvent value,
          $Res Function(ReverseCouponUsageEvent) _then) =
      _$ReverseCouponUsageEventCopyWithImpl;
  @useResult
  $Res call({int usageId});
}

/// @nodoc
class _$ReverseCouponUsageEventCopyWithImpl<$Res>
    implements $ReverseCouponUsageEventCopyWith<$Res> {
  _$ReverseCouponUsageEventCopyWithImpl(this._self, this._then);

  final ReverseCouponUsageEvent _self;
  final $Res Function(ReverseCouponUsageEvent) _then;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? usageId = null,
  }) {
    return _then(ReverseCouponUsageEvent(
      null == usageId
          ? _self.usageId
          : usageId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchFailedCouponUsagesEvent implements CouponUsagesEvent {
  const WatchFailedCouponUsagesEvent(this.message);

  final String message;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchFailedCouponUsagesEventCopyWith<WatchFailedCouponUsagesEvent>
      get copyWith => _$WatchFailedCouponUsagesEventCopyWithImpl<
          WatchFailedCouponUsagesEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchFailedCouponUsagesEvent &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CouponUsagesEvent.watchFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $WatchFailedCouponUsagesEventCopyWith<$Res>
    implements $CouponUsagesEventCopyWith<$Res> {
  factory $WatchFailedCouponUsagesEventCopyWith(
          WatchFailedCouponUsagesEvent value,
          $Res Function(WatchFailedCouponUsagesEvent) _then) =
      _$WatchFailedCouponUsagesEventCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$WatchFailedCouponUsagesEventCopyWithImpl<$Res>
    implements $WatchFailedCouponUsagesEventCopyWith<$Res> {
  _$WatchFailedCouponUsagesEventCopyWithImpl(this._self, this._then);

  final WatchFailedCouponUsagesEvent _self;
  final $Res Function(WatchFailedCouponUsagesEvent) _then;

  /// Create a copy of CouponUsagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(WatchFailedCouponUsagesEvent(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ClearCouponUsagesEvent implements CouponUsagesEvent {
  const ClearCouponUsagesEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearCouponUsagesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponUsagesEvent.clear()';
  }
}

// dart format on
