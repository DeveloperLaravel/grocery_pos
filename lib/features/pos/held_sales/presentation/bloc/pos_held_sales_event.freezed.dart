// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_held_sales_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosHeldSalesEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PosHeldSalesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PosHeldSalesEvent()';
  }
}

/// @nodoc
class $PosHeldSalesEventCopyWith<$Res> {
  $PosHeldSalesEventCopyWith(
      PosHeldSalesEvent _, $Res Function(PosHeldSalesEvent) __);
}

/// Adds pattern-matching-related methods to [PosHeldSalesEvent].
extension PosHeldSalesEventPatterns on PosHeldSalesEvent {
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
    TResult Function(LoadHeldSales value)? load,
    TResult Function(WatchHeldSalesEvent value)? watch,
    TResult Function(StopWatchingHeldSales value)? stopWatching,
    TResult Function(GetHeldSaleByIdEvent value)? getById,
    TResult Function(GetHeldSaleDetailsEvent value)? getDetails,
    TResult Function(CreateHeldSaleEvent value)? create,
    TResult Function(ResumeHeldSaleEvent value)? resume,
    TResult Function(CancelHeldSaleEvent value)? cancel,
    TResult Function(DeleteHeldSaleEvent value)? delete,
    TResult Function(InsertHeldSaleItemEvent value)? insertItem,
    TResult Function(UpdateHeldSaleItemEvent value)? updateItem,
    TResult Function(DeleteHeldSaleItemEvent value)? deleteItem,
    TResult Function(LoadHeldSaleItemsEvent value)? loadItems,
    TResult Function(WatchHeldSaleItemsEvent value)? watchItems,
    TResult Function(StopWatchingHeldSaleItems value)? stopWatchingItems,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadHeldSales() when load != null:
        return load(_that);
      case WatchHeldSalesEvent() when watch != null:
        return watch(_that);
      case StopWatchingHeldSales() when stopWatching != null:
        return stopWatching(_that);
      case GetHeldSaleByIdEvent() when getById != null:
        return getById(_that);
      case GetHeldSaleDetailsEvent() when getDetails != null:
        return getDetails(_that);
      case CreateHeldSaleEvent() when create != null:
        return create(_that);
      case ResumeHeldSaleEvent() when resume != null:
        return resume(_that);
      case CancelHeldSaleEvent() when cancel != null:
        return cancel(_that);
      case DeleteHeldSaleEvent() when delete != null:
        return delete(_that);
      case InsertHeldSaleItemEvent() when insertItem != null:
        return insertItem(_that);
      case UpdateHeldSaleItemEvent() when updateItem != null:
        return updateItem(_that);
      case DeleteHeldSaleItemEvent() when deleteItem != null:
        return deleteItem(_that);
      case LoadHeldSaleItemsEvent() when loadItems != null:
        return loadItems(_that);
      case WatchHeldSaleItemsEvent() when watchItems != null:
        return watchItems(_that);
      case StopWatchingHeldSaleItems() when stopWatchingItems != null:
        return stopWatchingItems(_that);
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
    required TResult Function(LoadHeldSales value) load,
    required TResult Function(WatchHeldSalesEvent value) watch,
    required TResult Function(StopWatchingHeldSales value) stopWatching,
    required TResult Function(GetHeldSaleByIdEvent value) getById,
    required TResult Function(GetHeldSaleDetailsEvent value) getDetails,
    required TResult Function(CreateHeldSaleEvent value) create,
    required TResult Function(ResumeHeldSaleEvent value) resume,
    required TResult Function(CancelHeldSaleEvent value) cancel,
    required TResult Function(DeleteHeldSaleEvent value) delete,
    required TResult Function(InsertHeldSaleItemEvent value) insertItem,
    required TResult Function(UpdateHeldSaleItemEvent value) updateItem,
    required TResult Function(DeleteHeldSaleItemEvent value) deleteItem,
    required TResult Function(LoadHeldSaleItemsEvent value) loadItems,
    required TResult Function(WatchHeldSaleItemsEvent value) watchItems,
    required TResult Function(StopWatchingHeldSaleItems value)
        stopWatchingItems,
  }) {
    final _that = this;
    switch (_that) {
      case LoadHeldSales():
        return load(_that);
      case WatchHeldSalesEvent():
        return watch(_that);
      case StopWatchingHeldSales():
        return stopWatching(_that);
      case GetHeldSaleByIdEvent():
        return getById(_that);
      case GetHeldSaleDetailsEvent():
        return getDetails(_that);
      case CreateHeldSaleEvent():
        return create(_that);
      case ResumeHeldSaleEvent():
        return resume(_that);
      case CancelHeldSaleEvent():
        return cancel(_that);
      case DeleteHeldSaleEvent():
        return delete(_that);
      case InsertHeldSaleItemEvent():
        return insertItem(_that);
      case UpdateHeldSaleItemEvent():
        return updateItem(_that);
      case DeleteHeldSaleItemEvent():
        return deleteItem(_that);
      case LoadHeldSaleItemsEvent():
        return loadItems(_that);
      case WatchHeldSaleItemsEvent():
        return watchItems(_that);
      case StopWatchingHeldSaleItems():
        return stopWatchingItems(_that);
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
    TResult? Function(LoadHeldSales value)? load,
    TResult? Function(WatchHeldSalesEvent value)? watch,
    TResult? Function(StopWatchingHeldSales value)? stopWatching,
    TResult? Function(GetHeldSaleByIdEvent value)? getById,
    TResult? Function(GetHeldSaleDetailsEvent value)? getDetails,
    TResult? Function(CreateHeldSaleEvent value)? create,
    TResult? Function(ResumeHeldSaleEvent value)? resume,
    TResult? Function(CancelHeldSaleEvent value)? cancel,
    TResult? Function(DeleteHeldSaleEvent value)? delete,
    TResult? Function(InsertHeldSaleItemEvent value)? insertItem,
    TResult? Function(UpdateHeldSaleItemEvent value)? updateItem,
    TResult? Function(DeleteHeldSaleItemEvent value)? deleteItem,
    TResult? Function(LoadHeldSaleItemsEvent value)? loadItems,
    TResult? Function(WatchHeldSaleItemsEvent value)? watchItems,
    TResult? Function(StopWatchingHeldSaleItems value)? stopWatchingItems,
  }) {
    final _that = this;
    switch (_that) {
      case LoadHeldSales() when load != null:
        return load(_that);
      case WatchHeldSalesEvent() when watch != null:
        return watch(_that);
      case StopWatchingHeldSales() when stopWatching != null:
        return stopWatching(_that);
      case GetHeldSaleByIdEvent() when getById != null:
        return getById(_that);
      case GetHeldSaleDetailsEvent() when getDetails != null:
        return getDetails(_that);
      case CreateHeldSaleEvent() when create != null:
        return create(_that);
      case ResumeHeldSaleEvent() when resume != null:
        return resume(_that);
      case CancelHeldSaleEvent() when cancel != null:
        return cancel(_that);
      case DeleteHeldSaleEvent() when delete != null:
        return delete(_that);
      case InsertHeldSaleItemEvent() when insertItem != null:
        return insertItem(_that);
      case UpdateHeldSaleItemEvent() when updateItem != null:
        return updateItem(_that);
      case DeleteHeldSaleItemEvent() when deleteItem != null:
        return deleteItem(_that);
      case LoadHeldSaleItemsEvent() when loadItems != null:
        return loadItems(_that);
      case WatchHeldSaleItemsEvent() when watchItems != null:
        return watchItems(_that);
      case StopWatchingHeldSaleItems() when stopWatchingItems != null:
        return stopWatchingItems(_that);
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
    TResult Function(
            int? terminalId, int? registerId, int? cashierId, String status)?
        load,
    TResult Function(int? terminalId, int? registerId, int? cashierId)? watch,
    TResult Function()? stopWatching,
    TResult Function(int heldSaleId)? getById,
    TResult Function(int heldSaleId)? getDetails,
    TResult Function(PosHeldSaleDetails details)? create,
    TResult Function(int heldSaleId)? resume,
    TResult Function(int heldSaleId, String reason, int? updatedBy)? cancel,
    TResult Function(int heldSaleId)? delete,
    TResult Function(PosHeldSaleItem item)? insertItem,
    TResult Function(PosHeldSaleItem item)? updateItem,
    TResult Function(int itemId)? deleteItem,
    TResult Function(int heldSaleId)? loadItems,
    TResult Function(int heldSaleId)? watchItems,
    TResult Function()? stopWatchingItems,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadHeldSales() when load != null:
        return load(
            _that.terminalId, _that.registerId, _that.cashierId, _that.status);
      case WatchHeldSalesEvent() when watch != null:
        return watch(_that.terminalId, _that.registerId, _that.cashierId);
      case StopWatchingHeldSales() when stopWatching != null:
        return stopWatching();
      case GetHeldSaleByIdEvent() when getById != null:
        return getById(_that.heldSaleId);
      case GetHeldSaleDetailsEvent() when getDetails != null:
        return getDetails(_that.heldSaleId);
      case CreateHeldSaleEvent() when create != null:
        return create(_that.details);
      case ResumeHeldSaleEvent() when resume != null:
        return resume(_that.heldSaleId);
      case CancelHeldSaleEvent() when cancel != null:
        return cancel(_that.heldSaleId, _that.reason, _that.updatedBy);
      case DeleteHeldSaleEvent() when delete != null:
        return delete(_that.heldSaleId);
      case InsertHeldSaleItemEvent() when insertItem != null:
        return insertItem(_that.item);
      case UpdateHeldSaleItemEvent() when updateItem != null:
        return updateItem(_that.item);
      case DeleteHeldSaleItemEvent() when deleteItem != null:
        return deleteItem(_that.itemId);
      case LoadHeldSaleItemsEvent() when loadItems != null:
        return loadItems(_that.heldSaleId);
      case WatchHeldSaleItemsEvent() when watchItems != null:
        return watchItems(_that.heldSaleId);
      case StopWatchingHeldSaleItems() when stopWatchingItems != null:
        return stopWatchingItems();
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
    required TResult Function(
            int? terminalId, int? registerId, int? cashierId, String status)
        load,
    required TResult Function(int? terminalId, int? registerId, int? cashierId)
        watch,
    required TResult Function() stopWatching,
    required TResult Function(int heldSaleId) getById,
    required TResult Function(int heldSaleId) getDetails,
    required TResult Function(PosHeldSaleDetails details) create,
    required TResult Function(int heldSaleId) resume,
    required TResult Function(int heldSaleId, String reason, int? updatedBy)
        cancel,
    required TResult Function(int heldSaleId) delete,
    required TResult Function(PosHeldSaleItem item) insertItem,
    required TResult Function(PosHeldSaleItem item) updateItem,
    required TResult Function(int itemId) deleteItem,
    required TResult Function(int heldSaleId) loadItems,
    required TResult Function(int heldSaleId) watchItems,
    required TResult Function() stopWatchingItems,
  }) {
    final _that = this;
    switch (_that) {
      case LoadHeldSales():
        return load(
            _that.terminalId, _that.registerId, _that.cashierId, _that.status);
      case WatchHeldSalesEvent():
        return watch(_that.terminalId, _that.registerId, _that.cashierId);
      case StopWatchingHeldSales():
        return stopWatching();
      case GetHeldSaleByIdEvent():
        return getById(_that.heldSaleId);
      case GetHeldSaleDetailsEvent():
        return getDetails(_that.heldSaleId);
      case CreateHeldSaleEvent():
        return create(_that.details);
      case ResumeHeldSaleEvent():
        return resume(_that.heldSaleId);
      case CancelHeldSaleEvent():
        return cancel(_that.heldSaleId, _that.reason, _that.updatedBy);
      case DeleteHeldSaleEvent():
        return delete(_that.heldSaleId);
      case InsertHeldSaleItemEvent():
        return insertItem(_that.item);
      case UpdateHeldSaleItemEvent():
        return updateItem(_that.item);
      case DeleteHeldSaleItemEvent():
        return deleteItem(_that.itemId);
      case LoadHeldSaleItemsEvent():
        return loadItems(_that.heldSaleId);
      case WatchHeldSaleItemsEvent():
        return watchItems(_that.heldSaleId);
      case StopWatchingHeldSaleItems():
        return stopWatchingItems();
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
    TResult? Function(
            int? terminalId, int? registerId, int? cashierId, String status)?
        load,
    TResult? Function(int? terminalId, int? registerId, int? cashierId)? watch,
    TResult? Function()? stopWatching,
    TResult? Function(int heldSaleId)? getById,
    TResult? Function(int heldSaleId)? getDetails,
    TResult? Function(PosHeldSaleDetails details)? create,
    TResult? Function(int heldSaleId)? resume,
    TResult? Function(int heldSaleId, String reason, int? updatedBy)? cancel,
    TResult? Function(int heldSaleId)? delete,
    TResult? Function(PosHeldSaleItem item)? insertItem,
    TResult? Function(PosHeldSaleItem item)? updateItem,
    TResult? Function(int itemId)? deleteItem,
    TResult? Function(int heldSaleId)? loadItems,
    TResult? Function(int heldSaleId)? watchItems,
    TResult? Function()? stopWatchingItems,
  }) {
    final _that = this;
    switch (_that) {
      case LoadHeldSales() when load != null:
        return load(
            _that.terminalId, _that.registerId, _that.cashierId, _that.status);
      case WatchHeldSalesEvent() when watch != null:
        return watch(_that.terminalId, _that.registerId, _that.cashierId);
      case StopWatchingHeldSales() when stopWatching != null:
        return stopWatching();
      case GetHeldSaleByIdEvent() when getById != null:
        return getById(_that.heldSaleId);
      case GetHeldSaleDetailsEvent() when getDetails != null:
        return getDetails(_that.heldSaleId);
      case CreateHeldSaleEvent() when create != null:
        return create(_that.details);
      case ResumeHeldSaleEvent() when resume != null:
        return resume(_that.heldSaleId);
      case CancelHeldSaleEvent() when cancel != null:
        return cancel(_that.heldSaleId, _that.reason, _that.updatedBy);
      case DeleteHeldSaleEvent() when delete != null:
        return delete(_that.heldSaleId);
      case InsertHeldSaleItemEvent() when insertItem != null:
        return insertItem(_that.item);
      case UpdateHeldSaleItemEvent() when updateItem != null:
        return updateItem(_that.item);
      case DeleteHeldSaleItemEvent() when deleteItem != null:
        return deleteItem(_that.itemId);
      case LoadHeldSaleItemsEvent() when loadItems != null:
        return loadItems(_that.heldSaleId);
      case WatchHeldSaleItemsEvent() when watchItems != null:
        return watchItems(_that.heldSaleId);
      case StopWatchingHeldSaleItems() when stopWatchingItems != null:
        return stopWatchingItems();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadHeldSales implements PosHeldSalesEvent {
  const LoadHeldSales(
      {this.terminalId, this.registerId, this.cashierId, this.status = 'held'});

  final int? terminalId;
  final int? registerId;
  final int? cashierId;
  @JsonKey()
  final String status;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadHeldSalesCopyWith<LoadHeldSales> get copyWith =>
      _$LoadHeldSalesCopyWithImpl<LoadHeldSales>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadHeldSales &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, terminalId, registerId, cashierId, status);

  @override
  String toString() {
    return 'PosHeldSalesEvent.load(terminalId: $terminalId, registerId: $registerId, cashierId: $cashierId, status: $status)';
  }
}

/// @nodoc
abstract mixin class $LoadHeldSalesCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $LoadHeldSalesCopyWith(
          LoadHeldSales value, $Res Function(LoadHeldSales) _then) =
      _$LoadHeldSalesCopyWithImpl;
  @useResult
  $Res call({int? terminalId, int? registerId, int? cashierId, String status});
}

/// @nodoc
class _$LoadHeldSalesCopyWithImpl<$Res>
    implements $LoadHeldSalesCopyWith<$Res> {
  _$LoadHeldSalesCopyWithImpl(this._self, this._then);

  final LoadHeldSales _self;
  final $Res Function(LoadHeldSales) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? terminalId = freezed,
    Object? registerId = freezed,
    Object? cashierId = freezed,
    Object? status = null,
  }) {
    return _then(LoadHeldSales(
      terminalId: freezed == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int?,
      registerId: freezed == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int?,
      cashierId: freezed == cashierId
          ? _self.cashierId
          : cashierId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class WatchHeldSalesEvent implements PosHeldSalesEvent {
  const WatchHeldSalesEvent({this.terminalId, this.registerId, this.cashierId});

  final int? terminalId;
  final int? registerId;
  final int? cashierId;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchHeldSalesEventCopyWith<WatchHeldSalesEvent> get copyWith =>
      _$WatchHeldSalesEventCopyWithImpl<WatchHeldSalesEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchHeldSalesEvent &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, terminalId, registerId, cashierId);

  @override
  String toString() {
    return 'PosHeldSalesEvent.watch(terminalId: $terminalId, registerId: $registerId, cashierId: $cashierId)';
  }
}

/// @nodoc
abstract mixin class $WatchHeldSalesEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $WatchHeldSalesEventCopyWith(
          WatchHeldSalesEvent value, $Res Function(WatchHeldSalesEvent) _then) =
      _$WatchHeldSalesEventCopyWithImpl;
  @useResult
  $Res call({int? terminalId, int? registerId, int? cashierId});
}

/// @nodoc
class _$WatchHeldSalesEventCopyWithImpl<$Res>
    implements $WatchHeldSalesEventCopyWith<$Res> {
  _$WatchHeldSalesEventCopyWithImpl(this._self, this._then);

  final WatchHeldSalesEvent _self;
  final $Res Function(WatchHeldSalesEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? terminalId = freezed,
    Object? registerId = freezed,
    Object? cashierId = freezed,
  }) {
    return _then(WatchHeldSalesEvent(
      terminalId: freezed == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int?,
      registerId: freezed == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int?,
      cashierId: freezed == cashierId
          ? _self.cashierId
          : cashierId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class StopWatchingHeldSales implements PosHeldSalesEvent {
  const StopWatchingHeldSales();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StopWatchingHeldSales);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PosHeldSalesEvent.stopWatching()';
  }
}

/// @nodoc

class GetHeldSaleByIdEvent implements PosHeldSalesEvent {
  const GetHeldSaleByIdEvent({required this.heldSaleId});

  final int heldSaleId;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetHeldSaleByIdEventCopyWith<GetHeldSaleByIdEvent> get copyWith =>
      _$GetHeldSaleByIdEventCopyWithImpl<GetHeldSaleByIdEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetHeldSaleByIdEvent &&
            (identical(other.heldSaleId, heldSaleId) ||
                other.heldSaleId == heldSaleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, heldSaleId);

  @override
  String toString() {
    return 'PosHeldSalesEvent.getById(heldSaleId: $heldSaleId)';
  }
}

/// @nodoc
abstract mixin class $GetHeldSaleByIdEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $GetHeldSaleByIdEventCopyWith(GetHeldSaleByIdEvent value,
          $Res Function(GetHeldSaleByIdEvent) _then) =
      _$GetHeldSaleByIdEventCopyWithImpl;
  @useResult
  $Res call({int heldSaleId});
}

/// @nodoc
class _$GetHeldSaleByIdEventCopyWithImpl<$Res>
    implements $GetHeldSaleByIdEventCopyWith<$Res> {
  _$GetHeldSaleByIdEventCopyWithImpl(this._self, this._then);

  final GetHeldSaleByIdEvent _self;
  final $Res Function(GetHeldSaleByIdEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? heldSaleId = null,
  }) {
    return _then(GetHeldSaleByIdEvent(
      heldSaleId: null == heldSaleId
          ? _self.heldSaleId
          : heldSaleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetHeldSaleDetailsEvent implements PosHeldSalesEvent {
  const GetHeldSaleDetailsEvent({required this.heldSaleId});

  final int heldSaleId;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetHeldSaleDetailsEventCopyWith<GetHeldSaleDetailsEvent> get copyWith =>
      _$GetHeldSaleDetailsEventCopyWithImpl<GetHeldSaleDetailsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetHeldSaleDetailsEvent &&
            (identical(other.heldSaleId, heldSaleId) ||
                other.heldSaleId == heldSaleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, heldSaleId);

  @override
  String toString() {
    return 'PosHeldSalesEvent.getDetails(heldSaleId: $heldSaleId)';
  }
}

/// @nodoc
abstract mixin class $GetHeldSaleDetailsEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $GetHeldSaleDetailsEventCopyWith(GetHeldSaleDetailsEvent value,
          $Res Function(GetHeldSaleDetailsEvent) _then) =
      _$GetHeldSaleDetailsEventCopyWithImpl;
  @useResult
  $Res call({int heldSaleId});
}

/// @nodoc
class _$GetHeldSaleDetailsEventCopyWithImpl<$Res>
    implements $GetHeldSaleDetailsEventCopyWith<$Res> {
  _$GetHeldSaleDetailsEventCopyWithImpl(this._self, this._then);

  final GetHeldSaleDetailsEvent _self;
  final $Res Function(GetHeldSaleDetailsEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? heldSaleId = null,
  }) {
    return _then(GetHeldSaleDetailsEvent(
      heldSaleId: null == heldSaleId
          ? _self.heldSaleId
          : heldSaleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CreateHeldSaleEvent implements PosHeldSalesEvent {
  const CreateHeldSaleEvent({required this.details});

  final PosHeldSaleDetails details;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateHeldSaleEventCopyWith<CreateHeldSaleEvent> get copyWith =>
      _$CreateHeldSaleEventCopyWithImpl<CreateHeldSaleEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateHeldSaleEvent &&
            (identical(other.details, details) || other.details == details));
  }

  @override
  int get hashCode => Object.hash(runtimeType, details);

  @override
  String toString() {
    return 'PosHeldSalesEvent.create(details: $details)';
  }
}

/// @nodoc
abstract mixin class $CreateHeldSaleEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $CreateHeldSaleEventCopyWith(
          CreateHeldSaleEvent value, $Res Function(CreateHeldSaleEvent) _then) =
      _$CreateHeldSaleEventCopyWithImpl;
  @useResult
  $Res call({PosHeldSaleDetails details});

  $PosHeldSaleDetailsCopyWith<$Res> get details;
}

/// @nodoc
class _$CreateHeldSaleEventCopyWithImpl<$Res>
    implements $CreateHeldSaleEventCopyWith<$Res> {
  _$CreateHeldSaleEventCopyWithImpl(this._self, this._then);

  final CreateHeldSaleEvent _self;
  final $Res Function(CreateHeldSaleEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? details = null,
  }) {
    return _then(CreateHeldSaleEvent(
      details: null == details
          ? _self.details
          : details // ignore: cast_nullable_to_non_nullable
              as PosHeldSaleDetails,
    ));
  }

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleDetailsCopyWith<$Res> get details {
    return $PosHeldSaleDetailsCopyWith<$Res>(_self.details, (value) {
      return _then(_self.copyWith(details: value));
    });
  }
}

/// @nodoc

class ResumeHeldSaleEvent implements PosHeldSalesEvent {
  const ResumeHeldSaleEvent({required this.heldSaleId});

  final int heldSaleId;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ResumeHeldSaleEventCopyWith<ResumeHeldSaleEvent> get copyWith =>
      _$ResumeHeldSaleEventCopyWithImpl<ResumeHeldSaleEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ResumeHeldSaleEvent &&
            (identical(other.heldSaleId, heldSaleId) ||
                other.heldSaleId == heldSaleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, heldSaleId);

  @override
  String toString() {
    return 'PosHeldSalesEvent.resume(heldSaleId: $heldSaleId)';
  }
}

/// @nodoc
abstract mixin class $ResumeHeldSaleEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $ResumeHeldSaleEventCopyWith(
          ResumeHeldSaleEvent value, $Res Function(ResumeHeldSaleEvent) _then) =
      _$ResumeHeldSaleEventCopyWithImpl;
  @useResult
  $Res call({int heldSaleId});
}

/// @nodoc
class _$ResumeHeldSaleEventCopyWithImpl<$Res>
    implements $ResumeHeldSaleEventCopyWith<$Res> {
  _$ResumeHeldSaleEventCopyWithImpl(this._self, this._then);

  final ResumeHeldSaleEvent _self;
  final $Res Function(ResumeHeldSaleEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? heldSaleId = null,
  }) {
    return _then(ResumeHeldSaleEvent(
      heldSaleId: null == heldSaleId
          ? _self.heldSaleId
          : heldSaleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CancelHeldSaleEvent implements PosHeldSalesEvent {
  const CancelHeldSaleEvent(
      {required this.heldSaleId, required this.reason, this.updatedBy});

  final int heldSaleId;
  final String reason;
  final int? updatedBy;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelHeldSaleEventCopyWith<CancelHeldSaleEvent> get copyWith =>
      _$CancelHeldSaleEventCopyWithImpl<CancelHeldSaleEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CancelHeldSaleEvent &&
            (identical(other.heldSaleId, heldSaleId) ||
                other.heldSaleId == heldSaleId) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, heldSaleId, reason, updatedBy);

  @override
  String toString() {
    return 'PosHeldSalesEvent.cancel(heldSaleId: $heldSaleId, reason: $reason, updatedBy: $updatedBy)';
  }
}

/// @nodoc
abstract mixin class $CancelHeldSaleEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $CancelHeldSaleEventCopyWith(
          CancelHeldSaleEvent value, $Res Function(CancelHeldSaleEvent) _then) =
      _$CancelHeldSaleEventCopyWithImpl;
  @useResult
  $Res call({int heldSaleId, String reason, int? updatedBy});
}

/// @nodoc
class _$CancelHeldSaleEventCopyWithImpl<$Res>
    implements $CancelHeldSaleEventCopyWith<$Res> {
  _$CancelHeldSaleEventCopyWithImpl(this._self, this._then);

  final CancelHeldSaleEvent _self;
  final $Res Function(CancelHeldSaleEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? heldSaleId = null,
    Object? reason = null,
    Object? updatedBy = freezed,
  }) {
    return _then(CancelHeldSaleEvent(
      heldSaleId: null == heldSaleId
          ? _self.heldSaleId
          : heldSaleId // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      updatedBy: freezed == updatedBy
          ? _self.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class DeleteHeldSaleEvent implements PosHeldSalesEvent {
  const DeleteHeldSaleEvent({required this.heldSaleId});

  final int heldSaleId;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteHeldSaleEventCopyWith<DeleteHeldSaleEvent> get copyWith =>
      _$DeleteHeldSaleEventCopyWithImpl<DeleteHeldSaleEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteHeldSaleEvent &&
            (identical(other.heldSaleId, heldSaleId) ||
                other.heldSaleId == heldSaleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, heldSaleId);

  @override
  String toString() {
    return 'PosHeldSalesEvent.delete(heldSaleId: $heldSaleId)';
  }
}

/// @nodoc
abstract mixin class $DeleteHeldSaleEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $DeleteHeldSaleEventCopyWith(
          DeleteHeldSaleEvent value, $Res Function(DeleteHeldSaleEvent) _then) =
      _$DeleteHeldSaleEventCopyWithImpl;
  @useResult
  $Res call({int heldSaleId});
}

/// @nodoc
class _$DeleteHeldSaleEventCopyWithImpl<$Res>
    implements $DeleteHeldSaleEventCopyWith<$Res> {
  _$DeleteHeldSaleEventCopyWithImpl(this._self, this._then);

  final DeleteHeldSaleEvent _self;
  final $Res Function(DeleteHeldSaleEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? heldSaleId = null,
  }) {
    return _then(DeleteHeldSaleEvent(
      heldSaleId: null == heldSaleId
          ? _self.heldSaleId
          : heldSaleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class InsertHeldSaleItemEvent implements PosHeldSalesEvent {
  const InsertHeldSaleItemEvent({required this.item});

  final PosHeldSaleItem item;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InsertHeldSaleItemEventCopyWith<InsertHeldSaleItemEvent> get copyWith =>
      _$InsertHeldSaleItemEventCopyWithImpl<InsertHeldSaleItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InsertHeldSaleItemEvent &&
            (identical(other.item, item) || other.item == item));
  }

  @override
  int get hashCode => Object.hash(runtimeType, item);

  @override
  String toString() {
    return 'PosHeldSalesEvent.insertItem(item: $item)';
  }
}

/// @nodoc
abstract mixin class $InsertHeldSaleItemEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $InsertHeldSaleItemEventCopyWith(InsertHeldSaleItemEvent value,
          $Res Function(InsertHeldSaleItemEvent) _then) =
      _$InsertHeldSaleItemEventCopyWithImpl;
  @useResult
  $Res call({PosHeldSaleItem item});

  $PosHeldSaleItemCopyWith<$Res> get item;
}

/// @nodoc
class _$InsertHeldSaleItemEventCopyWithImpl<$Res>
    implements $InsertHeldSaleItemEventCopyWith<$Res> {
  _$InsertHeldSaleItemEventCopyWithImpl(this._self, this._then);

  final InsertHeldSaleItemEvent _self;
  final $Res Function(InsertHeldSaleItemEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? item = null,
  }) {
    return _then(InsertHeldSaleItemEvent(
      item: null == item
          ? _self.item
          : item // ignore: cast_nullable_to_non_nullable
              as PosHeldSaleItem,
    ));
  }

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleItemCopyWith<$Res> get item {
    return $PosHeldSaleItemCopyWith<$Res>(_self.item, (value) {
      return _then(_self.copyWith(item: value));
    });
  }
}

/// @nodoc

class UpdateHeldSaleItemEvent implements PosHeldSalesEvent {
  const UpdateHeldSaleItemEvent({required this.item});

  final PosHeldSaleItem item;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateHeldSaleItemEventCopyWith<UpdateHeldSaleItemEvent> get copyWith =>
      _$UpdateHeldSaleItemEventCopyWithImpl<UpdateHeldSaleItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateHeldSaleItemEvent &&
            (identical(other.item, item) || other.item == item));
  }

  @override
  int get hashCode => Object.hash(runtimeType, item);

  @override
  String toString() {
    return 'PosHeldSalesEvent.updateItem(item: $item)';
  }
}

/// @nodoc
abstract mixin class $UpdateHeldSaleItemEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $UpdateHeldSaleItemEventCopyWith(UpdateHeldSaleItemEvent value,
          $Res Function(UpdateHeldSaleItemEvent) _then) =
      _$UpdateHeldSaleItemEventCopyWithImpl;
  @useResult
  $Res call({PosHeldSaleItem item});

  $PosHeldSaleItemCopyWith<$Res> get item;
}

/// @nodoc
class _$UpdateHeldSaleItemEventCopyWithImpl<$Res>
    implements $UpdateHeldSaleItemEventCopyWith<$Res> {
  _$UpdateHeldSaleItemEventCopyWithImpl(this._self, this._then);

  final UpdateHeldSaleItemEvent _self;
  final $Res Function(UpdateHeldSaleItemEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? item = null,
  }) {
    return _then(UpdateHeldSaleItemEvent(
      item: null == item
          ? _self.item
          : item // ignore: cast_nullable_to_non_nullable
              as PosHeldSaleItem,
    ));
  }

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleItemCopyWith<$Res> get item {
    return $PosHeldSaleItemCopyWith<$Res>(_self.item, (value) {
      return _then(_self.copyWith(item: value));
    });
  }
}

/// @nodoc

class DeleteHeldSaleItemEvent implements PosHeldSalesEvent {
  const DeleteHeldSaleItemEvent({required this.itemId});

  final int itemId;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteHeldSaleItemEventCopyWith<DeleteHeldSaleItemEvent> get copyWith =>
      _$DeleteHeldSaleItemEventCopyWithImpl<DeleteHeldSaleItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteHeldSaleItemEvent &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemId);

  @override
  String toString() {
    return 'PosHeldSalesEvent.deleteItem(itemId: $itemId)';
  }
}

/// @nodoc
abstract mixin class $DeleteHeldSaleItemEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $DeleteHeldSaleItemEventCopyWith(DeleteHeldSaleItemEvent value,
          $Res Function(DeleteHeldSaleItemEvent) _then) =
      _$DeleteHeldSaleItemEventCopyWithImpl;
  @useResult
  $Res call({int itemId});
}

/// @nodoc
class _$DeleteHeldSaleItemEventCopyWithImpl<$Res>
    implements $DeleteHeldSaleItemEventCopyWith<$Res> {
  _$DeleteHeldSaleItemEventCopyWithImpl(this._self, this._then);

  final DeleteHeldSaleItemEvent _self;
  final $Res Function(DeleteHeldSaleItemEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemId = null,
  }) {
    return _then(DeleteHeldSaleItemEvent(
      itemId: null == itemId
          ? _self.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadHeldSaleItemsEvent implements PosHeldSalesEvent {
  const LoadHeldSaleItemsEvent({required this.heldSaleId});

  final int heldSaleId;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadHeldSaleItemsEventCopyWith<LoadHeldSaleItemsEvent> get copyWith =>
      _$LoadHeldSaleItemsEventCopyWithImpl<LoadHeldSaleItemsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadHeldSaleItemsEvent &&
            (identical(other.heldSaleId, heldSaleId) ||
                other.heldSaleId == heldSaleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, heldSaleId);

  @override
  String toString() {
    return 'PosHeldSalesEvent.loadItems(heldSaleId: $heldSaleId)';
  }
}

/// @nodoc
abstract mixin class $LoadHeldSaleItemsEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $LoadHeldSaleItemsEventCopyWith(LoadHeldSaleItemsEvent value,
          $Res Function(LoadHeldSaleItemsEvent) _then) =
      _$LoadHeldSaleItemsEventCopyWithImpl;
  @useResult
  $Res call({int heldSaleId});
}

/// @nodoc
class _$LoadHeldSaleItemsEventCopyWithImpl<$Res>
    implements $LoadHeldSaleItemsEventCopyWith<$Res> {
  _$LoadHeldSaleItemsEventCopyWithImpl(this._self, this._then);

  final LoadHeldSaleItemsEvent _self;
  final $Res Function(LoadHeldSaleItemsEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? heldSaleId = null,
  }) {
    return _then(LoadHeldSaleItemsEvent(
      heldSaleId: null == heldSaleId
          ? _self.heldSaleId
          : heldSaleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchHeldSaleItemsEvent implements PosHeldSalesEvent {
  const WatchHeldSaleItemsEvent({required this.heldSaleId});

  final int heldSaleId;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchHeldSaleItemsEventCopyWith<WatchHeldSaleItemsEvent> get copyWith =>
      _$WatchHeldSaleItemsEventCopyWithImpl<WatchHeldSaleItemsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchHeldSaleItemsEvent &&
            (identical(other.heldSaleId, heldSaleId) ||
                other.heldSaleId == heldSaleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, heldSaleId);

  @override
  String toString() {
    return 'PosHeldSalesEvent.watchItems(heldSaleId: $heldSaleId)';
  }
}

/// @nodoc
abstract mixin class $WatchHeldSaleItemsEventCopyWith<$Res>
    implements $PosHeldSalesEventCopyWith<$Res> {
  factory $WatchHeldSaleItemsEventCopyWith(WatchHeldSaleItemsEvent value,
          $Res Function(WatchHeldSaleItemsEvent) _then) =
      _$WatchHeldSaleItemsEventCopyWithImpl;
  @useResult
  $Res call({int heldSaleId});
}

/// @nodoc
class _$WatchHeldSaleItemsEventCopyWithImpl<$Res>
    implements $WatchHeldSaleItemsEventCopyWith<$Res> {
  _$WatchHeldSaleItemsEventCopyWithImpl(this._self, this._then);

  final WatchHeldSaleItemsEvent _self;
  final $Res Function(WatchHeldSaleItemsEvent) _then;

  /// Create a copy of PosHeldSalesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? heldSaleId = null,
  }) {
    return _then(WatchHeldSaleItemsEvent(
      heldSaleId: null == heldSaleId
          ? _self.heldSaleId
          : heldSaleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class StopWatchingHeldSaleItems implements PosHeldSalesEvent {
  const StopWatchingHeldSaleItems();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StopWatchingHeldSaleItems);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PosHeldSalesEvent.stopWatchingItems()';
  }
}

// dart format on
