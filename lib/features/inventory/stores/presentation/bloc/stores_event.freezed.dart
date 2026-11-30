// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stores_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoresEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StoresEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StoresEvent()';
  }
}

/// @nodoc
class $StoresEventCopyWith<$Res> {
  $StoresEventCopyWith(StoresEvent _, $Res Function(StoresEvent) __);
}

/// Adds pattern-matching-related methods to [StoresEvent].
extension StoresEventPatterns on StoresEvent {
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
    TResult Function(LoadAllStoresEvent value)? loadAll,
    TResult Function(LoadActiveStoresEvent value)? loadActive,
    TResult Function(GetStoreByIdEvent value)? getById,
    TResult Function(GetMainStoreEvent value)? getMain,
    TResult Function(WatchAllStoresEvent value)? watchAll,
    TResult Function(WatchActiveStoresEvent value)? watchActive,
    TResult Function(StopWatchingStoresEvent value)? stopWatching,
    TResult Function(StoresStreamUpdatedEvent value)? streamUpdated,
    TResult Function(StoresStreamFailedEvent value)? streamFailed,
    TResult Function(StoresStreamDoneEvent value)? streamDone,
    TResult Function(CreateStoreEvent value)? create,
    TResult Function(UpdateStoreEvent value)? update,
    TResult Function(ActivateStoreEvent value)? activate,
    TResult Function(DeactivateStoreEvent value)? deactivate,
    TResult Function(SetMainStoreEvent value)? setMain,
    TResult Function(CheckStoreNameEvent value)? checkName,
    TResult Function(CheckStoreCodeEvent value)? checkCode,
    TResult Function(CountStoresEvent value)? count,
    TResult Function(CountActiveStoresEvent value)? countActive,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStoresEvent() when loadAll != null:
        return loadAll(_that);
      case LoadActiveStoresEvent() when loadActive != null:
        return loadActive(_that);
      case GetStoreByIdEvent() when getById != null:
        return getById(_that);
      case GetMainStoreEvent() when getMain != null:
        return getMain(_that);
      case WatchAllStoresEvent() when watchAll != null:
        return watchAll(_that);
      case WatchActiveStoresEvent() when watchActive != null:
        return watchActive(_that);
      case StopWatchingStoresEvent() when stopWatching != null:
        return stopWatching(_that);
      case StoresStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(_that);
      case StoresStreamFailedEvent() when streamFailed != null:
        return streamFailed(_that);
      case StoresStreamDoneEvent() when streamDone != null:
        return streamDone(_that);
      case CreateStoreEvent() when create != null:
        return create(_that);
      case UpdateStoreEvent() when update != null:
        return update(_that);
      case ActivateStoreEvent() when activate != null:
        return activate(_that);
      case DeactivateStoreEvent() when deactivate != null:
        return deactivate(_that);
      case SetMainStoreEvent() when setMain != null:
        return setMain(_that);
      case CheckStoreNameEvent() when checkName != null:
        return checkName(_that);
      case CheckStoreCodeEvent() when checkCode != null:
        return checkCode(_that);
      case CountStoresEvent() when count != null:
        return count(_that);
      case CountActiveStoresEvent() when countActive != null:
        return countActive(_that);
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
    required TResult Function(LoadAllStoresEvent value) loadAll,
    required TResult Function(LoadActiveStoresEvent value) loadActive,
    required TResult Function(GetStoreByIdEvent value) getById,
    required TResult Function(GetMainStoreEvent value) getMain,
    required TResult Function(WatchAllStoresEvent value) watchAll,
    required TResult Function(WatchActiveStoresEvent value) watchActive,
    required TResult Function(StopWatchingStoresEvent value) stopWatching,
    required TResult Function(StoresStreamUpdatedEvent value) streamUpdated,
    required TResult Function(StoresStreamFailedEvent value) streamFailed,
    required TResult Function(StoresStreamDoneEvent value) streamDone,
    required TResult Function(CreateStoreEvent value) create,
    required TResult Function(UpdateStoreEvent value) update,
    required TResult Function(ActivateStoreEvent value) activate,
    required TResult Function(DeactivateStoreEvent value) deactivate,
    required TResult Function(SetMainStoreEvent value) setMain,
    required TResult Function(CheckStoreNameEvent value) checkName,
    required TResult Function(CheckStoreCodeEvent value) checkCode,
    required TResult Function(CountStoresEvent value) count,
    required TResult Function(CountActiveStoresEvent value) countActive,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStoresEvent():
        return loadAll(_that);
      case LoadActiveStoresEvent():
        return loadActive(_that);
      case GetStoreByIdEvent():
        return getById(_that);
      case GetMainStoreEvent():
        return getMain(_that);
      case WatchAllStoresEvent():
        return watchAll(_that);
      case WatchActiveStoresEvent():
        return watchActive(_that);
      case StopWatchingStoresEvent():
        return stopWatching(_that);
      case StoresStreamUpdatedEvent():
        return streamUpdated(_that);
      case StoresStreamFailedEvent():
        return streamFailed(_that);
      case StoresStreamDoneEvent():
        return streamDone(_that);
      case CreateStoreEvent():
        return create(_that);
      case UpdateStoreEvent():
        return update(_that);
      case ActivateStoreEvent():
        return activate(_that);
      case DeactivateStoreEvent():
        return deactivate(_that);
      case SetMainStoreEvent():
        return setMain(_that);
      case CheckStoreNameEvent():
        return checkName(_that);
      case CheckStoreCodeEvent():
        return checkCode(_that);
      case CountStoresEvent():
        return count(_that);
      case CountActiveStoresEvent():
        return countActive(_that);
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
    TResult? Function(LoadAllStoresEvent value)? loadAll,
    TResult? Function(LoadActiveStoresEvent value)? loadActive,
    TResult? Function(GetStoreByIdEvent value)? getById,
    TResult? Function(GetMainStoreEvent value)? getMain,
    TResult? Function(WatchAllStoresEvent value)? watchAll,
    TResult? Function(WatchActiveStoresEvent value)? watchActive,
    TResult? Function(StopWatchingStoresEvent value)? stopWatching,
    TResult? Function(StoresStreamUpdatedEvent value)? streamUpdated,
    TResult? Function(StoresStreamFailedEvent value)? streamFailed,
    TResult? Function(StoresStreamDoneEvent value)? streamDone,
    TResult? Function(CreateStoreEvent value)? create,
    TResult? Function(UpdateStoreEvent value)? update,
    TResult? Function(ActivateStoreEvent value)? activate,
    TResult? Function(DeactivateStoreEvent value)? deactivate,
    TResult? Function(SetMainStoreEvent value)? setMain,
    TResult? Function(CheckStoreNameEvent value)? checkName,
    TResult? Function(CheckStoreCodeEvent value)? checkCode,
    TResult? Function(CountStoresEvent value)? count,
    TResult? Function(CountActiveStoresEvent value)? countActive,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStoresEvent() when loadAll != null:
        return loadAll(_that);
      case LoadActiveStoresEvent() when loadActive != null:
        return loadActive(_that);
      case GetStoreByIdEvent() when getById != null:
        return getById(_that);
      case GetMainStoreEvent() when getMain != null:
        return getMain(_that);
      case WatchAllStoresEvent() when watchAll != null:
        return watchAll(_that);
      case WatchActiveStoresEvent() when watchActive != null:
        return watchActive(_that);
      case StopWatchingStoresEvent() when stopWatching != null:
        return stopWatching(_that);
      case StoresStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(_that);
      case StoresStreamFailedEvent() when streamFailed != null:
        return streamFailed(_that);
      case StoresStreamDoneEvent() when streamDone != null:
        return streamDone(_that);
      case CreateStoreEvent() when create != null:
        return create(_that);
      case UpdateStoreEvent() when update != null:
        return update(_that);
      case ActivateStoreEvent() when activate != null:
        return activate(_that);
      case DeactivateStoreEvent() when deactivate != null:
        return deactivate(_that);
      case SetMainStoreEvent() when setMain != null:
        return setMain(_that);
      case CheckStoreNameEvent() when checkName != null:
        return checkName(_that);
      case CheckStoreCodeEvent() when checkCode != null:
        return checkCode(_that);
      case CountStoresEvent() when count != null:
        return count(_that);
      case CountActiveStoresEvent() when countActive != null:
        return countActive(_that);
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
    TResult Function()? loadActive,
    TResult Function(int id)? getById,
    TResult Function()? getMain,
    TResult Function()? watchAll,
    TResult Function()? watchActive,
    TResult Function()? stopWatching,
    TResult Function(int subscriptionId, bool activeOnly, List<Store> stores)?
        streamUpdated,
    TResult Function(int subscriptionId, String message)? streamFailed,
    TResult Function(int subscriptionId)? streamDone,
    TResult Function(CreateStoreParams params)? create,
    TResult Function(UpdateStoreParams params)? update,
    TResult Function(int id)? activate,
    TResult Function(int id)? deactivate,
    TResult Function(int id)? setMain,
    TResult Function(String name, int? excludedId)? checkName,
    TResult Function(String code, int? excludedId)? checkCode,
    TResult Function()? count,
    TResult Function()? countActive,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStoresEvent() when loadAll != null:
        return loadAll();
      case LoadActiveStoresEvent() when loadActive != null:
        return loadActive();
      case GetStoreByIdEvent() when getById != null:
        return getById(_that.id);
      case GetMainStoreEvent() when getMain != null:
        return getMain();
      case WatchAllStoresEvent() when watchAll != null:
        return watchAll();
      case WatchActiveStoresEvent() when watchActive != null:
        return watchActive();
      case StopWatchingStoresEvent() when stopWatching != null:
        return stopWatching();
      case StoresStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(
            _that.subscriptionId, _that.activeOnly, _that.stores);
      case StoresStreamFailedEvent() when streamFailed != null:
        return streamFailed(_that.subscriptionId, _that.message);
      case StoresStreamDoneEvent() when streamDone != null:
        return streamDone(_that.subscriptionId);
      case CreateStoreEvent() when create != null:
        return create(_that.params);
      case UpdateStoreEvent() when update != null:
        return update(_that.params);
      case ActivateStoreEvent() when activate != null:
        return activate(_that.id);
      case DeactivateStoreEvent() when deactivate != null:
        return deactivate(_that.id);
      case SetMainStoreEvent() when setMain != null:
        return setMain(_that.id);
      case CheckStoreNameEvent() when checkName != null:
        return checkName(_that.name, _that.excludedId);
      case CheckStoreCodeEvent() when checkCode != null:
        return checkCode(_that.code, _that.excludedId);
      case CountStoresEvent() when count != null:
        return count();
      case CountActiveStoresEvent() when countActive != null:
        return countActive();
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
    required TResult Function() loadActive,
    required TResult Function(int id) getById,
    required TResult Function() getMain,
    required TResult Function() watchAll,
    required TResult Function() watchActive,
    required TResult Function() stopWatching,
    required TResult Function(
            int subscriptionId, bool activeOnly, List<Store> stores)
        streamUpdated,
    required TResult Function(int subscriptionId, String message) streamFailed,
    required TResult Function(int subscriptionId) streamDone,
    required TResult Function(CreateStoreParams params) create,
    required TResult Function(UpdateStoreParams params) update,
    required TResult Function(int id) activate,
    required TResult Function(int id) deactivate,
    required TResult Function(int id) setMain,
    required TResult Function(String name, int? excludedId) checkName,
    required TResult Function(String code, int? excludedId) checkCode,
    required TResult Function() count,
    required TResult Function() countActive,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStoresEvent():
        return loadAll();
      case LoadActiveStoresEvent():
        return loadActive();
      case GetStoreByIdEvent():
        return getById(_that.id);
      case GetMainStoreEvent():
        return getMain();
      case WatchAllStoresEvent():
        return watchAll();
      case WatchActiveStoresEvent():
        return watchActive();
      case StopWatchingStoresEvent():
        return stopWatching();
      case StoresStreamUpdatedEvent():
        return streamUpdated(
            _that.subscriptionId, _that.activeOnly, _that.stores);
      case StoresStreamFailedEvent():
        return streamFailed(_that.subscriptionId, _that.message);
      case StoresStreamDoneEvent():
        return streamDone(_that.subscriptionId);
      case CreateStoreEvent():
        return create(_that.params);
      case UpdateStoreEvent():
        return update(_that.params);
      case ActivateStoreEvent():
        return activate(_that.id);
      case DeactivateStoreEvent():
        return deactivate(_that.id);
      case SetMainStoreEvent():
        return setMain(_that.id);
      case CheckStoreNameEvent():
        return checkName(_that.name, _that.excludedId);
      case CheckStoreCodeEvent():
        return checkCode(_that.code, _that.excludedId);
      case CountStoresEvent():
        return count();
      case CountActiveStoresEvent():
        return countActive();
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
    TResult? Function()? loadActive,
    TResult? Function(int id)? getById,
    TResult? Function()? getMain,
    TResult? Function()? watchAll,
    TResult? Function()? watchActive,
    TResult? Function()? stopWatching,
    TResult? Function(int subscriptionId, bool activeOnly, List<Store> stores)?
        streamUpdated,
    TResult? Function(int subscriptionId, String message)? streamFailed,
    TResult? Function(int subscriptionId)? streamDone,
    TResult? Function(CreateStoreParams params)? create,
    TResult? Function(UpdateStoreParams params)? update,
    TResult? Function(int id)? activate,
    TResult? Function(int id)? deactivate,
    TResult? Function(int id)? setMain,
    TResult? Function(String name, int? excludedId)? checkName,
    TResult? Function(String code, int? excludedId)? checkCode,
    TResult? Function()? count,
    TResult? Function()? countActive,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStoresEvent() when loadAll != null:
        return loadAll();
      case LoadActiveStoresEvent() when loadActive != null:
        return loadActive();
      case GetStoreByIdEvent() when getById != null:
        return getById(_that.id);
      case GetMainStoreEvent() when getMain != null:
        return getMain();
      case WatchAllStoresEvent() when watchAll != null:
        return watchAll();
      case WatchActiveStoresEvent() when watchActive != null:
        return watchActive();
      case StopWatchingStoresEvent() when stopWatching != null:
        return stopWatching();
      case StoresStreamUpdatedEvent() when streamUpdated != null:
        return streamUpdated(
            _that.subscriptionId, _that.activeOnly, _that.stores);
      case StoresStreamFailedEvent() when streamFailed != null:
        return streamFailed(_that.subscriptionId, _that.message);
      case StoresStreamDoneEvent() when streamDone != null:
        return streamDone(_that.subscriptionId);
      case CreateStoreEvent() when create != null:
        return create(_that.params);
      case UpdateStoreEvent() when update != null:
        return update(_that.params);
      case ActivateStoreEvent() when activate != null:
        return activate(_that.id);
      case DeactivateStoreEvent() when deactivate != null:
        return deactivate(_that.id);
      case SetMainStoreEvent() when setMain != null:
        return setMain(_that.id);
      case CheckStoreNameEvent() when checkName != null:
        return checkName(_that.name, _that.excludedId);
      case CheckStoreCodeEvent() when checkCode != null:
        return checkCode(_that.code, _that.excludedId);
      case CountStoresEvent() when count != null:
        return count();
      case CountActiveStoresEvent() when countActive != null:
        return countActive();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllStoresEvent implements StoresEvent {
  const LoadAllStoresEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAllStoresEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StoresEvent.loadAll()';
  }
}

/// @nodoc

class LoadActiveStoresEvent implements StoresEvent {
  const LoadActiveStoresEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadActiveStoresEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StoresEvent.loadActive()';
  }
}

/// @nodoc

class GetStoreByIdEvent implements StoresEvent {
  const GetStoreByIdEvent({required this.id});

  final int id;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetStoreByIdEventCopyWith<GetStoreByIdEvent> get copyWith =>
      _$GetStoreByIdEventCopyWithImpl<GetStoreByIdEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetStoreByIdEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StoresEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetStoreByIdEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $GetStoreByIdEventCopyWith(
          GetStoreByIdEvent value, $Res Function(GetStoreByIdEvent) _then) =
      _$GetStoreByIdEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetStoreByIdEventCopyWithImpl<$Res>
    implements $GetStoreByIdEventCopyWith<$Res> {
  _$GetStoreByIdEventCopyWithImpl(this._self, this._then);

  final GetStoreByIdEvent _self;
  final $Res Function(GetStoreByIdEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetStoreByIdEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetMainStoreEvent implements StoresEvent {
  const GetMainStoreEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetMainStoreEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StoresEvent.getMain()';
  }
}

/// @nodoc

class WatchAllStoresEvent implements StoresEvent {
  const WatchAllStoresEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchAllStoresEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StoresEvent.watchAll()';
  }
}

/// @nodoc

class WatchActiveStoresEvent implements StoresEvent {
  const WatchActiveStoresEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchActiveStoresEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StoresEvent.watchActive()';
  }
}

/// @nodoc

class StopWatchingStoresEvent implements StoresEvent {
  const StopWatchingStoresEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StopWatchingStoresEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StoresEvent.stopWatching()';
  }
}

/// @nodoc

class StoresStreamUpdatedEvent implements StoresEvent {
  const StoresStreamUpdatedEvent(
      {required this.subscriptionId,
      required this.activeOnly,
      required final List<Store> stores})
      : _stores = stores;

  final int subscriptionId;
  final bool activeOnly;
  final List<Store> _stores;
  List<Store> get stores {
    if (_stores is EqualUnmodifiableListView) return _stores;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stores);
  }

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StoresStreamUpdatedEventCopyWith<StoresStreamUpdatedEvent> get copyWith =>
      _$StoresStreamUpdatedEventCopyWithImpl<StoresStreamUpdatedEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StoresStreamUpdatedEvent &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly) &&
            const DeepCollectionEquality().equals(other._stores, _stores));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscriptionId, activeOnly,
      const DeepCollectionEquality().hash(_stores));

  @override
  String toString() {
    return 'StoresEvent.streamUpdated(subscriptionId: $subscriptionId, activeOnly: $activeOnly, stores: $stores)';
  }
}

/// @nodoc
abstract mixin class $StoresStreamUpdatedEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $StoresStreamUpdatedEventCopyWith(StoresStreamUpdatedEvent value,
          $Res Function(StoresStreamUpdatedEvent) _then) =
      _$StoresStreamUpdatedEventCopyWithImpl;
  @useResult
  $Res call({int subscriptionId, bool activeOnly, List<Store> stores});
}

/// @nodoc
class _$StoresStreamUpdatedEventCopyWithImpl<$Res>
    implements $StoresStreamUpdatedEventCopyWith<$Res> {
  _$StoresStreamUpdatedEventCopyWithImpl(this._self, this._then);

  final StoresStreamUpdatedEvent _self;
  final $Res Function(StoresStreamUpdatedEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? subscriptionId = null,
    Object? activeOnly = null,
    Object? stores = null,
  }) {
    return _then(StoresStreamUpdatedEvent(
      subscriptionId: null == subscriptionId
          ? _self.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as int,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
              as bool,
      stores: null == stores
          ? _self._stores
          : stores // ignore: cast_nullable_to_non_nullable
              as List<Store>,
    ));
  }
}

/// @nodoc

class StoresStreamFailedEvent implements StoresEvent {
  const StoresStreamFailedEvent(
      {required this.subscriptionId, required this.message});

  final int subscriptionId;
  final String message;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StoresStreamFailedEventCopyWith<StoresStreamFailedEvent> get copyWith =>
      _$StoresStreamFailedEventCopyWithImpl<StoresStreamFailedEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StoresStreamFailedEvent &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscriptionId, message);

  @override
  String toString() {
    return 'StoresEvent.streamFailed(subscriptionId: $subscriptionId, message: $message)';
  }
}

/// @nodoc
abstract mixin class $StoresStreamFailedEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $StoresStreamFailedEventCopyWith(StoresStreamFailedEvent value,
          $Res Function(StoresStreamFailedEvent) _then) =
      _$StoresStreamFailedEventCopyWithImpl;
  @useResult
  $Res call({int subscriptionId, String message});
}

/// @nodoc
class _$StoresStreamFailedEventCopyWithImpl<$Res>
    implements $StoresStreamFailedEventCopyWith<$Res> {
  _$StoresStreamFailedEventCopyWithImpl(this._self, this._then);

  final StoresStreamFailedEvent _self;
  final $Res Function(StoresStreamFailedEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? subscriptionId = null,
    Object? message = null,
  }) {
    return _then(StoresStreamFailedEvent(
      subscriptionId: null == subscriptionId
          ? _self.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class StoresStreamDoneEvent implements StoresEvent {
  const StoresStreamDoneEvent({required this.subscriptionId});

  final int subscriptionId;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StoresStreamDoneEventCopyWith<StoresStreamDoneEvent> get copyWith =>
      _$StoresStreamDoneEventCopyWithImpl<StoresStreamDoneEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StoresStreamDoneEvent &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscriptionId);

  @override
  String toString() {
    return 'StoresEvent.streamDone(subscriptionId: $subscriptionId)';
  }
}

/// @nodoc
abstract mixin class $StoresStreamDoneEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $StoresStreamDoneEventCopyWith(StoresStreamDoneEvent value,
          $Res Function(StoresStreamDoneEvent) _then) =
      _$StoresStreamDoneEventCopyWithImpl;
  @useResult
  $Res call({int subscriptionId});
}

/// @nodoc
class _$StoresStreamDoneEventCopyWithImpl<$Res>
    implements $StoresStreamDoneEventCopyWith<$Res> {
  _$StoresStreamDoneEventCopyWithImpl(this._self, this._then);

  final StoresStreamDoneEvent _self;
  final $Res Function(StoresStreamDoneEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? subscriptionId = null,
  }) {
    return _then(StoresStreamDoneEvent(
      subscriptionId: null == subscriptionId
          ? _self.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CreateStoreEvent implements StoresEvent {
  const CreateStoreEvent({required this.params});

  final CreateStoreParams params;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateStoreEventCopyWith<CreateStoreEvent> get copyWith =>
      _$CreateStoreEventCopyWithImpl<CreateStoreEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateStoreEvent &&
            (identical(other.params, params) || other.params == params));
  }

  @override
  int get hashCode => Object.hash(runtimeType, params);

  @override
  String toString() {
    return 'StoresEvent.create(params: $params)';
  }
}

/// @nodoc
abstract mixin class $CreateStoreEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $CreateStoreEventCopyWith(
          CreateStoreEvent value, $Res Function(CreateStoreEvent) _then) =
      _$CreateStoreEventCopyWithImpl;
  @useResult
  $Res call({CreateStoreParams params});

  $CreateStoreParamsCopyWith<$Res> get params;
}

/// @nodoc
class _$CreateStoreEventCopyWithImpl<$Res>
    implements $CreateStoreEventCopyWith<$Res> {
  _$CreateStoreEventCopyWithImpl(this._self, this._then);

  final CreateStoreEvent _self;
  final $Res Function(CreateStoreEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? params = null,
  }) {
    return _then(CreateStoreEvent(
      params: null == params
          ? _self.params
          : params // ignore: cast_nullable_to_non_nullable
              as CreateStoreParams,
    ));
  }

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreateStoreParamsCopyWith<$Res> get params {
    return $CreateStoreParamsCopyWith<$Res>(_self.params, (value) {
      return _then(_self.copyWith(params: value));
    });
  }
}

/// @nodoc

class UpdateStoreEvent implements StoresEvent {
  const UpdateStoreEvent({required this.params});

  final UpdateStoreParams params;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateStoreEventCopyWith<UpdateStoreEvent> get copyWith =>
      _$UpdateStoreEventCopyWithImpl<UpdateStoreEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateStoreEvent &&
            (identical(other.params, params) || other.params == params));
  }

  @override
  int get hashCode => Object.hash(runtimeType, params);

  @override
  String toString() {
    return 'StoresEvent.update(params: $params)';
  }
}

/// @nodoc
abstract mixin class $UpdateStoreEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $UpdateStoreEventCopyWith(
          UpdateStoreEvent value, $Res Function(UpdateStoreEvent) _then) =
      _$UpdateStoreEventCopyWithImpl;
  @useResult
  $Res call({UpdateStoreParams params});

  $UpdateStoreParamsCopyWith<$Res> get params;
}

/// @nodoc
class _$UpdateStoreEventCopyWithImpl<$Res>
    implements $UpdateStoreEventCopyWith<$Res> {
  _$UpdateStoreEventCopyWithImpl(this._self, this._then);

  final UpdateStoreEvent _self;
  final $Res Function(UpdateStoreEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? params = null,
  }) {
    return _then(UpdateStoreEvent(
      params: null == params
          ? _self.params
          : params // ignore: cast_nullable_to_non_nullable
              as UpdateStoreParams,
    ));
  }

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UpdateStoreParamsCopyWith<$Res> get params {
    return $UpdateStoreParamsCopyWith<$Res>(_self.params, (value) {
      return _then(_self.copyWith(params: value));
    });
  }
}

/// @nodoc

class ActivateStoreEvent implements StoresEvent {
  const ActivateStoreEvent({required this.id});

  final int id;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivateStoreEventCopyWith<ActivateStoreEvent> get copyWith =>
      _$ActivateStoreEventCopyWithImpl<ActivateStoreEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivateStoreEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StoresEvent.activate(id: $id)';
  }
}

/// @nodoc
abstract mixin class $ActivateStoreEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $ActivateStoreEventCopyWith(
          ActivateStoreEvent value, $Res Function(ActivateStoreEvent) _then) =
      _$ActivateStoreEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$ActivateStoreEventCopyWithImpl<$Res>
    implements $ActivateStoreEventCopyWith<$Res> {
  _$ActivateStoreEventCopyWithImpl(this._self, this._then);

  final ActivateStoreEvent _self;
  final $Res Function(ActivateStoreEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(ActivateStoreEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeactivateStoreEvent implements StoresEvent {
  const DeactivateStoreEvent({required this.id});

  final int id;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeactivateStoreEventCopyWith<DeactivateStoreEvent> get copyWith =>
      _$DeactivateStoreEventCopyWithImpl<DeactivateStoreEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeactivateStoreEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StoresEvent.deactivate(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeactivateStoreEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $DeactivateStoreEventCopyWith(DeactivateStoreEvent value,
          $Res Function(DeactivateStoreEvent) _then) =
      _$DeactivateStoreEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeactivateStoreEventCopyWithImpl<$Res>
    implements $DeactivateStoreEventCopyWith<$Res> {
  _$DeactivateStoreEventCopyWithImpl(this._self, this._then);

  final DeactivateStoreEvent _self;
  final $Res Function(DeactivateStoreEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeactivateStoreEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class SetMainStoreEvent implements StoresEvent {
  const SetMainStoreEvent({required this.id});

  final int id;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetMainStoreEventCopyWith<SetMainStoreEvent> get copyWith =>
      _$SetMainStoreEventCopyWithImpl<SetMainStoreEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetMainStoreEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StoresEvent.setMain(id: $id)';
  }
}

/// @nodoc
abstract mixin class $SetMainStoreEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $SetMainStoreEventCopyWith(
          SetMainStoreEvent value, $Res Function(SetMainStoreEvent) _then) =
      _$SetMainStoreEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$SetMainStoreEventCopyWithImpl<$Res>
    implements $SetMainStoreEventCopyWith<$Res> {
  _$SetMainStoreEventCopyWithImpl(this._self, this._then);

  final SetMainStoreEvent _self;
  final $Res Function(SetMainStoreEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(SetMainStoreEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CheckStoreNameEvent implements StoresEvent {
  const CheckStoreNameEvent({required this.name, this.excludedId});

  final String name;
  final int? excludedId;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckStoreNameEventCopyWith<CheckStoreNameEvent> get copyWith =>
      _$CheckStoreNameEventCopyWithImpl<CheckStoreNameEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckStoreNameEvent &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.excludedId, excludedId) ||
                other.excludedId == excludedId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, excludedId);

  @override
  String toString() {
    return 'StoresEvent.checkName(name: $name, excludedId: $excludedId)';
  }
}

/// @nodoc
abstract mixin class $CheckStoreNameEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $CheckStoreNameEventCopyWith(
          CheckStoreNameEvent value, $Res Function(CheckStoreNameEvent) _then) =
      _$CheckStoreNameEventCopyWithImpl;
  @useResult
  $Res call({String name, int? excludedId});
}

/// @nodoc
class _$CheckStoreNameEventCopyWithImpl<$Res>
    implements $CheckStoreNameEventCopyWith<$Res> {
  _$CheckStoreNameEventCopyWithImpl(this._self, this._then);

  final CheckStoreNameEvent _self;
  final $Res Function(CheckStoreNameEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? excludedId = freezed,
  }) {
    return _then(CheckStoreNameEvent(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      excludedId: freezed == excludedId
          ? _self.excludedId
          : excludedId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class CheckStoreCodeEvent implements StoresEvent {
  const CheckStoreCodeEvent({required this.code, this.excludedId});

  final String code;
  final int? excludedId;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckStoreCodeEventCopyWith<CheckStoreCodeEvent> get copyWith =>
      _$CheckStoreCodeEventCopyWithImpl<CheckStoreCodeEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckStoreCodeEvent &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.excludedId, excludedId) ||
                other.excludedId == excludedId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, excludedId);

  @override
  String toString() {
    return 'StoresEvent.checkCode(code: $code, excludedId: $excludedId)';
  }
}

/// @nodoc
abstract mixin class $CheckStoreCodeEventCopyWith<$Res>
    implements $StoresEventCopyWith<$Res> {
  factory $CheckStoreCodeEventCopyWith(
          CheckStoreCodeEvent value, $Res Function(CheckStoreCodeEvent) _then) =
      _$CheckStoreCodeEventCopyWithImpl;
  @useResult
  $Res call({String code, int? excludedId});
}

/// @nodoc
class _$CheckStoreCodeEventCopyWithImpl<$Res>
    implements $CheckStoreCodeEventCopyWith<$Res> {
  _$CheckStoreCodeEventCopyWithImpl(this._self, this._then);

  final CheckStoreCodeEvent _self;
  final $Res Function(CheckStoreCodeEvent) _then;

  /// Create a copy of StoresEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
    Object? excludedId = freezed,
  }) {
    return _then(CheckStoreCodeEvent(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      excludedId: freezed == excludedId
          ? _self.excludedId
          : excludedId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class CountStoresEvent implements StoresEvent {
  const CountStoresEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CountStoresEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StoresEvent.count()';
  }
}

/// @nodoc

class CountActiveStoresEvent implements StoresEvent {
  const CountActiveStoresEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CountActiveStoresEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StoresEvent.countActive()';
  }
}

// dart format on
