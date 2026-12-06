// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_list_items_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PriceListItemsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PriceListItemsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PriceListItemsEvent()';
  }
}

/// @nodoc
class $PriceListItemsEventCopyWith<$Res> {
  $PriceListItemsEventCopyWith(
      PriceListItemsEvent _, $Res Function(PriceListItemsEvent) __);
}

/// Adds pattern-matching-related methods to [PriceListItemsEvent].
extension PriceListItemsEventPatterns on PriceListItemsEvent {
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
    TResult Function(LoadPriceListItems value)? load,
    TResult Function(WatchPriceListItemsEvent value)? watch,
    TResult Function(GetPriceListItemsByListEvent value)? getByPriceList,
    TResult Function(WatchPriceListItemsByListEvent value)? watchByPriceList,
    TResult Function(GetPriceListItemsByProductEvent value)? getByProduct,
    TResult Function(GetPriceListItemByIdEvent value)? getById,
    TResult Function(GetApplicablePriceEvent value)? getApplicablePrice,
    TResult Function(CheckPriceListItemExistsEvent value)? checkExists,
    TResult Function(CreatePriceListItemEvent value)? create,
    TResult Function(UpdatePriceListItemEvent value)? update,
    TResult Function(SetPriceListItemActiveEvent value)? setActive,
    TResult Function(DeletePriceListItemEvent value)? delete,
    TResult Function(DeletePriceListItemsByListEvent value)? deleteByPriceList,
    TResult Function(PriceListItemsStreamUpdatedEvent value)? streamUpdated,
    TResult Function(ClearPriceListItemsMessagesEvent value)? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceListItems() when load != null:
        return load(_that);
      case WatchPriceListItemsEvent() when watch != null:
        return watch(_that);
      case GetPriceListItemsByListEvent() when getByPriceList != null:
        return getByPriceList(_that);
      case WatchPriceListItemsByListEvent() when watchByPriceList != null:
        return watchByPriceList(_that);
      case GetPriceListItemsByProductEvent() when getByProduct != null:
        return getByProduct(_that);
      case GetPriceListItemByIdEvent() when getById != null:
        return getById(_that);
      case GetApplicablePriceEvent() when getApplicablePrice != null:
        return getApplicablePrice(_that);
      case CheckPriceListItemExistsEvent() when checkExists != null:
        return checkExists(_that);
      case CreatePriceListItemEvent() when create != null:
        return create(_that);
      case UpdatePriceListItemEvent() when update != null:
        return update(_that);
      case SetPriceListItemActiveEvent() when setActive != null:
        return setActive(_that);
      case DeletePriceListItemEvent() when delete != null:
        return delete(_that);
      case DeletePriceListItemsByListEvent() when deleteByPriceList != null:
        return deleteByPriceList(_that);
      case PriceListItemsStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(_that);
      case ClearPriceListItemsMessagesEvent() when clearMessages != null:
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
    required TResult Function(LoadPriceListItems value) load,
    required TResult Function(WatchPriceListItemsEvent value) watch,
    required TResult Function(GetPriceListItemsByListEvent value)
        getByPriceList,
    required TResult Function(WatchPriceListItemsByListEvent value)
        watchByPriceList,
    required TResult Function(GetPriceListItemsByProductEvent value)
        getByProduct,
    required TResult Function(GetPriceListItemByIdEvent value) getById,
    required TResult Function(GetApplicablePriceEvent value) getApplicablePrice,
    required TResult Function(CheckPriceListItemExistsEvent value) checkExists,
    required TResult Function(CreatePriceListItemEvent value) create,
    required TResult Function(UpdatePriceListItemEvent value) update,
    required TResult Function(SetPriceListItemActiveEvent value) setActive,
    required TResult Function(DeletePriceListItemEvent value) delete,
    required TResult Function(DeletePriceListItemsByListEvent value)
        deleteByPriceList,
    required TResult Function(PriceListItemsStreamUpdatedEvent value)
        streamUpdated,
    required TResult Function(ClearPriceListItemsMessagesEvent value)
        clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceListItems():
        return load(_that);
      case WatchPriceListItemsEvent():
        return watch(_that);
      case GetPriceListItemsByListEvent():
        return getByPriceList(_that);
      case WatchPriceListItemsByListEvent():
        return watchByPriceList(_that);
      case GetPriceListItemsByProductEvent():
        return getByProduct(_that);
      case GetPriceListItemByIdEvent():
        return getById(_that);
      case GetApplicablePriceEvent():
        return getApplicablePrice(_that);
      case CheckPriceListItemExistsEvent():
        return checkExists(_that);
      case CreatePriceListItemEvent():
        return create(_that);
      case UpdatePriceListItemEvent():
        return update(_that);
      case SetPriceListItemActiveEvent():
        return setActive(_that);
      case DeletePriceListItemEvent():
        return delete(_that);
      case DeletePriceListItemsByListEvent():
        return deleteByPriceList(_that);
      case PriceListItemsStreamUpdatedEvent():
        return streamUpdated(_that);
      case ClearPriceListItemsMessagesEvent():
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
    TResult? Function(LoadPriceListItems value)? load,
    TResult? Function(WatchPriceListItemsEvent value)? watch,
    TResult? Function(GetPriceListItemsByListEvent value)? getByPriceList,
    TResult? Function(WatchPriceListItemsByListEvent value)? watchByPriceList,
    TResult? Function(GetPriceListItemsByProductEvent value)? getByProduct,
    TResult? Function(GetPriceListItemByIdEvent value)? getById,
    TResult? Function(GetApplicablePriceEvent value)? getApplicablePrice,
    TResult? Function(CheckPriceListItemExistsEvent value)? checkExists,
    TResult? Function(CreatePriceListItemEvent value)? create,
    TResult? Function(UpdatePriceListItemEvent value)? update,
    TResult? Function(SetPriceListItemActiveEvent value)? setActive,
    TResult? Function(DeletePriceListItemEvent value)? delete,
    TResult? Function(DeletePriceListItemsByListEvent value)? deleteByPriceList,
    TResult? Function(PriceListItemsStreamUpdatedEvent value)? streamUpdated,
    TResult? Function(ClearPriceListItemsMessagesEvent value)? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceListItems() when load != null:
        return load(_that);
      case WatchPriceListItemsEvent() when watch != null:
        return watch(_that);
      case GetPriceListItemsByListEvent() when getByPriceList != null:
        return getByPriceList(_that);
      case WatchPriceListItemsByListEvent() when watchByPriceList != null:
        return watchByPriceList(_that);
      case GetPriceListItemsByProductEvent() when getByProduct != null:
        return getByProduct(_that);
      case GetPriceListItemByIdEvent() when getById != null:
        return getById(_that);
      case GetApplicablePriceEvent() when getApplicablePrice != null:
        return getApplicablePrice(_that);
      case CheckPriceListItemExistsEvent() when checkExists != null:
        return checkExists(_that);
      case CreatePriceListItemEvent() when create != null:
        return create(_that);
      case UpdatePriceListItemEvent() when update != null:
        return update(_that);
      case SetPriceListItemActiveEvent() when setActive != null:
        return setActive(_that);
      case DeletePriceListItemEvent() when delete != null:
        return delete(_that);
      case DeletePriceListItemsByListEvent() when deleteByPriceList != null:
        return deleteByPriceList(_that);
      case PriceListItemsStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(_that);
      case ClearPriceListItemsMessagesEvent() when clearMessages != null:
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
    TResult Function(int priceListId)? getByPriceList,
    TResult Function(int priceListId)? watchByPriceList,
    TResult Function(int productId)? getByProduct,
    TResult Function(int id)? getById,
    TResult Function(int priceListId, int productId, double quantity,
            int? productUnitId)?
        getApplicablePrice,
    TResult Function(int priceListId, int productId, int? productUnitId)?
        checkExists,
    TResult Function(PriceListItem item)? create,
    TResult Function(int id, PriceListItem item)? update,
    TResult Function(int id, bool active)? setActive,
    TResult Function(int id)? delete,
    TResult Function(int priceListId)? deleteByPriceList,
    TResult Function(List<PriceListItem> items)? streamUpdated,
    TResult Function()? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceListItems() when load != null:
        return load();
      case WatchPriceListItemsEvent() when watch != null:
        return watch();
      case GetPriceListItemsByListEvent() when getByPriceList != null:
        return getByPriceList(_that.priceListId);
      case WatchPriceListItemsByListEvent() when watchByPriceList != null:
        return watchByPriceList(_that.priceListId);
      case GetPriceListItemsByProductEvent() when getByProduct != null:
        return getByProduct(_that.productId);
      case GetPriceListItemByIdEvent() when getById != null:
        return getById(_that.id);
      case GetApplicablePriceEvent() when getApplicablePrice != null:
        return getApplicablePrice(_that.priceListId, _that.productId,
            _that.quantity, _that.productUnitId);
      case CheckPriceListItemExistsEvent() when checkExists != null:
        return checkExists(
            _that.priceListId, _that.productId, _that.productUnitId);
      case CreatePriceListItemEvent() when create != null:
        return create(_that.item);
      case UpdatePriceListItemEvent() when update != null:
        return update(_that.id, _that.item);
      case SetPriceListItemActiveEvent() when setActive != null:
        return setActive(_that.id, _that.active);
      case DeletePriceListItemEvent() when delete != null:
        return delete(_that.id);
      case DeletePriceListItemsByListEvent() when deleteByPriceList != null:
        return deleteByPriceList(_that.priceListId);
      case PriceListItemsStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(_that.items);
      case ClearPriceListItemsMessagesEvent() when clearMessages != null:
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
    required TResult Function(int priceListId) getByPriceList,
    required TResult Function(int priceListId) watchByPriceList,
    required TResult Function(int productId) getByProduct,
    required TResult Function(int id) getById,
    required TResult Function(
            int priceListId, int productId, double quantity, int? productUnitId)
        getApplicablePrice,
    required TResult Function(
            int priceListId, int productId, int? productUnitId)
        checkExists,
    required TResult Function(PriceListItem item) create,
    required TResult Function(int id, PriceListItem item) update,
    required TResult Function(int id, bool active) setActive,
    required TResult Function(int id) delete,
    required TResult Function(int priceListId) deleteByPriceList,
    required TResult Function(List<PriceListItem> items) streamUpdated,
    required TResult Function() clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceListItems():
        return load();
      case WatchPriceListItemsEvent():
        return watch();
      case GetPriceListItemsByListEvent():
        return getByPriceList(_that.priceListId);
      case WatchPriceListItemsByListEvent():
        return watchByPriceList(_that.priceListId);
      case GetPriceListItemsByProductEvent():
        return getByProduct(_that.productId);
      case GetPriceListItemByIdEvent():
        return getById(_that.id);
      case GetApplicablePriceEvent():
        return getApplicablePrice(_that.priceListId, _that.productId,
            _that.quantity, _that.productUnitId);
      case CheckPriceListItemExistsEvent():
        return checkExists(
            _that.priceListId, _that.productId, _that.productUnitId);
      case CreatePriceListItemEvent():
        return create(_that.item);
      case UpdatePriceListItemEvent():
        return update(_that.id, _that.item);
      case SetPriceListItemActiveEvent():
        return setActive(_that.id, _that.active);
      case DeletePriceListItemEvent():
        return delete(_that.id);
      case DeletePriceListItemsByListEvent():
        return deleteByPriceList(_that.priceListId);
      case PriceListItemsStreamUpdatedEvent():
        return streamUpdated(_that.items);
      case ClearPriceListItemsMessagesEvent():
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
    TResult? Function(int priceListId)? getByPriceList,
    TResult? Function(int priceListId)? watchByPriceList,
    TResult? Function(int productId)? getByProduct,
    TResult? Function(int id)? getById,
    TResult? Function(int priceListId, int productId, double quantity,
            int? productUnitId)?
        getApplicablePrice,
    TResult? Function(int priceListId, int productId, int? productUnitId)?
        checkExists,
    TResult? Function(PriceListItem item)? create,
    TResult? Function(int id, PriceListItem item)? update,
    TResult? Function(int id, bool active)? setActive,
    TResult? Function(int id)? delete,
    TResult? Function(int priceListId)? deleteByPriceList,
    TResult? Function(List<PriceListItem> items)? streamUpdated,
    TResult? Function()? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPriceListItems() when load != null:
        return load();
      case WatchPriceListItemsEvent() when watch != null:
        return watch();
      case GetPriceListItemsByListEvent() when getByPriceList != null:
        return getByPriceList(_that.priceListId);
      case WatchPriceListItemsByListEvent() when watchByPriceList != null:
        return watchByPriceList(_that.priceListId);
      case GetPriceListItemsByProductEvent() when getByProduct != null:
        return getByProduct(_that.productId);
      case GetPriceListItemByIdEvent() when getById != null:
        return getById(_that.id);
      case GetApplicablePriceEvent() when getApplicablePrice != null:
        return getApplicablePrice(_that.priceListId, _that.productId,
            _that.quantity, _that.productUnitId);
      case CheckPriceListItemExistsEvent() when checkExists != null:
        return checkExists(
            _that.priceListId, _that.productId, _that.productUnitId);
      case CreatePriceListItemEvent() when create != null:
        return create(_that.item);
      case UpdatePriceListItemEvent() when update != null:
        return update(_that.id, _that.item);
      case SetPriceListItemActiveEvent() when setActive != null:
        return setActive(_that.id, _that.active);
      case DeletePriceListItemEvent() when delete != null:
        return delete(_that.id);
      case DeletePriceListItemsByListEvent() when deleteByPriceList != null:
        return deleteByPriceList(_that.priceListId);
      case PriceListItemsStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(_that.items);
      case ClearPriceListItemsMessagesEvent() when clearMessages != null:
        return clearMessages();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadPriceListItems implements PriceListItemsEvent {
  const LoadPriceListItems();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadPriceListItems);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PriceListItemsEvent.load()';
  }
}

/// @nodoc

class WatchPriceListItemsEvent implements PriceListItemsEvent {
  const WatchPriceListItemsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchPriceListItemsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PriceListItemsEvent.watch()';
  }
}

/// @nodoc

class GetPriceListItemsByListEvent implements PriceListItemsEvent {
  const GetPriceListItemsByListEvent({required this.priceListId});

  final int priceListId;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetPriceListItemsByListEventCopyWith<GetPriceListItemsByListEvent>
      get copyWith => _$GetPriceListItemsByListEventCopyWithImpl<
          GetPriceListItemsByListEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetPriceListItemsByListEvent &&
            (identical(other.priceListId, priceListId) ||
                other.priceListId == priceListId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, priceListId);

  @override
  String toString() {
    return 'PriceListItemsEvent.getByPriceList(priceListId: $priceListId)';
  }
}

/// @nodoc
abstract mixin class $GetPriceListItemsByListEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $GetPriceListItemsByListEventCopyWith(
          GetPriceListItemsByListEvent value,
          $Res Function(GetPriceListItemsByListEvent) _then) =
      _$GetPriceListItemsByListEventCopyWithImpl;
  @useResult
  $Res call({int priceListId});
}

/// @nodoc
class _$GetPriceListItemsByListEventCopyWithImpl<$Res>
    implements $GetPriceListItemsByListEventCopyWith<$Res> {
  _$GetPriceListItemsByListEventCopyWithImpl(this._self, this._then);

  final GetPriceListItemsByListEvent _self;
  final $Res Function(GetPriceListItemsByListEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? priceListId = null,
  }) {
    return _then(GetPriceListItemsByListEvent(
      priceListId: null == priceListId
          ? _self.priceListId
          : priceListId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchPriceListItemsByListEvent implements PriceListItemsEvent {
  const WatchPriceListItemsByListEvent({required this.priceListId});

  final int priceListId;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchPriceListItemsByListEventCopyWith<WatchPriceListItemsByListEvent>
      get copyWith => _$WatchPriceListItemsByListEventCopyWithImpl<
          WatchPriceListItemsByListEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchPriceListItemsByListEvent &&
            (identical(other.priceListId, priceListId) ||
                other.priceListId == priceListId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, priceListId);

  @override
  String toString() {
    return 'PriceListItemsEvent.watchByPriceList(priceListId: $priceListId)';
  }
}

/// @nodoc
abstract mixin class $WatchPriceListItemsByListEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $WatchPriceListItemsByListEventCopyWith(
          WatchPriceListItemsByListEvent value,
          $Res Function(WatchPriceListItemsByListEvent) _then) =
      _$WatchPriceListItemsByListEventCopyWithImpl;
  @useResult
  $Res call({int priceListId});
}

/// @nodoc
class _$WatchPriceListItemsByListEventCopyWithImpl<$Res>
    implements $WatchPriceListItemsByListEventCopyWith<$Res> {
  _$WatchPriceListItemsByListEventCopyWithImpl(this._self, this._then);

  final WatchPriceListItemsByListEvent _self;
  final $Res Function(WatchPriceListItemsByListEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? priceListId = null,
  }) {
    return _then(WatchPriceListItemsByListEvent(
      priceListId: null == priceListId
          ? _self.priceListId
          : priceListId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetPriceListItemsByProductEvent implements PriceListItemsEvent {
  const GetPriceListItemsByProductEvent({required this.productId});

  final int productId;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetPriceListItemsByProductEventCopyWith<GetPriceListItemsByProductEvent>
      get copyWith => _$GetPriceListItemsByProductEventCopyWithImpl<
          GetPriceListItemsByProductEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetPriceListItemsByProductEvent &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'PriceListItemsEvent.getByProduct(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $GetPriceListItemsByProductEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $GetPriceListItemsByProductEventCopyWith(
          GetPriceListItemsByProductEvent value,
          $Res Function(GetPriceListItemsByProductEvent) _then) =
      _$GetPriceListItemsByProductEventCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$GetPriceListItemsByProductEventCopyWithImpl<$Res>
    implements $GetPriceListItemsByProductEventCopyWith<$Res> {
  _$GetPriceListItemsByProductEventCopyWithImpl(this._self, this._then);

  final GetPriceListItemsByProductEvent _self;
  final $Res Function(GetPriceListItemsByProductEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(GetPriceListItemsByProductEvent(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetPriceListItemByIdEvent implements PriceListItemsEvent {
  const GetPriceListItemByIdEvent({required this.id});

  final int id;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetPriceListItemByIdEventCopyWith<GetPriceListItemByIdEvent> get copyWith =>
      _$GetPriceListItemByIdEventCopyWithImpl<GetPriceListItemByIdEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetPriceListItemByIdEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PriceListItemsEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetPriceListItemByIdEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $GetPriceListItemByIdEventCopyWith(GetPriceListItemByIdEvent value,
          $Res Function(GetPriceListItemByIdEvent) _then) =
      _$GetPriceListItemByIdEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetPriceListItemByIdEventCopyWithImpl<$Res>
    implements $GetPriceListItemByIdEventCopyWith<$Res> {
  _$GetPriceListItemByIdEventCopyWithImpl(this._self, this._then);

  final GetPriceListItemByIdEvent _self;
  final $Res Function(GetPriceListItemByIdEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetPriceListItemByIdEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetApplicablePriceEvent implements PriceListItemsEvent {
  const GetApplicablePriceEvent(
      {required this.priceListId,
      required this.productId,
      required this.quantity,
      this.productUnitId});

  final int priceListId;
  final int productId;
  final double quantity;
  final int? productUnitId;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetApplicablePriceEventCopyWith<GetApplicablePriceEvent> get copyWith =>
      _$GetApplicablePriceEventCopyWithImpl<GetApplicablePriceEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetApplicablePriceEvent &&
            (identical(other.priceListId, priceListId) ||
                other.priceListId == priceListId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, priceListId, productId, quantity, productUnitId);

  @override
  String toString() {
    return 'PriceListItemsEvent.getApplicablePrice(priceListId: $priceListId, productId: $productId, quantity: $quantity, productUnitId: $productUnitId)';
  }
}

/// @nodoc
abstract mixin class $GetApplicablePriceEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $GetApplicablePriceEventCopyWith(GetApplicablePriceEvent value,
          $Res Function(GetApplicablePriceEvent) _then) =
      _$GetApplicablePriceEventCopyWithImpl;
  @useResult
  $Res call(
      {int priceListId, int productId, double quantity, int? productUnitId});
}

/// @nodoc
class _$GetApplicablePriceEventCopyWithImpl<$Res>
    implements $GetApplicablePriceEventCopyWith<$Res> {
  _$GetApplicablePriceEventCopyWithImpl(this._self, this._then);

  final GetApplicablePriceEvent _self;
  final $Res Function(GetApplicablePriceEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? priceListId = null,
    Object? productId = null,
    Object? quantity = null,
    Object? productUnitId = freezed,
  }) {
    return _then(GetApplicablePriceEvent(
      priceListId: null == priceListId
          ? _self.priceListId
          : priceListId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class CheckPriceListItemExistsEvent implements PriceListItemsEvent {
  const CheckPriceListItemExistsEvent(
      {required this.priceListId, required this.productId, this.productUnitId});

  final int priceListId;
  final int productId;
  final int? productUnitId;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckPriceListItemExistsEventCopyWith<CheckPriceListItemExistsEvent>
      get copyWith => _$CheckPriceListItemExistsEventCopyWithImpl<
          CheckPriceListItemExistsEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckPriceListItemExistsEvent &&
            (identical(other.priceListId, priceListId) ||
                other.priceListId == priceListId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, priceListId, productId, productUnitId);

  @override
  String toString() {
    return 'PriceListItemsEvent.checkExists(priceListId: $priceListId, productId: $productId, productUnitId: $productUnitId)';
  }
}

/// @nodoc
abstract mixin class $CheckPriceListItemExistsEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $CheckPriceListItemExistsEventCopyWith(
          CheckPriceListItemExistsEvent value,
          $Res Function(CheckPriceListItemExistsEvent) _then) =
      _$CheckPriceListItemExistsEventCopyWithImpl;
  @useResult
  $Res call({int priceListId, int productId, int? productUnitId});
}

/// @nodoc
class _$CheckPriceListItemExistsEventCopyWithImpl<$Res>
    implements $CheckPriceListItemExistsEventCopyWith<$Res> {
  _$CheckPriceListItemExistsEventCopyWithImpl(this._self, this._then);

  final CheckPriceListItemExistsEvent _self;
  final $Res Function(CheckPriceListItemExistsEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? priceListId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
  }) {
    return _then(CheckPriceListItemExistsEvent(
      priceListId: null == priceListId
          ? _self.priceListId
          : priceListId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class CreatePriceListItemEvent implements PriceListItemsEvent {
  const CreatePriceListItemEvent({required this.item});

  final PriceListItem item;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreatePriceListItemEventCopyWith<CreatePriceListItemEvent> get copyWith =>
      _$CreatePriceListItemEventCopyWithImpl<CreatePriceListItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreatePriceListItemEvent &&
            (identical(other.item, item) || other.item == item));
  }

  @override
  int get hashCode => Object.hash(runtimeType, item);

  @override
  String toString() {
    return 'PriceListItemsEvent.create(item: $item)';
  }
}

/// @nodoc
abstract mixin class $CreatePriceListItemEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $CreatePriceListItemEventCopyWith(CreatePriceListItemEvent value,
          $Res Function(CreatePriceListItemEvent) _then) =
      _$CreatePriceListItemEventCopyWithImpl;
  @useResult
  $Res call({PriceListItem item});

  $PriceListItemCopyWith<$Res> get item;
}

/// @nodoc
class _$CreatePriceListItemEventCopyWithImpl<$Res>
    implements $CreatePriceListItemEventCopyWith<$Res> {
  _$CreatePriceListItemEventCopyWithImpl(this._self, this._then);

  final CreatePriceListItemEvent _self;
  final $Res Function(CreatePriceListItemEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? item = null,
  }) {
    return _then(CreatePriceListItemEvent(
      item: null == item
          ? _self.item
          : item // ignore: cast_nullable_to_non_nullable
              as PriceListItem,
    ));
  }

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListItemCopyWith<$Res> get item {
    return $PriceListItemCopyWith<$Res>(_self.item, (value) {
      return _then(_self.copyWith(item: value));
    });
  }
}

/// @nodoc

class UpdatePriceListItemEvent implements PriceListItemsEvent {
  const UpdatePriceListItemEvent({required this.id, required this.item});

  final int id;
  final PriceListItem item;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePriceListItemEventCopyWith<UpdatePriceListItemEvent> get copyWith =>
      _$UpdatePriceListItemEventCopyWithImpl<UpdatePriceListItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePriceListItemEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.item, item) || other.item == item));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, item);

  @override
  String toString() {
    return 'PriceListItemsEvent.update(id: $id, item: $item)';
  }
}

/// @nodoc
abstract mixin class $UpdatePriceListItemEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $UpdatePriceListItemEventCopyWith(UpdatePriceListItemEvent value,
          $Res Function(UpdatePriceListItemEvent) _then) =
      _$UpdatePriceListItemEventCopyWithImpl;
  @useResult
  $Res call({int id, PriceListItem item});

  $PriceListItemCopyWith<$Res> get item;
}

/// @nodoc
class _$UpdatePriceListItemEventCopyWithImpl<$Res>
    implements $UpdatePriceListItemEventCopyWith<$Res> {
  _$UpdatePriceListItemEventCopyWithImpl(this._self, this._then);

  final UpdatePriceListItemEvent _self;
  final $Res Function(UpdatePriceListItemEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? item = null,
  }) {
    return _then(UpdatePriceListItemEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      item: null == item
          ? _self.item
          : item // ignore: cast_nullable_to_non_nullable
              as PriceListItem,
    ));
  }

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListItemCopyWith<$Res> get item {
    return $PriceListItemCopyWith<$Res>(_self.item, (value) {
      return _then(_self.copyWith(item: value));
    });
  }
}

/// @nodoc

class SetPriceListItemActiveEvent implements PriceListItemsEvent {
  const SetPriceListItemActiveEvent({required this.id, required this.active});

  final int id;
  final bool active;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetPriceListItemActiveEventCopyWith<SetPriceListItemActiveEvent>
      get copyWith => _$SetPriceListItemActiveEventCopyWithImpl<
          SetPriceListItemActiveEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetPriceListItemActiveEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.active, active) || other.active == active));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, active);

  @override
  String toString() {
    return 'PriceListItemsEvent.setActive(id: $id, active: $active)';
  }
}

/// @nodoc
abstract mixin class $SetPriceListItemActiveEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $SetPriceListItemActiveEventCopyWith(
          SetPriceListItemActiveEvent value,
          $Res Function(SetPriceListItemActiveEvent) _then) =
      _$SetPriceListItemActiveEventCopyWithImpl;
  @useResult
  $Res call({int id, bool active});
}

/// @nodoc
class _$SetPriceListItemActiveEventCopyWithImpl<$Res>
    implements $SetPriceListItemActiveEventCopyWith<$Res> {
  _$SetPriceListItemActiveEventCopyWithImpl(this._self, this._then);

  final SetPriceListItemActiveEvent _self;
  final $Res Function(SetPriceListItemActiveEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? active = null,
  }) {
    return _then(SetPriceListItemActiveEvent(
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

class DeletePriceListItemEvent implements PriceListItemsEvent {
  const DeletePriceListItemEvent({required this.id});

  final int id;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeletePriceListItemEventCopyWith<DeletePriceListItemEvent> get copyWith =>
      _$DeletePriceListItemEventCopyWithImpl<DeletePriceListItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeletePriceListItemEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PriceListItemsEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeletePriceListItemEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $DeletePriceListItemEventCopyWith(DeletePriceListItemEvent value,
          $Res Function(DeletePriceListItemEvent) _then) =
      _$DeletePriceListItemEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeletePriceListItemEventCopyWithImpl<$Res>
    implements $DeletePriceListItemEventCopyWith<$Res> {
  _$DeletePriceListItemEventCopyWithImpl(this._self, this._then);

  final DeletePriceListItemEvent _self;
  final $Res Function(DeletePriceListItemEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeletePriceListItemEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeletePriceListItemsByListEvent implements PriceListItemsEvent {
  const DeletePriceListItemsByListEvent({required this.priceListId});

  final int priceListId;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeletePriceListItemsByListEventCopyWith<DeletePriceListItemsByListEvent>
      get copyWith => _$DeletePriceListItemsByListEventCopyWithImpl<
          DeletePriceListItemsByListEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeletePriceListItemsByListEvent &&
            (identical(other.priceListId, priceListId) ||
                other.priceListId == priceListId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, priceListId);

  @override
  String toString() {
    return 'PriceListItemsEvent.deleteByPriceList(priceListId: $priceListId)';
  }
}

/// @nodoc
abstract mixin class $DeletePriceListItemsByListEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $DeletePriceListItemsByListEventCopyWith(
          DeletePriceListItemsByListEvent value,
          $Res Function(DeletePriceListItemsByListEvent) _then) =
      _$DeletePriceListItemsByListEventCopyWithImpl;
  @useResult
  $Res call({int priceListId});
}

/// @nodoc
class _$DeletePriceListItemsByListEventCopyWithImpl<$Res>
    implements $DeletePriceListItemsByListEventCopyWith<$Res> {
  _$DeletePriceListItemsByListEventCopyWithImpl(this._self, this._then);

  final DeletePriceListItemsByListEvent _self;
  final $Res Function(DeletePriceListItemsByListEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? priceListId = null,
  }) {
    return _then(DeletePriceListItemsByListEvent(
      priceListId: null == priceListId
          ? _self.priceListId
          : priceListId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PriceListItemsStreamUpdatedEvent implements PriceListItemsEvent {
  const PriceListItemsStreamUpdatedEvent(
      {required final List<PriceListItem> items})
      : _items = items;

  final List<PriceListItem> _items;
  List<PriceListItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PriceListItemsStreamUpdatedEventCopyWith<PriceListItemsStreamUpdatedEvent>
      get copyWith => _$PriceListItemsStreamUpdatedEventCopyWithImpl<
          PriceListItemsStreamUpdatedEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PriceListItemsStreamUpdatedEvent &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'PriceListItemsEvent.streamUpdated(items: $items)';
  }
}

/// @nodoc
abstract mixin class $PriceListItemsStreamUpdatedEventCopyWith<$Res>
    implements $PriceListItemsEventCopyWith<$Res> {
  factory $PriceListItemsStreamUpdatedEventCopyWith(
          PriceListItemsStreamUpdatedEvent value,
          $Res Function(PriceListItemsStreamUpdatedEvent) _then) =
      _$PriceListItemsStreamUpdatedEventCopyWithImpl;
  @useResult
  $Res call({List<PriceListItem> items});
}

/// @nodoc
class _$PriceListItemsStreamUpdatedEventCopyWithImpl<$Res>
    implements $PriceListItemsStreamUpdatedEventCopyWith<$Res> {
  _$PriceListItemsStreamUpdatedEventCopyWithImpl(this._self, this._then);

  final PriceListItemsStreamUpdatedEvent _self;
  final $Res Function(PriceListItemsStreamUpdatedEvent) _then;

  /// Create a copy of PriceListItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(PriceListItemsStreamUpdatedEvent(
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PriceListItem>,
    ));
  }
}

/// @nodoc

class ClearPriceListItemsMessagesEvent implements PriceListItemsEvent {
  const ClearPriceListItemsMessagesEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClearPriceListItemsMessagesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PriceListItemsEvent.clearMessages()';
  }
}

// dart format on
