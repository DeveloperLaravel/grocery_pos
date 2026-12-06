// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_lists_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PriceListsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PriceListsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PriceListsEvent()';
  }
}

/// @nodoc
class $PriceListsEventCopyWith<$Res> {
  $PriceListsEventCopyWith(
      PriceListsEvent _, $Res Function(PriceListsEvent) __);
}

/// Adds pattern-matching-related methods to [PriceListsEvent].
extension PriceListsEventPatterns on PriceListsEvent {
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
    TResult Function(LoadPriceLists value)? load,
    TResult Function(WatchPriceListsEvent value)? watch,
    TResult Function(SearchPriceListsEvent value)? search,
    TResult Function(GetPriceListByIdEvent value)? getById,
    TResult Function(GetPriceListByCodeEvent value)? getByCode,
    TResult Function(GetDefaultPriceListEvent value)? getDefault,
    TResult Function(GetActivePriceListsEvent value)? getActive,
    TResult Function(GetPriceListsByCustomerEvent value)? getByCustomer,
    TResult Function(CreatePriceListEvent value)? create,
    TResult Function(UpdatePriceListEvent value)? update,
    TResult Function(SetDefaultPriceListEvent value)? setDefault,
    TResult Function(SetPriceListActiveEvent value)? setActive,
    TResult Function(DeletePriceListEvent value)? delete,
    TResult Function(PriceListsStreamUpdatedEvent value)? streamUpdated,
    TResult Function(PriceListsStreamErrorEvent value)? streamError,
    TResult Function(ClearPriceListsMessagesEvent value)? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceLists() when load != null:
        return load(_that);
      case WatchPriceListsEvent() when watch != null:
        return watch(_that);
      case SearchPriceListsEvent() when search != null:
        return search(_that);
      case GetPriceListByIdEvent() when getById != null:
        return getById(_that);
      case GetPriceListByCodeEvent() when getByCode != null:
        return getByCode(_that);
      case GetDefaultPriceListEvent() when getDefault != null:
        return getDefault(_that);
      case GetActivePriceListsEvent() when getActive != null:
        return getActive(_that);
      case GetPriceListsByCustomerEvent() when getByCustomer != null:
        return getByCustomer(_that);
      case CreatePriceListEvent() when create != null:
        return create(_that);
      case UpdatePriceListEvent() when update != null:
        return update(_that);
      case SetDefaultPriceListEvent() when setDefault != null:
        return setDefault(_that);
      case SetPriceListActiveEvent() when setActive != null:
        return setActive(_that);
      case DeletePriceListEvent() when delete != null:
        return delete(_that);
      case PriceListsStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(_that);
      case PriceListsStreamErrorEvent() when streamError != null:
        return streamError(_that);
      case ClearPriceListsMessagesEvent() when clearMessages != null:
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
    required TResult Function(LoadPriceLists value) load,
    required TResult Function(WatchPriceListsEvent value) watch,
    required TResult Function(SearchPriceListsEvent value) search,
    required TResult Function(GetPriceListByIdEvent value) getById,
    required TResult Function(GetPriceListByCodeEvent value) getByCode,
    required TResult Function(GetDefaultPriceListEvent value) getDefault,
    required TResult Function(GetActivePriceListsEvent value) getActive,
    required TResult Function(GetPriceListsByCustomerEvent value) getByCustomer,
    required TResult Function(CreatePriceListEvent value) create,
    required TResult Function(UpdatePriceListEvent value) update,
    required TResult Function(SetDefaultPriceListEvent value) setDefault,
    required TResult Function(SetPriceListActiveEvent value) setActive,
    required TResult Function(DeletePriceListEvent value) delete,
    required TResult Function(PriceListsStreamUpdatedEvent value) streamUpdated,
    required TResult Function(PriceListsStreamErrorEvent value) streamError,
    required TResult Function(ClearPriceListsMessagesEvent value) clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceLists():
        return load(_that);
      case WatchPriceListsEvent():
        return watch(_that);
      case SearchPriceListsEvent():
        return search(_that);
      case GetPriceListByIdEvent():
        return getById(_that);
      case GetPriceListByCodeEvent():
        return getByCode(_that);
      case GetDefaultPriceListEvent():
        return getDefault(_that);
      case GetActivePriceListsEvent():
        return getActive(_that);
      case GetPriceListsByCustomerEvent():
        return getByCustomer(_that);
      case CreatePriceListEvent():
        return create(_that);
      case UpdatePriceListEvent():
        return update(_that);
      case SetDefaultPriceListEvent():
        return setDefault(_that);
      case SetPriceListActiveEvent():
        return setActive(_that);
      case DeletePriceListEvent():
        return delete(_that);
      case PriceListsStreamUpdatedEvent():
        return streamUpdated(_that);
      case PriceListsStreamErrorEvent():
        return streamError(_that);
      case ClearPriceListsMessagesEvent():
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
    TResult? Function(LoadPriceLists value)? load,
    TResult? Function(WatchPriceListsEvent value)? watch,
    TResult? Function(SearchPriceListsEvent value)? search,
    TResult? Function(GetPriceListByIdEvent value)? getById,
    TResult? Function(GetPriceListByCodeEvent value)? getByCode,
    TResult? Function(GetDefaultPriceListEvent value)? getDefault,
    TResult? Function(GetActivePriceListsEvent value)? getActive,
    TResult? Function(GetPriceListsByCustomerEvent value)? getByCustomer,
    TResult? Function(CreatePriceListEvent value)? create,
    TResult? Function(UpdatePriceListEvent value)? update,
    TResult? Function(SetDefaultPriceListEvent value)? setDefault,
    TResult? Function(SetPriceListActiveEvent value)? setActive,
    TResult? Function(DeletePriceListEvent value)? delete,
    TResult? Function(PriceListsStreamUpdatedEvent value)? streamUpdated,
    TResult? Function(PriceListsStreamErrorEvent value)? streamError,
    TResult? Function(ClearPriceListsMessagesEvent value)? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceLists() when load != null:
        return load(_that);
      case WatchPriceListsEvent() when watch != null:
        return watch(_that);
      case SearchPriceListsEvent() when search != null:
        return search(_that);
      case GetPriceListByIdEvent() when getById != null:
        return getById(_that);
      case GetPriceListByCodeEvent() when getByCode != null:
        return getByCode(_that);
      case GetDefaultPriceListEvent() when getDefault != null:
        return getDefault(_that);
      case GetActivePriceListsEvent() when getActive != null:
        return getActive(_that);
      case GetPriceListsByCustomerEvent() when getByCustomer != null:
        return getByCustomer(_that);
      case CreatePriceListEvent() when create != null:
        return create(_that);
      case UpdatePriceListEvent() when update != null:
        return update(_that);
      case SetDefaultPriceListEvent() when setDefault != null:
        return setDefault(_that);
      case SetPriceListActiveEvent() when setActive != null:
        return setActive(_that);
      case DeletePriceListEvent() when delete != null:
        return delete(_that);
      case PriceListsStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(_that);
      case PriceListsStreamErrorEvent() when streamError != null:
        return streamError(_that);
      case ClearPriceListsMessagesEvent() when clearMessages != null:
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
    TResult Function()? load,
    TResult Function()? watch,
    TResult Function(String query)? search,
    TResult Function(int id)? getById,
    TResult Function(String code)? getByCode,
    TResult Function()? getDefault,
    TResult Function()? getActive,
    TResult Function(int customerId)? getByCustomer,
    TResult Function(PriceList priceList)? create,
    TResult Function(int id, PriceList priceList)? update,
    TResult Function(int id)? setDefault,
    TResult Function(int id, bool active)? setActive,
    TResult Function(int id)? delete,
    TResult Function(List<PriceList> lists)? streamUpdated,
    TResult Function(String message)? streamError,
    TResult Function()? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceLists() when load != null:
        return load();
      case WatchPriceListsEvent() when watch != null:
        return watch();
      case SearchPriceListsEvent() when search != null:
        return search(_that.query);
      case GetPriceListByIdEvent() when getById != null:
        return getById(_that.id);
      case GetPriceListByCodeEvent() when getByCode != null:
        return getByCode(_that.code);
      case GetDefaultPriceListEvent() when getDefault != null:
        return getDefault();
      case GetActivePriceListsEvent() when getActive != null:
        return getActive();
      case GetPriceListsByCustomerEvent() when getByCustomer != null:
        return getByCustomer(_that.customerId);
      case CreatePriceListEvent() when create != null:
        return create(_that.priceList);
      case UpdatePriceListEvent() when update != null:
        return update(_that.id, _that.priceList);
      case SetDefaultPriceListEvent() when setDefault != null:
        return setDefault(_that.id);
      case SetPriceListActiveEvent() when setActive != null:
        return setActive(_that.id, _that.active);
      case DeletePriceListEvent() when delete != null:
        return delete(_that.id);
      case PriceListsStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(_that.lists);
      case PriceListsStreamErrorEvent() when streamError != null:
        return streamError(_that.message);
      case ClearPriceListsMessagesEvent() when clearMessages != null:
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
    required TResult Function() load,
    required TResult Function() watch,
    required TResult Function(String query) search,
    required TResult Function(int id) getById,
    required TResult Function(String code) getByCode,
    required TResult Function() getDefault,
    required TResult Function() getActive,
    required TResult Function(int customerId) getByCustomer,
    required TResult Function(PriceList priceList) create,
    required TResult Function(int id, PriceList priceList) update,
    required TResult Function(int id) setDefault,
    required TResult Function(int id, bool active) setActive,
    required TResult Function(int id) delete,
    required TResult Function(List<PriceList> lists) streamUpdated,
    required TResult Function(String message) streamError,
    required TResult Function() clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceLists():
        return load();
      case WatchPriceListsEvent():
        return watch();
      case SearchPriceListsEvent():
        return search(_that.query);
      case GetPriceListByIdEvent():
        return getById(_that.id);
      case GetPriceListByCodeEvent():
        return getByCode(_that.code);
      case GetDefaultPriceListEvent():
        return getDefault();
      case GetActivePriceListsEvent():
        return getActive();
      case GetPriceListsByCustomerEvent():
        return getByCustomer(_that.customerId);
      case CreatePriceListEvent():
        return create(_that.priceList);
      case UpdatePriceListEvent():
        return update(_that.id, _that.priceList);
      case SetDefaultPriceListEvent():
        return setDefault(_that.id);
      case SetPriceListActiveEvent():
        return setActive(_that.id, _that.active);
      case DeletePriceListEvent():
        return delete(_that.id);
      case PriceListsStreamUpdatedEvent():
        return streamUpdated(_that.lists);
      case PriceListsStreamErrorEvent():
        return streamError(_that.message);
      case ClearPriceListsMessagesEvent():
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
    TResult? Function()? load,
    TResult? Function()? watch,
    TResult? Function(String query)? search,
    TResult? Function(int id)? getById,
    TResult? Function(String code)? getByCode,
    TResult? Function()? getDefault,
    TResult? Function()? getActive,
    TResult? Function(int customerId)? getByCustomer,
    TResult? Function(PriceList priceList)? create,
    TResult? Function(int id, PriceList priceList)? update,
    TResult? Function(int id)? setDefault,
    TResult? Function(int id, bool active)? setActive,
    TResult? Function(int id)? delete,
    TResult? Function(List<PriceList> lists)? streamUpdated,
    TResult? Function(String message)? streamError,
    TResult? Function()? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceLists() when load != null:
        return load();
      case WatchPriceListsEvent() when watch != null:
        return watch();
      case SearchPriceListsEvent() when search != null:
        return search(_that.query);
      case GetPriceListByIdEvent() when getById != null:
        return getById(_that.id);
      case GetPriceListByCodeEvent() when getByCode != null:
        return getByCode(_that.code);
      case GetDefaultPriceListEvent() when getDefault != null:
        return getDefault();
      case GetActivePriceListsEvent() when getActive != null:
        return getActive();
      case GetPriceListsByCustomerEvent() when getByCustomer != null:
        return getByCustomer(_that.customerId);
      case CreatePriceListEvent() when create != null:
        return create(_that.priceList);
      case UpdatePriceListEvent() when update != null:
        return update(_that.id, _that.priceList);
      case SetDefaultPriceListEvent() when setDefault != null:
        return setDefault(_that.id);
      case SetPriceListActiveEvent() when setActive != null:
        return setActive(_that.id, _that.active);
      case DeletePriceListEvent() when delete != null:
        return delete(_that.id);
      case PriceListsStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(_that.lists);
      case PriceListsStreamErrorEvent() when streamError != null:
        return streamError(_that.message);
      case ClearPriceListsMessagesEvent() when clearMessages != null:
        return clearMessages();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadPriceLists implements PriceListsEvent {
  const LoadPriceLists();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadPriceLists);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PriceListsEvent.load()';
  }
}

/// @nodoc

class WatchPriceListsEvent implements PriceListsEvent {
  const WatchPriceListsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchPriceListsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PriceListsEvent.watch()';
  }
}

/// @nodoc

class SearchPriceListsEvent implements PriceListsEvent {
  const SearchPriceListsEvent({required this.query});

  final String query;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchPriceListsEventCopyWith<SearchPriceListsEvent> get copyWith =>
      _$SearchPriceListsEventCopyWithImpl<SearchPriceListsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchPriceListsEvent &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  @override
  String toString() {
    return 'PriceListsEvent.search(query: $query)';
  }
}

/// @nodoc
abstract mixin class $SearchPriceListsEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $SearchPriceListsEventCopyWith(SearchPriceListsEvent value,
          $Res Function(SearchPriceListsEvent) _then) =
      _$SearchPriceListsEventCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class _$SearchPriceListsEventCopyWithImpl<$Res>
    implements $SearchPriceListsEventCopyWith<$Res> {
  _$SearchPriceListsEventCopyWithImpl(this._self, this._then);

  final SearchPriceListsEvent _self;
  final $Res Function(SearchPriceListsEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(SearchPriceListsEvent(
      query: null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class GetPriceListByIdEvent implements PriceListsEvent {
  const GetPriceListByIdEvent({required this.id});

  final int id;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetPriceListByIdEventCopyWith<GetPriceListByIdEvent> get copyWith =>
      _$GetPriceListByIdEventCopyWithImpl<GetPriceListByIdEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetPriceListByIdEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PriceListsEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetPriceListByIdEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $GetPriceListByIdEventCopyWith(GetPriceListByIdEvent value,
          $Res Function(GetPriceListByIdEvent) _then) =
      _$GetPriceListByIdEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetPriceListByIdEventCopyWithImpl<$Res>
    implements $GetPriceListByIdEventCopyWith<$Res> {
  _$GetPriceListByIdEventCopyWithImpl(this._self, this._then);

  final GetPriceListByIdEvent _self;
  final $Res Function(GetPriceListByIdEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetPriceListByIdEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetPriceListByCodeEvent implements PriceListsEvent {
  const GetPriceListByCodeEvent({required this.code});

  final String code;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetPriceListByCodeEventCopyWith<GetPriceListByCodeEvent> get copyWith =>
      _$GetPriceListByCodeEventCopyWithImpl<GetPriceListByCodeEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetPriceListByCodeEvent &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @override
  String toString() {
    return 'PriceListsEvent.getByCode(code: $code)';
  }
}

/// @nodoc
abstract mixin class $GetPriceListByCodeEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $GetPriceListByCodeEventCopyWith(GetPriceListByCodeEvent value,
          $Res Function(GetPriceListByCodeEvent) _then) =
      _$GetPriceListByCodeEventCopyWithImpl;
  @useResult
  $Res call({String code});
}

/// @nodoc
class _$GetPriceListByCodeEventCopyWithImpl<$Res>
    implements $GetPriceListByCodeEventCopyWith<$Res> {
  _$GetPriceListByCodeEventCopyWithImpl(this._self, this._then);

  final GetPriceListByCodeEvent _self;
  final $Res Function(GetPriceListByCodeEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
  }) {
    return _then(GetPriceListByCodeEvent(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class GetDefaultPriceListEvent implements PriceListsEvent {
  const GetDefaultPriceListEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetDefaultPriceListEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PriceListsEvent.getDefault()';
  }
}

/// @nodoc

class GetActivePriceListsEvent implements PriceListsEvent {
  const GetActivePriceListsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetActivePriceListsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PriceListsEvent.getActive()';
  }
}

/// @nodoc

class GetPriceListsByCustomerEvent implements PriceListsEvent {
  const GetPriceListsByCustomerEvent({required this.customerId});

  final int customerId;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetPriceListsByCustomerEventCopyWith<GetPriceListsByCustomerEvent>
      get copyWith => _$GetPriceListsByCustomerEventCopyWithImpl<
          GetPriceListsByCustomerEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetPriceListsByCustomerEvent &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, customerId);

  @override
  String toString() {
    return 'PriceListsEvent.getByCustomer(customerId: $customerId)';
  }
}

/// @nodoc
abstract mixin class $GetPriceListsByCustomerEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $GetPriceListsByCustomerEventCopyWith(
          GetPriceListsByCustomerEvent value,
          $Res Function(GetPriceListsByCustomerEvent) _then) =
      _$GetPriceListsByCustomerEventCopyWithImpl;
  @useResult
  $Res call({int customerId});
}

/// @nodoc
class _$GetPriceListsByCustomerEventCopyWithImpl<$Res>
    implements $GetPriceListsByCustomerEventCopyWith<$Res> {
  _$GetPriceListsByCustomerEventCopyWithImpl(this._self, this._then);

  final GetPriceListsByCustomerEvent _self;
  final $Res Function(GetPriceListsByCustomerEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? customerId = null,
  }) {
    return _then(GetPriceListsByCustomerEvent(
      customerId: null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CreatePriceListEvent implements PriceListsEvent {
  const CreatePriceListEvent({required this.priceList});

  final PriceList priceList;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreatePriceListEventCopyWith<CreatePriceListEvent> get copyWith =>
      _$CreatePriceListEventCopyWithImpl<CreatePriceListEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreatePriceListEvent &&
            (identical(other.priceList, priceList) ||
                other.priceList == priceList));
  }

  @override
  int get hashCode => Object.hash(runtimeType, priceList);

  @override
  String toString() {
    return 'PriceListsEvent.create(priceList: $priceList)';
  }
}

/// @nodoc
abstract mixin class $CreatePriceListEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $CreatePriceListEventCopyWith(CreatePriceListEvent value,
          $Res Function(CreatePriceListEvent) _then) =
      _$CreatePriceListEventCopyWithImpl;
  @useResult
  $Res call({PriceList priceList});

  $PriceListCopyWith<$Res> get priceList;
}

/// @nodoc
class _$CreatePriceListEventCopyWithImpl<$Res>
    implements $CreatePriceListEventCopyWith<$Res> {
  _$CreatePriceListEventCopyWithImpl(this._self, this._then);

  final CreatePriceListEvent _self;
  final $Res Function(CreatePriceListEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? priceList = null,
  }) {
    return _then(CreatePriceListEvent(
      priceList: null == priceList
          ? _self.priceList
          : priceList // ignore: cast_nullable_to_non_nullable
              as PriceList,
    ));
  }

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListCopyWith<$Res> get priceList {
    return $PriceListCopyWith<$Res>(_self.priceList, (value) {
      return _then(_self.copyWith(priceList: value));
    });
  }
}

/// @nodoc

class UpdatePriceListEvent implements PriceListsEvent {
  const UpdatePriceListEvent({required this.id, required this.priceList});

  final int id;
  final PriceList priceList;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePriceListEventCopyWith<UpdatePriceListEvent> get copyWith =>
      _$UpdatePriceListEventCopyWithImpl<UpdatePriceListEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePriceListEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.priceList, priceList) ||
                other.priceList == priceList));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, priceList);

  @override
  String toString() {
    return 'PriceListsEvent.update(id: $id, priceList: $priceList)';
  }
}

/// @nodoc
abstract mixin class $UpdatePriceListEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $UpdatePriceListEventCopyWith(UpdatePriceListEvent value,
          $Res Function(UpdatePriceListEvent) _then) =
      _$UpdatePriceListEventCopyWithImpl;
  @useResult
  $Res call({int id, PriceList priceList});

  $PriceListCopyWith<$Res> get priceList;
}

/// @nodoc
class _$UpdatePriceListEventCopyWithImpl<$Res>
    implements $UpdatePriceListEventCopyWith<$Res> {
  _$UpdatePriceListEventCopyWithImpl(this._self, this._then);

  final UpdatePriceListEvent _self;
  final $Res Function(UpdatePriceListEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? priceList = null,
  }) {
    return _then(UpdatePriceListEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      priceList: null == priceList
          ? _self.priceList
          : priceList // ignore: cast_nullable_to_non_nullable
              as PriceList,
    ));
  }

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListCopyWith<$Res> get priceList {
    return $PriceListCopyWith<$Res>(_self.priceList, (value) {
      return _then(_self.copyWith(priceList: value));
    });
  }
}

/// @nodoc

class SetDefaultPriceListEvent implements PriceListsEvent {
  const SetDefaultPriceListEvent({required this.id});

  final int id;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetDefaultPriceListEventCopyWith<SetDefaultPriceListEvent> get copyWith =>
      _$SetDefaultPriceListEventCopyWithImpl<SetDefaultPriceListEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetDefaultPriceListEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PriceListsEvent.setDefault(id: $id)';
  }
}

/// @nodoc
abstract mixin class $SetDefaultPriceListEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $SetDefaultPriceListEventCopyWith(SetDefaultPriceListEvent value,
          $Res Function(SetDefaultPriceListEvent) _then) =
      _$SetDefaultPriceListEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$SetDefaultPriceListEventCopyWithImpl<$Res>
    implements $SetDefaultPriceListEventCopyWith<$Res> {
  _$SetDefaultPriceListEventCopyWithImpl(this._self, this._then);

  final SetDefaultPriceListEvent _self;
  final $Res Function(SetDefaultPriceListEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(SetDefaultPriceListEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class SetPriceListActiveEvent implements PriceListsEvent {
  const SetPriceListActiveEvent({required this.id, required this.active});

  final int id;
  final bool active;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetPriceListActiveEventCopyWith<SetPriceListActiveEvent> get copyWith =>
      _$SetPriceListActiveEventCopyWithImpl<SetPriceListActiveEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetPriceListActiveEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.active, active) || other.active == active));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, active);

  @override
  String toString() {
    return 'PriceListsEvent.setActive(id: $id, active: $active)';
  }
}

/// @nodoc
abstract mixin class $SetPriceListActiveEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $SetPriceListActiveEventCopyWith(SetPriceListActiveEvent value,
          $Res Function(SetPriceListActiveEvent) _then) =
      _$SetPriceListActiveEventCopyWithImpl;
  @useResult
  $Res call({int id, bool active});
}

/// @nodoc
class _$SetPriceListActiveEventCopyWithImpl<$Res>
    implements $SetPriceListActiveEventCopyWith<$Res> {
  _$SetPriceListActiveEventCopyWithImpl(this._self, this._then);

  final SetPriceListActiveEvent _self;
  final $Res Function(SetPriceListActiveEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? active = null,
  }) {
    return _then(SetPriceListActiveEvent(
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

class DeletePriceListEvent implements PriceListsEvent {
  const DeletePriceListEvent({required this.id});

  final int id;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeletePriceListEventCopyWith<DeletePriceListEvent> get copyWith =>
      _$DeletePriceListEventCopyWithImpl<DeletePriceListEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeletePriceListEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PriceListsEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeletePriceListEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $DeletePriceListEventCopyWith(DeletePriceListEvent value,
          $Res Function(DeletePriceListEvent) _then) =
      _$DeletePriceListEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeletePriceListEventCopyWithImpl<$Res>
    implements $DeletePriceListEventCopyWith<$Res> {
  _$DeletePriceListEventCopyWithImpl(this._self, this._then);

  final DeletePriceListEvent _self;
  final $Res Function(DeletePriceListEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeletePriceListEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PriceListsStreamUpdatedEvent implements PriceListsEvent {
  const PriceListsStreamUpdatedEvent({required final List<PriceList> lists})
      : _lists = lists;

  final List<PriceList> _lists;
  List<PriceList> get lists {
    if (_lists is EqualUnmodifiableListView) return _lists;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lists);
  }

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PriceListsStreamUpdatedEventCopyWith<PriceListsStreamUpdatedEvent>
      get copyWith => _$PriceListsStreamUpdatedEventCopyWithImpl<
          PriceListsStreamUpdatedEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PriceListsStreamUpdatedEvent &&
            const DeepCollectionEquality().equals(other._lists, _lists));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_lists));

  @override
  String toString() {
    return 'PriceListsEvent.streamUpdated(lists: $lists)';
  }
}

/// @nodoc
abstract mixin class $PriceListsStreamUpdatedEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $PriceListsStreamUpdatedEventCopyWith(
          PriceListsStreamUpdatedEvent value,
          $Res Function(PriceListsStreamUpdatedEvent) _then) =
      _$PriceListsStreamUpdatedEventCopyWithImpl;
  @useResult
  $Res call({List<PriceList> lists});
}

/// @nodoc
class _$PriceListsStreamUpdatedEventCopyWithImpl<$Res>
    implements $PriceListsStreamUpdatedEventCopyWith<$Res> {
  _$PriceListsStreamUpdatedEventCopyWithImpl(this._self, this._then);

  final PriceListsStreamUpdatedEvent _self;
  final $Res Function(PriceListsStreamUpdatedEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lists = null,
  }) {
    return _then(PriceListsStreamUpdatedEvent(
      lists: null == lists
          ? _self._lists
          : lists // ignore: cast_nullable_to_non_nullable
              as List<PriceList>,
    ));
  }
}

/// @nodoc

class PriceListsStreamErrorEvent implements PriceListsEvent {
  const PriceListsStreamErrorEvent({required this.message});

  final String message;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PriceListsStreamErrorEventCopyWith<PriceListsStreamErrorEvent>
      get copyWith =>
          _$PriceListsStreamErrorEventCopyWithImpl<PriceListsStreamErrorEvent>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PriceListsStreamErrorEvent &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'PriceListsEvent.streamError(message: $message)';
  }
}

/// @nodoc
abstract mixin class $PriceListsStreamErrorEventCopyWith<$Res>
    implements $PriceListsEventCopyWith<$Res> {
  factory $PriceListsStreamErrorEventCopyWith(PriceListsStreamErrorEvent value,
          $Res Function(PriceListsStreamErrorEvent) _then) =
      _$PriceListsStreamErrorEventCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$PriceListsStreamErrorEventCopyWithImpl<$Res>
    implements $PriceListsStreamErrorEventCopyWith<$Res> {
  _$PriceListsStreamErrorEventCopyWithImpl(this._self, this._then);

  final PriceListsStreamErrorEvent _self;
  final $Res Function(PriceListsStreamErrorEvent) _then;

  /// Create a copy of PriceListsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(PriceListsStreamErrorEvent(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ClearPriceListsMessagesEvent implements PriceListsEvent {
  const ClearPriceListsMessagesEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClearPriceListsMessagesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PriceListsEvent.clearMessages()';
  }
}

// dart format on
