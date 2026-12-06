// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupons_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CouponsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CouponsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponsEvent()';
  }
}

/// @nodoc
class $CouponsEventCopyWith<$Res> {
  $CouponsEventCopyWith(CouponsEvent _, $Res Function(CouponsEvent) __);
}

/// Adds pattern-matching-related methods to [CouponsEvent].
extension CouponsEventPatterns on CouponsEvent {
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
    TResult Function(LoadAllCouponsEvent value)? loadAll,
    TResult Function(WatchAllCouponsEvent value)? watchAll,
    TResult Function(GetCouponByIdEvent value)? getById,
    TResult Function(GetCouponByCodeEvent value)? getByCode,
    TResult Function(LoadActiveCouponsEvent value)? loadActive,
    TResult Function(ValidateCouponEvent value)? validate,
    TResult Function(SearchCouponsEvent value)? search,
    TResult Function(CreateCouponEvent value)? create,
    TResult Function(UpdateCouponEvent value)? update,
    TResult Function(WatchUpdatedCouponsEvent value)? watchUpdated,
    TResult Function(SetCouponActiveEvent value)? setActive,
    TResult Function(WatchFailedCouponsEvent value)? watchFailed,
    TResult Function(DeleteCouponEvent value)? delete,
    TResult Function(ClearSelectedCouponEvent value)? clearSelected,
    TResult Function(ClearCouponsMessageEvent value)? clearMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponsEvent() when loadAll != null:
        return loadAll(_that);
      case WatchAllCouponsEvent() when watchAll != null:
        return watchAll(_that);
      case GetCouponByIdEvent() when getById != null:
        return getById(_that);
      case GetCouponByCodeEvent() when getByCode != null:
        return getByCode(_that);
      case LoadActiveCouponsEvent() when loadActive != null:
        return loadActive(_that);
      case ValidateCouponEvent() when validate != null:
        return validate(_that);
      case SearchCouponsEvent() when search != null:
        return search(_that);
      case CreateCouponEvent() when create != null:
        return create(_that);
      case UpdateCouponEvent() when update != null:
        return update(_that);
      case WatchUpdatedCouponsEvent() when watchUpdated != null:
        return watchUpdated(_that);
      case SetCouponActiveEvent() when setActive != null:
        return setActive(_that);
      case WatchFailedCouponsEvent() when watchFailed != null:
        return watchFailed(_that);
      case DeleteCouponEvent() when delete != null:
        return delete(_that);
      case ClearSelectedCouponEvent() when clearSelected != null:
        return clearSelected(_that);
      case ClearCouponsMessageEvent() when clearMessage != null:
        return clearMessage(_that);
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
    required TResult Function(LoadAllCouponsEvent value) loadAll,
    required TResult Function(WatchAllCouponsEvent value) watchAll,
    required TResult Function(GetCouponByIdEvent value) getById,
    required TResult Function(GetCouponByCodeEvent value) getByCode,
    required TResult Function(LoadActiveCouponsEvent value) loadActive,
    required TResult Function(ValidateCouponEvent value) validate,
    required TResult Function(SearchCouponsEvent value) search,
    required TResult Function(CreateCouponEvent value) create,
    required TResult Function(UpdateCouponEvent value) update,
    required TResult Function(WatchUpdatedCouponsEvent value) watchUpdated,
    required TResult Function(SetCouponActiveEvent value) setActive,
    required TResult Function(WatchFailedCouponsEvent value) watchFailed,
    required TResult Function(DeleteCouponEvent value) delete,
    required TResult Function(ClearSelectedCouponEvent value) clearSelected,
    required TResult Function(ClearCouponsMessageEvent value) clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponsEvent():
        return loadAll(_that);
      case WatchAllCouponsEvent():
        return watchAll(_that);
      case GetCouponByIdEvent():
        return getById(_that);
      case GetCouponByCodeEvent():
        return getByCode(_that);
      case LoadActiveCouponsEvent():
        return loadActive(_that);
      case ValidateCouponEvent():
        return validate(_that);
      case SearchCouponsEvent():
        return search(_that);
      case CreateCouponEvent():
        return create(_that);
      case UpdateCouponEvent():
        return update(_that);
      case WatchUpdatedCouponsEvent():
        return watchUpdated(_that);
      case SetCouponActiveEvent():
        return setActive(_that);
      case WatchFailedCouponsEvent():
        return watchFailed(_that);
      case DeleteCouponEvent():
        return delete(_that);
      case ClearSelectedCouponEvent():
        return clearSelected(_that);
      case ClearCouponsMessageEvent():
        return clearMessage(_that);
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
    TResult? Function(LoadAllCouponsEvent value)? loadAll,
    TResult? Function(WatchAllCouponsEvent value)? watchAll,
    TResult? Function(GetCouponByIdEvent value)? getById,
    TResult? Function(GetCouponByCodeEvent value)? getByCode,
    TResult? Function(LoadActiveCouponsEvent value)? loadActive,
    TResult? Function(ValidateCouponEvent value)? validate,
    TResult? Function(SearchCouponsEvent value)? search,
    TResult? Function(CreateCouponEvent value)? create,
    TResult? Function(UpdateCouponEvent value)? update,
    TResult? Function(WatchUpdatedCouponsEvent value)? watchUpdated,
    TResult? Function(SetCouponActiveEvent value)? setActive,
    TResult? Function(WatchFailedCouponsEvent value)? watchFailed,
    TResult? Function(DeleteCouponEvent value)? delete,
    TResult? Function(ClearSelectedCouponEvent value)? clearSelected,
    TResult? Function(ClearCouponsMessageEvent value)? clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponsEvent() when loadAll != null:
        return loadAll(_that);
      case WatchAllCouponsEvent() when watchAll != null:
        return watchAll(_that);
      case GetCouponByIdEvent() when getById != null:
        return getById(_that);
      case GetCouponByCodeEvent() when getByCode != null:
        return getByCode(_that);
      case LoadActiveCouponsEvent() when loadActive != null:
        return loadActive(_that);
      case ValidateCouponEvent() when validate != null:
        return validate(_that);
      case SearchCouponsEvent() when search != null:
        return search(_that);
      case CreateCouponEvent() when create != null:
        return create(_that);
      case UpdateCouponEvent() when update != null:
        return update(_that);
      case WatchUpdatedCouponsEvent() when watchUpdated != null:
        return watchUpdated(_that);
      case SetCouponActiveEvent() when setActive != null:
        return setActive(_that);
      case WatchFailedCouponsEvent() when watchFailed != null:
        return watchFailed(_that);
      case DeleteCouponEvent() when delete != null:
        return delete(_that);
      case ClearSelectedCouponEvent() when clearSelected != null:
        return clearSelected(_that);
      case ClearCouponsMessageEvent() when clearMessage != null:
        return clearMessage(_that);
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
    TResult Function()? watchAll,
    TResult Function(int id)? getById,
    TResult Function(String code)? getByCode,
    TResult Function()? loadActive,
    TResult Function(String code)? validate,
    TResult Function(String query)? search,
    TResult Function(CouponInput input)? create,
    TResult Function(Coupon coupon)? update,
    TResult Function(List<Coupon> coupons)? watchUpdated,
    TResult Function(int id, bool active)? setActive,
    TResult Function(String message)? watchFailed,
    TResult Function(int id)? delete,
    TResult Function()? clearSelected,
    TResult Function()? clearMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponsEvent() when loadAll != null:
        return loadAll();
      case WatchAllCouponsEvent() when watchAll != null:
        return watchAll();
      case GetCouponByIdEvent() when getById != null:
        return getById(_that.id);
      case GetCouponByCodeEvent() when getByCode != null:
        return getByCode(_that.code);
      case LoadActiveCouponsEvent() when loadActive != null:
        return loadActive();
      case ValidateCouponEvent() when validate != null:
        return validate(_that.code);
      case SearchCouponsEvent() when search != null:
        return search(_that.query);
      case CreateCouponEvent() when create != null:
        return create(_that.input);
      case UpdateCouponEvent() when update != null:
        return update(_that.coupon);
      case WatchUpdatedCouponsEvent() when watchUpdated != null:
        return watchUpdated(_that.coupons);
      case SetCouponActiveEvent() when setActive != null:
        return setActive(_that.id, _that.active);
      case WatchFailedCouponsEvent() when watchFailed != null:
        return watchFailed(_that.message);
      case DeleteCouponEvent() when delete != null:
        return delete(_that.id);
      case ClearSelectedCouponEvent() when clearSelected != null:
        return clearSelected();
      case ClearCouponsMessageEvent() when clearMessage != null:
        return clearMessage();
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
    required TResult Function() watchAll,
    required TResult Function(int id) getById,
    required TResult Function(String code) getByCode,
    required TResult Function() loadActive,
    required TResult Function(String code) validate,
    required TResult Function(String query) search,
    required TResult Function(CouponInput input) create,
    required TResult Function(Coupon coupon) update,
    required TResult Function(List<Coupon> coupons) watchUpdated,
    required TResult Function(int id, bool active) setActive,
    required TResult Function(String message) watchFailed,
    required TResult Function(int id) delete,
    required TResult Function() clearSelected,
    required TResult Function() clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponsEvent():
        return loadAll();
      case WatchAllCouponsEvent():
        return watchAll();
      case GetCouponByIdEvent():
        return getById(_that.id);
      case GetCouponByCodeEvent():
        return getByCode(_that.code);
      case LoadActiveCouponsEvent():
        return loadActive();
      case ValidateCouponEvent():
        return validate(_that.code);
      case SearchCouponsEvent():
        return search(_that.query);
      case CreateCouponEvent():
        return create(_that.input);
      case UpdateCouponEvent():
        return update(_that.coupon);
      case WatchUpdatedCouponsEvent():
        return watchUpdated(_that.coupons);
      case SetCouponActiveEvent():
        return setActive(_that.id, _that.active);
      case WatchFailedCouponsEvent():
        return watchFailed(_that.message);
      case DeleteCouponEvent():
        return delete(_that.id);
      case ClearSelectedCouponEvent():
        return clearSelected();
      case ClearCouponsMessageEvent():
        return clearMessage();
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
    TResult? Function()? watchAll,
    TResult? Function(int id)? getById,
    TResult? Function(String code)? getByCode,
    TResult? Function()? loadActive,
    TResult? Function(String code)? validate,
    TResult? Function(String query)? search,
    TResult? Function(CouponInput input)? create,
    TResult? Function(Coupon coupon)? update,
    TResult? Function(List<Coupon> coupons)? watchUpdated,
    TResult? Function(int id, bool active)? setActive,
    TResult? Function(String message)? watchFailed,
    TResult? Function(int id)? delete,
    TResult? Function()? clearSelected,
    TResult? Function()? clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCouponsEvent() when loadAll != null:
        return loadAll();
      case WatchAllCouponsEvent() when watchAll != null:
        return watchAll();
      case GetCouponByIdEvent() when getById != null:
        return getById(_that.id);
      case GetCouponByCodeEvent() when getByCode != null:
        return getByCode(_that.code);
      case LoadActiveCouponsEvent() when loadActive != null:
        return loadActive();
      case ValidateCouponEvent() when validate != null:
        return validate(_that.code);
      case SearchCouponsEvent() when search != null:
        return search(_that.query);
      case CreateCouponEvent() when create != null:
        return create(_that.input);
      case UpdateCouponEvent() when update != null:
        return update(_that.coupon);
      case WatchUpdatedCouponsEvent() when watchUpdated != null:
        return watchUpdated(_that.coupons);
      case SetCouponActiveEvent() when setActive != null:
        return setActive(_that.id, _that.active);
      case WatchFailedCouponsEvent() when watchFailed != null:
        return watchFailed(_that.message);
      case DeleteCouponEvent() when delete != null:
        return delete(_that.id);
      case ClearSelectedCouponEvent() when clearSelected != null:
        return clearSelected();
      case ClearCouponsMessageEvent() when clearMessage != null:
        return clearMessage();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllCouponsEvent implements CouponsEvent {
  const LoadAllCouponsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAllCouponsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponsEvent.loadAll()';
  }
}

/// @nodoc

class WatchAllCouponsEvent implements CouponsEvent {
  const WatchAllCouponsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchAllCouponsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponsEvent.watchAll()';
  }
}

/// @nodoc

class GetCouponByIdEvent implements CouponsEvent {
  const GetCouponByIdEvent(this.id);

  final int id;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetCouponByIdEventCopyWith<GetCouponByIdEvent> get copyWith =>
      _$GetCouponByIdEventCopyWithImpl<GetCouponByIdEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetCouponByIdEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'CouponsEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetCouponByIdEventCopyWith<$Res>
    implements $CouponsEventCopyWith<$Res> {
  factory $GetCouponByIdEventCopyWith(
          GetCouponByIdEvent value, $Res Function(GetCouponByIdEvent) _then) =
      _$GetCouponByIdEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetCouponByIdEventCopyWithImpl<$Res>
    implements $GetCouponByIdEventCopyWith<$Res> {
  _$GetCouponByIdEventCopyWithImpl(this._self, this._then);

  final GetCouponByIdEvent _self;
  final $Res Function(GetCouponByIdEvent) _then;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetCouponByIdEvent(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetCouponByCodeEvent implements CouponsEvent {
  const GetCouponByCodeEvent(this.code);

  final String code;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetCouponByCodeEventCopyWith<GetCouponByCodeEvent> get copyWith =>
      _$GetCouponByCodeEventCopyWithImpl<GetCouponByCodeEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetCouponByCodeEvent &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @override
  String toString() {
    return 'CouponsEvent.getByCode(code: $code)';
  }
}

/// @nodoc
abstract mixin class $GetCouponByCodeEventCopyWith<$Res>
    implements $CouponsEventCopyWith<$Res> {
  factory $GetCouponByCodeEventCopyWith(GetCouponByCodeEvent value,
          $Res Function(GetCouponByCodeEvent) _then) =
      _$GetCouponByCodeEventCopyWithImpl;
  @useResult
  $Res call({String code});
}

/// @nodoc
class _$GetCouponByCodeEventCopyWithImpl<$Res>
    implements $GetCouponByCodeEventCopyWith<$Res> {
  _$GetCouponByCodeEventCopyWithImpl(this._self, this._then);

  final GetCouponByCodeEvent _self;
  final $Res Function(GetCouponByCodeEvent) _then;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
  }) {
    return _then(GetCouponByCodeEvent(
      null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadActiveCouponsEvent implements CouponsEvent {
  const LoadActiveCouponsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadActiveCouponsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponsEvent.loadActive()';
  }
}

/// @nodoc

class ValidateCouponEvent implements CouponsEvent {
  const ValidateCouponEvent(this.code);

  final String code;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidateCouponEventCopyWith<ValidateCouponEvent> get copyWith =>
      _$ValidateCouponEventCopyWithImpl<ValidateCouponEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidateCouponEvent &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @override
  String toString() {
    return 'CouponsEvent.validate(code: $code)';
  }
}

/// @nodoc
abstract mixin class $ValidateCouponEventCopyWith<$Res>
    implements $CouponsEventCopyWith<$Res> {
  factory $ValidateCouponEventCopyWith(
          ValidateCouponEvent value, $Res Function(ValidateCouponEvent) _then) =
      _$ValidateCouponEventCopyWithImpl;
  @useResult
  $Res call({String code});
}

/// @nodoc
class _$ValidateCouponEventCopyWithImpl<$Res>
    implements $ValidateCouponEventCopyWith<$Res> {
  _$ValidateCouponEventCopyWithImpl(this._self, this._then);

  final ValidateCouponEvent _self;
  final $Res Function(ValidateCouponEvent) _then;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
  }) {
    return _then(ValidateCouponEvent(
      null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SearchCouponsEvent implements CouponsEvent {
  const SearchCouponsEvent(this.query);

  final String query;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchCouponsEventCopyWith<SearchCouponsEvent> get copyWith =>
      _$SearchCouponsEventCopyWithImpl<SearchCouponsEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchCouponsEvent &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  @override
  String toString() {
    return 'CouponsEvent.search(query: $query)';
  }
}

/// @nodoc
abstract mixin class $SearchCouponsEventCopyWith<$Res>
    implements $CouponsEventCopyWith<$Res> {
  factory $SearchCouponsEventCopyWith(
          SearchCouponsEvent value, $Res Function(SearchCouponsEvent) _then) =
      _$SearchCouponsEventCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class _$SearchCouponsEventCopyWithImpl<$Res>
    implements $SearchCouponsEventCopyWith<$Res> {
  _$SearchCouponsEventCopyWithImpl(this._self, this._then);

  final SearchCouponsEvent _self;
  final $Res Function(SearchCouponsEvent) _then;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(SearchCouponsEvent(
      null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CreateCouponEvent implements CouponsEvent {
  const CreateCouponEvent(this.input);

  final CouponInput input;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateCouponEventCopyWith<CreateCouponEvent> get copyWith =>
      _$CreateCouponEventCopyWithImpl<CreateCouponEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateCouponEvent &&
            (identical(other.input, input) || other.input == input));
  }

  @override
  int get hashCode => Object.hash(runtimeType, input);

  @override
  String toString() {
    return 'CouponsEvent.create(input: $input)';
  }
}

/// @nodoc
abstract mixin class $CreateCouponEventCopyWith<$Res>
    implements $CouponsEventCopyWith<$Res> {
  factory $CreateCouponEventCopyWith(
          CreateCouponEvent value, $Res Function(CreateCouponEvent) _then) =
      _$CreateCouponEventCopyWithImpl;
  @useResult
  $Res call({CouponInput input});

  $CouponInputCopyWith<$Res> get input;
}

/// @nodoc
class _$CreateCouponEventCopyWithImpl<$Res>
    implements $CreateCouponEventCopyWith<$Res> {
  _$CreateCouponEventCopyWithImpl(this._self, this._then);

  final CreateCouponEvent _self;
  final $Res Function(CreateCouponEvent) _then;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? input = null,
  }) {
    return _then(CreateCouponEvent(
      null == input
          ? _self.input
          : input // ignore: cast_nullable_to_non_nullable
              as CouponInput,
    ));
  }

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CouponInputCopyWith<$Res> get input {
    return $CouponInputCopyWith<$Res>(_self.input, (value) {
      return _then(_self.copyWith(input: value));
    });
  }
}

/// @nodoc

class UpdateCouponEvent implements CouponsEvent {
  const UpdateCouponEvent(this.coupon);

  final Coupon coupon;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateCouponEventCopyWith<UpdateCouponEvent> get copyWith =>
      _$UpdateCouponEventCopyWithImpl<UpdateCouponEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCouponEvent &&
            (identical(other.coupon, coupon) || other.coupon == coupon));
  }

  @override
  int get hashCode => Object.hash(runtimeType, coupon);

  @override
  String toString() {
    return 'CouponsEvent.update(coupon: $coupon)';
  }
}

/// @nodoc
abstract mixin class $UpdateCouponEventCopyWith<$Res>
    implements $CouponsEventCopyWith<$Res> {
  factory $UpdateCouponEventCopyWith(
          UpdateCouponEvent value, $Res Function(UpdateCouponEvent) _then) =
      _$UpdateCouponEventCopyWithImpl;
  @useResult
  $Res call({Coupon coupon});

  $CouponCopyWith<$Res> get coupon;
}

/// @nodoc
class _$UpdateCouponEventCopyWithImpl<$Res>
    implements $UpdateCouponEventCopyWith<$Res> {
  _$UpdateCouponEventCopyWithImpl(this._self, this._then);

  final UpdateCouponEvent _self;
  final $Res Function(UpdateCouponEvent) _then;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coupon = null,
  }) {
    return _then(UpdateCouponEvent(
      null == coupon
          ? _self.coupon
          : coupon // ignore: cast_nullable_to_non_nullable
              as Coupon,
    ));
  }

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CouponCopyWith<$Res> get coupon {
    return $CouponCopyWith<$Res>(_self.coupon, (value) {
      return _then(_self.copyWith(coupon: value));
    });
  }
}

/// @nodoc

class WatchUpdatedCouponsEvent implements CouponsEvent {
  const WatchUpdatedCouponsEvent(final List<Coupon> coupons)
      : _coupons = coupons;

  final List<Coupon> _coupons;
  List<Coupon> get coupons {
    if (_coupons is EqualUnmodifiableListView) return _coupons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_coupons);
  }

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchUpdatedCouponsEventCopyWith<WatchUpdatedCouponsEvent> get copyWith =>
      _$WatchUpdatedCouponsEventCopyWithImpl<WatchUpdatedCouponsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchUpdatedCouponsEvent &&
            const DeepCollectionEquality().equals(other._coupons, _coupons));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_coupons));

  @override
  String toString() {
    return 'CouponsEvent.watchUpdated(coupons: $coupons)';
  }
}

/// @nodoc
abstract mixin class $WatchUpdatedCouponsEventCopyWith<$Res>
    implements $CouponsEventCopyWith<$Res> {
  factory $WatchUpdatedCouponsEventCopyWith(WatchUpdatedCouponsEvent value,
          $Res Function(WatchUpdatedCouponsEvent) _then) =
      _$WatchUpdatedCouponsEventCopyWithImpl;
  @useResult
  $Res call({List<Coupon> coupons});
}

/// @nodoc
class _$WatchUpdatedCouponsEventCopyWithImpl<$Res>
    implements $WatchUpdatedCouponsEventCopyWith<$Res> {
  _$WatchUpdatedCouponsEventCopyWithImpl(this._self, this._then);

  final WatchUpdatedCouponsEvent _self;
  final $Res Function(WatchUpdatedCouponsEvent) _then;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coupons = null,
  }) {
    return _then(WatchUpdatedCouponsEvent(
      null == coupons
          ? _self._coupons
          : coupons // ignore: cast_nullable_to_non_nullable
              as List<Coupon>,
    ));
  }
}

/// @nodoc

class SetCouponActiveEvent implements CouponsEvent {
  const SetCouponActiveEvent({required this.id, required this.active});

  final int id;
  final bool active;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetCouponActiveEventCopyWith<SetCouponActiveEvent> get copyWith =>
      _$SetCouponActiveEventCopyWithImpl<SetCouponActiveEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetCouponActiveEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.active, active) || other.active == active));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, active);

  @override
  String toString() {
    return 'CouponsEvent.setActive(id: $id, active: $active)';
  }
}

/// @nodoc
abstract mixin class $SetCouponActiveEventCopyWith<$Res>
    implements $CouponsEventCopyWith<$Res> {
  factory $SetCouponActiveEventCopyWith(SetCouponActiveEvent value,
          $Res Function(SetCouponActiveEvent) _then) =
      _$SetCouponActiveEventCopyWithImpl;
  @useResult
  $Res call({int id, bool active});
}

/// @nodoc
class _$SetCouponActiveEventCopyWithImpl<$Res>
    implements $SetCouponActiveEventCopyWith<$Res> {
  _$SetCouponActiveEventCopyWithImpl(this._self, this._then);

  final SetCouponActiveEvent _self;
  final $Res Function(SetCouponActiveEvent) _then;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? active = null,
  }) {
    return _then(SetCouponActiveEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      active: null == active
          ? _self.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class WatchFailedCouponsEvent implements CouponsEvent {
  const WatchFailedCouponsEvent(this.message);

  final String message;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchFailedCouponsEventCopyWith<WatchFailedCouponsEvent> get copyWith =>
      _$WatchFailedCouponsEventCopyWithImpl<WatchFailedCouponsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchFailedCouponsEvent &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CouponsEvent.watchFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $WatchFailedCouponsEventCopyWith<$Res>
    implements $CouponsEventCopyWith<$Res> {
  factory $WatchFailedCouponsEventCopyWith(WatchFailedCouponsEvent value,
          $Res Function(WatchFailedCouponsEvent) _then) =
      _$WatchFailedCouponsEventCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$WatchFailedCouponsEventCopyWithImpl<$Res>
    implements $WatchFailedCouponsEventCopyWith<$Res> {
  _$WatchFailedCouponsEventCopyWithImpl(this._self, this._then);

  final WatchFailedCouponsEvent _self;
  final $Res Function(WatchFailedCouponsEvent) _then;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(WatchFailedCouponsEvent(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class DeleteCouponEvent implements CouponsEvent {
  const DeleteCouponEvent(this.id);

  final int id;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteCouponEventCopyWith<DeleteCouponEvent> get copyWith =>
      _$DeleteCouponEventCopyWithImpl<DeleteCouponEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteCouponEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'CouponsEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeleteCouponEventCopyWith<$Res>
    implements $CouponsEventCopyWith<$Res> {
  factory $DeleteCouponEventCopyWith(
          DeleteCouponEvent value, $Res Function(DeleteCouponEvent) _then) =
      _$DeleteCouponEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteCouponEventCopyWithImpl<$Res>
    implements $DeleteCouponEventCopyWith<$Res> {
  _$DeleteCouponEventCopyWithImpl(this._self, this._then);

  final DeleteCouponEvent _self;
  final $Res Function(DeleteCouponEvent) _then;

  /// Create a copy of CouponsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeleteCouponEvent(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ClearSelectedCouponEvent implements CouponsEvent {
  const ClearSelectedCouponEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearSelectedCouponEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponsEvent.clearSelected()';
  }
}

/// @nodoc

class ClearCouponsMessageEvent implements CouponsEvent {
  const ClearCouponsMessageEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearCouponsMessageEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponsEvent.clearMessage()';
  }
}

// dart format on
