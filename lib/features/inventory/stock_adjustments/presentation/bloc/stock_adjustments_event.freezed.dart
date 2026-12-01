// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_adjustments_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockAdjustmentsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StockAdjustmentsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockAdjustmentsEvent()';
  }
}

/// @nodoc
class $StockAdjustmentsEventCopyWith<$Res> {
  $StockAdjustmentsEventCopyWith(
      StockAdjustmentsEvent _, $Res Function(StockAdjustmentsEvent) __);
}

/// Adds pattern-matching-related methods to [StockAdjustmentsEvent].
extension StockAdjustmentsEventPatterns on StockAdjustmentsEvent {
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
    TResult Function(LoadAll value)? loadAll,
    TResult Function(LoadById value)? loadById,
    TResult Function(LoadByNumber value)? loadByNumber,
    TResult Function(LoadByStore value)? loadByStore,
    TResult Function(LoadByStatus value)? loadByStatus,
    TResult Function(CreateAdjustment value)? create,
    TResult Function(UpdateAdjustment value)? update,
    TResult Function(DeleteAdjustment value)? delete,
    TResult Function(WatchAll value)? watchAll,
    TResult Function(WatchByStore value)? watchByStore,
    TResult Function(AdjustmentsChanged value)? adjustmentsChanged,
    TResult Function(LoadItems value)? loadItems,
    TResult Function(WatchItems value)? watchItems,
    TResult Function(ItemsChanged value)? itemsChanged,
    TResult Function(AddItem value)? addItem,
    TResult Function(UpdateItem value)? updateItem,
    TResult Function(DeleteItem value)? deleteItem,
    TResult Function(ReplaceItems value)? replaceItems,
    TResult Function(ApproveAdjustment value)? approve,
    TResult Function(ApplyAdjustment value)? apply,
    TResult Function(CancelAdjustment value)? cancel,
    TResult Function(ClearSelected value)? clearSelected,
    TResult Function(ClearMessages value)? clearMessages,
    TResult Function(StreamError value)? streamError,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAll() when loadAll != null:
        return loadAll(_that);
      case LoadById() when loadById != null:
        return loadById(_that);
      case LoadByNumber() when loadByNumber != null:
        return loadByNumber(_that);
      case LoadByStore() when loadByStore != null:
        return loadByStore(_that);
      case LoadByStatus() when loadByStatus != null:
        return loadByStatus(_that);
      case CreateAdjustment() when create != null:
        return create(_that);
      case UpdateAdjustment() when update != null:
        return update(_that);
      case DeleteAdjustment() when delete != null:
        return delete(_that);
      case WatchAll() when watchAll != null:
        return watchAll(_that);
      case WatchByStore() when watchByStore != null:
        return watchByStore(_that);
      case AdjustmentsChanged() when adjustmentsChanged != null:
        return adjustmentsChanged(_that);
      case LoadItems() when loadItems != null:
        return loadItems(_that);
      case WatchItems() when watchItems != null:
        return watchItems(_that);
      case ItemsChanged() when itemsChanged != null:
        return itemsChanged(_that);
      case AddItem() when addItem != null:
        return addItem(_that);
      case UpdateItem() when updateItem != null:
        return updateItem(_that);
      case DeleteItem() when deleteItem != null:
        return deleteItem(_that);
      case ReplaceItems() when replaceItems != null:
        return replaceItems(_that);
      case ApproveAdjustment() when approve != null:
        return approve(_that);
      case ApplyAdjustment() when apply != null:
        return apply(_that);
      case CancelAdjustment() when cancel != null:
        return cancel(_that);
      case ClearSelected() when clearSelected != null:
        return clearSelected(_that);
      case ClearMessages() when clearMessages != null:
        return clearMessages(_that);
      case StreamError() when streamError != null:
        return streamError(_that);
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
    required TResult Function(LoadAll value) loadAll,
    required TResult Function(LoadById value) loadById,
    required TResult Function(LoadByNumber value) loadByNumber,
    required TResult Function(LoadByStore value) loadByStore,
    required TResult Function(LoadByStatus value) loadByStatus,
    required TResult Function(CreateAdjustment value) create,
    required TResult Function(UpdateAdjustment value) update,
    required TResult Function(DeleteAdjustment value) delete,
    required TResult Function(WatchAll value) watchAll,
    required TResult Function(WatchByStore value) watchByStore,
    required TResult Function(AdjustmentsChanged value) adjustmentsChanged,
    required TResult Function(LoadItems value) loadItems,
    required TResult Function(WatchItems value) watchItems,
    required TResult Function(ItemsChanged value) itemsChanged,
    required TResult Function(AddItem value) addItem,
    required TResult Function(UpdateItem value) updateItem,
    required TResult Function(DeleteItem value) deleteItem,
    required TResult Function(ReplaceItems value) replaceItems,
    required TResult Function(ApproveAdjustment value) approve,
    required TResult Function(ApplyAdjustment value) apply,
    required TResult Function(CancelAdjustment value) cancel,
    required TResult Function(ClearSelected value) clearSelected,
    required TResult Function(ClearMessages value) clearMessages,
    required TResult Function(StreamError value) streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAll():
        return loadAll(_that);
      case LoadById():
        return loadById(_that);
      case LoadByNumber():
        return loadByNumber(_that);
      case LoadByStore():
        return loadByStore(_that);
      case LoadByStatus():
        return loadByStatus(_that);
      case CreateAdjustment():
        return create(_that);
      case UpdateAdjustment():
        return update(_that);
      case DeleteAdjustment():
        return delete(_that);
      case WatchAll():
        return watchAll(_that);
      case WatchByStore():
        return watchByStore(_that);
      case AdjustmentsChanged():
        return adjustmentsChanged(_that);
      case LoadItems():
        return loadItems(_that);
      case WatchItems():
        return watchItems(_that);
      case ItemsChanged():
        return itemsChanged(_that);
      case AddItem():
        return addItem(_that);
      case UpdateItem():
        return updateItem(_that);
      case DeleteItem():
        return deleteItem(_that);
      case ReplaceItems():
        return replaceItems(_that);
      case ApproveAdjustment():
        return approve(_that);
      case ApplyAdjustment():
        return apply(_that);
      case CancelAdjustment():
        return cancel(_that);
      case ClearSelected():
        return clearSelected(_that);
      case ClearMessages():
        return clearMessages(_that);
      case StreamError():
        return streamError(_that);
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
    TResult? Function(LoadAll value)? loadAll,
    TResult? Function(LoadById value)? loadById,
    TResult? Function(LoadByNumber value)? loadByNumber,
    TResult? Function(LoadByStore value)? loadByStore,
    TResult? Function(LoadByStatus value)? loadByStatus,
    TResult? Function(CreateAdjustment value)? create,
    TResult? Function(UpdateAdjustment value)? update,
    TResult? Function(DeleteAdjustment value)? delete,
    TResult? Function(WatchAll value)? watchAll,
    TResult? Function(WatchByStore value)? watchByStore,
    TResult? Function(AdjustmentsChanged value)? adjustmentsChanged,
    TResult? Function(LoadItems value)? loadItems,
    TResult? Function(WatchItems value)? watchItems,
    TResult? Function(ItemsChanged value)? itemsChanged,
    TResult? Function(AddItem value)? addItem,
    TResult? Function(UpdateItem value)? updateItem,
    TResult? Function(DeleteItem value)? deleteItem,
    TResult? Function(ReplaceItems value)? replaceItems,
    TResult? Function(ApproveAdjustment value)? approve,
    TResult? Function(ApplyAdjustment value)? apply,
    TResult? Function(CancelAdjustment value)? cancel,
    TResult? Function(ClearSelected value)? clearSelected,
    TResult? Function(ClearMessages value)? clearMessages,
    TResult? Function(StreamError value)? streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAll() when loadAll != null:
        return loadAll(_that);
      case LoadById() when loadById != null:
        return loadById(_that);
      case LoadByNumber() when loadByNumber != null:
        return loadByNumber(_that);
      case LoadByStore() when loadByStore != null:
        return loadByStore(_that);
      case LoadByStatus() when loadByStatus != null:
        return loadByStatus(_that);
      case CreateAdjustment() when create != null:
        return create(_that);
      case UpdateAdjustment() when update != null:
        return update(_that);
      case DeleteAdjustment() when delete != null:
        return delete(_that);
      case WatchAll() when watchAll != null:
        return watchAll(_that);
      case WatchByStore() when watchByStore != null:
        return watchByStore(_that);
      case AdjustmentsChanged() when adjustmentsChanged != null:
        return adjustmentsChanged(_that);
      case LoadItems() when loadItems != null:
        return loadItems(_that);
      case WatchItems() when watchItems != null:
        return watchItems(_that);
      case ItemsChanged() when itemsChanged != null:
        return itemsChanged(_that);
      case AddItem() when addItem != null:
        return addItem(_that);
      case UpdateItem() when updateItem != null:
        return updateItem(_that);
      case DeleteItem() when deleteItem != null:
        return deleteItem(_that);
      case ReplaceItems() when replaceItems != null:
        return replaceItems(_that);
      case ApproveAdjustment() when approve != null:
        return approve(_that);
      case ApplyAdjustment() when apply != null:
        return apply(_that);
      case CancelAdjustment() when cancel != null:
        return cancel(_that);
      case ClearSelected() when clearSelected != null:
        return clearSelected(_that);
      case ClearMessages() when clearMessages != null:
        return clearMessages(_that);
      case StreamError() when streamError != null:
        return streamError(_that);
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
    TResult Function(int id)? loadById,
    TResult Function(String number)? loadByNumber,
    TResult Function(int storeId)? loadByStore,
    TResult Function(String status)? loadByStatus,
    TResult Function(StockAdjustment adjustment)? create,
    TResult Function(StockAdjustment adjustment)? update,
    TResult Function(int id)? delete,
    TResult Function()? watchAll,
    TResult Function(int storeId)? watchByStore,
    TResult Function(List<StockAdjustment> adjustments)? adjustmentsChanged,
    TResult Function(int adjustmentId)? loadItems,
    TResult Function(int adjustmentId)? watchItems,
    TResult Function(List<StockAdjustmentItem> items)? itemsChanged,
    TResult Function(StockAdjustmentItem item)? addItem,
    TResult Function(StockAdjustmentItem item)? updateItem,
    TResult Function(int itemId)? deleteItem,
    TResult Function(int adjustmentId, List<StockAdjustmentItem> items)?
        replaceItems,
    TResult Function(int id, String? approvedBy)? approve,
    TResult Function(int id, String? appliedBy)? apply,
    TResult Function(int id)? cancel,
    TResult Function()? clearSelected,
    TResult Function()? clearMessages,
    TResult Function(String message)? streamError,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAll() when loadAll != null:
        return loadAll();
      case LoadById() when loadById != null:
        return loadById(_that.id);
      case LoadByNumber() when loadByNumber != null:
        return loadByNumber(_that.number);
      case LoadByStore() when loadByStore != null:
        return loadByStore(_that.storeId);
      case LoadByStatus() when loadByStatus != null:
        return loadByStatus(_that.status);
      case CreateAdjustment() when create != null:
        return create(_that.adjustment);
      case UpdateAdjustment() when update != null:
        return update(_that.adjustment);
      case DeleteAdjustment() when delete != null:
        return delete(_that.id);
      case WatchAll() when watchAll != null:
        return watchAll();
      case WatchByStore() when watchByStore != null:
        return watchByStore(_that.storeId);
      case AdjustmentsChanged() when adjustmentsChanged != null:
        return adjustmentsChanged(_that.adjustments);
      case LoadItems() when loadItems != null:
        return loadItems(_that.adjustmentId);
      case WatchItems() when watchItems != null:
        return watchItems(_that.adjustmentId);
      case ItemsChanged() when itemsChanged != null:
        return itemsChanged(_that.items);
      case AddItem() when addItem != null:
        return addItem(_that.item);
      case UpdateItem() when updateItem != null:
        return updateItem(_that.item);
      case DeleteItem() when deleteItem != null:
        return deleteItem(_that.itemId);
      case ReplaceItems() when replaceItems != null:
        return replaceItems(_that.adjustmentId, _that.items);
      case ApproveAdjustment() when approve != null:
        return approve(_that.id, _that.approvedBy);
      case ApplyAdjustment() when apply != null:
        return apply(_that.id, _that.appliedBy);
      case CancelAdjustment() when cancel != null:
        return cancel(_that.id);
      case ClearSelected() when clearSelected != null:
        return clearSelected();
      case ClearMessages() when clearMessages != null:
        return clearMessages();
      case StreamError() when streamError != null:
        return streamError(_that.message);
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
    required TResult Function(int id) loadById,
    required TResult Function(String number) loadByNumber,
    required TResult Function(int storeId) loadByStore,
    required TResult Function(String status) loadByStatus,
    required TResult Function(StockAdjustment adjustment) create,
    required TResult Function(StockAdjustment adjustment) update,
    required TResult Function(int id) delete,
    required TResult Function() watchAll,
    required TResult Function(int storeId) watchByStore,
    required TResult Function(List<StockAdjustment> adjustments)
        adjustmentsChanged,
    required TResult Function(int adjustmentId) loadItems,
    required TResult Function(int adjustmentId) watchItems,
    required TResult Function(List<StockAdjustmentItem> items) itemsChanged,
    required TResult Function(StockAdjustmentItem item) addItem,
    required TResult Function(StockAdjustmentItem item) updateItem,
    required TResult Function(int itemId) deleteItem,
    required TResult Function(int adjustmentId, List<StockAdjustmentItem> items)
        replaceItems,
    required TResult Function(int id, String? approvedBy) approve,
    required TResult Function(int id, String? appliedBy) apply,
    required TResult Function(int id) cancel,
    required TResult Function() clearSelected,
    required TResult Function() clearMessages,
    required TResult Function(String message) streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAll():
        return loadAll();
      case LoadById():
        return loadById(_that.id);
      case LoadByNumber():
        return loadByNumber(_that.number);
      case LoadByStore():
        return loadByStore(_that.storeId);
      case LoadByStatus():
        return loadByStatus(_that.status);
      case CreateAdjustment():
        return create(_that.adjustment);
      case UpdateAdjustment():
        return update(_that.adjustment);
      case DeleteAdjustment():
        return delete(_that.id);
      case WatchAll():
        return watchAll();
      case WatchByStore():
        return watchByStore(_that.storeId);
      case AdjustmentsChanged():
        return adjustmentsChanged(_that.adjustments);
      case LoadItems():
        return loadItems(_that.adjustmentId);
      case WatchItems():
        return watchItems(_that.adjustmentId);
      case ItemsChanged():
        return itemsChanged(_that.items);
      case AddItem():
        return addItem(_that.item);
      case UpdateItem():
        return updateItem(_that.item);
      case DeleteItem():
        return deleteItem(_that.itemId);
      case ReplaceItems():
        return replaceItems(_that.adjustmentId, _that.items);
      case ApproveAdjustment():
        return approve(_that.id, _that.approvedBy);
      case ApplyAdjustment():
        return apply(_that.id, _that.appliedBy);
      case CancelAdjustment():
        return cancel(_that.id);
      case ClearSelected():
        return clearSelected();
      case ClearMessages():
        return clearMessages();
      case StreamError():
        return streamError(_that.message);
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
    TResult? Function(int id)? loadById,
    TResult? Function(String number)? loadByNumber,
    TResult? Function(int storeId)? loadByStore,
    TResult? Function(String status)? loadByStatus,
    TResult? Function(StockAdjustment adjustment)? create,
    TResult? Function(StockAdjustment adjustment)? update,
    TResult? Function(int id)? delete,
    TResult? Function()? watchAll,
    TResult? Function(int storeId)? watchByStore,
    TResult? Function(List<StockAdjustment> adjustments)? adjustmentsChanged,
    TResult? Function(int adjustmentId)? loadItems,
    TResult? Function(int adjustmentId)? watchItems,
    TResult? Function(List<StockAdjustmentItem> items)? itemsChanged,
    TResult? Function(StockAdjustmentItem item)? addItem,
    TResult? Function(StockAdjustmentItem item)? updateItem,
    TResult? Function(int itemId)? deleteItem,
    TResult? Function(int adjustmentId, List<StockAdjustmentItem> items)?
        replaceItems,
    TResult? Function(int id, String? approvedBy)? approve,
    TResult? Function(int id, String? appliedBy)? apply,
    TResult? Function(int id)? cancel,
    TResult? Function()? clearSelected,
    TResult? Function()? clearMessages,
    TResult? Function(String message)? streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAll() when loadAll != null:
        return loadAll();
      case LoadById() when loadById != null:
        return loadById(_that.id);
      case LoadByNumber() when loadByNumber != null:
        return loadByNumber(_that.number);
      case LoadByStore() when loadByStore != null:
        return loadByStore(_that.storeId);
      case LoadByStatus() when loadByStatus != null:
        return loadByStatus(_that.status);
      case CreateAdjustment() when create != null:
        return create(_that.adjustment);
      case UpdateAdjustment() when update != null:
        return update(_that.adjustment);
      case DeleteAdjustment() when delete != null:
        return delete(_that.id);
      case WatchAll() when watchAll != null:
        return watchAll();
      case WatchByStore() when watchByStore != null:
        return watchByStore(_that.storeId);
      case AdjustmentsChanged() when adjustmentsChanged != null:
        return adjustmentsChanged(_that.adjustments);
      case LoadItems() when loadItems != null:
        return loadItems(_that.adjustmentId);
      case WatchItems() when watchItems != null:
        return watchItems(_that.adjustmentId);
      case ItemsChanged() when itemsChanged != null:
        return itemsChanged(_that.items);
      case AddItem() when addItem != null:
        return addItem(_that.item);
      case UpdateItem() when updateItem != null:
        return updateItem(_that.item);
      case DeleteItem() when deleteItem != null:
        return deleteItem(_that.itemId);
      case ReplaceItems() when replaceItems != null:
        return replaceItems(_that.adjustmentId, _that.items);
      case ApproveAdjustment() when approve != null:
        return approve(_that.id, _that.approvedBy);
      case ApplyAdjustment() when apply != null:
        return apply(_that.id, _that.appliedBy);
      case CancelAdjustment() when cancel != null:
        return cancel(_that.id);
      case ClearSelected() when clearSelected != null:
        return clearSelected();
      case ClearMessages() when clearMessages != null:
        return clearMessages();
      case StreamError() when streamError != null:
        return streamError(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAll implements StockAdjustmentsEvent {
  const LoadAll();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAll);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockAdjustmentsEvent.loadAll()';
  }
}

/// @nodoc

class LoadById implements StockAdjustmentsEvent {
  const LoadById(this.id);

  final int id;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadByIdCopyWith<LoadById> get copyWith =>
      _$LoadByIdCopyWithImpl<LoadById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.loadById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadByIdCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $LoadByIdCopyWith(LoadById value, $Res Function(LoadById) _then) =
      _$LoadByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadByIdCopyWithImpl<$Res> implements $LoadByIdCopyWith<$Res> {
  _$LoadByIdCopyWithImpl(this._self, this._then);

  final LoadById _self;
  final $Res Function(LoadById) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadById(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadByNumber implements StockAdjustmentsEvent {
  const LoadByNumber(this.number);

  final String number;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadByNumberCopyWith<LoadByNumber> get copyWith =>
      _$LoadByNumberCopyWithImpl<LoadByNumber>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadByNumber &&
            (identical(other.number, number) || other.number == number));
  }

  @override
  int get hashCode => Object.hash(runtimeType, number);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.loadByNumber(number: $number)';
  }
}

/// @nodoc
abstract mixin class $LoadByNumberCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $LoadByNumberCopyWith(
          LoadByNumber value, $Res Function(LoadByNumber) _then) =
      _$LoadByNumberCopyWithImpl;
  @useResult
  $Res call({String number});
}

/// @nodoc
class _$LoadByNumberCopyWithImpl<$Res> implements $LoadByNumberCopyWith<$Res> {
  _$LoadByNumberCopyWithImpl(this._self, this._then);

  final LoadByNumber _self;
  final $Res Function(LoadByNumber) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? number = null,
  }) {
    return _then(LoadByNumber(
      null == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadByStore implements StockAdjustmentsEvent {
  const LoadByStore(this.storeId);

  final int storeId;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadByStoreCopyWith<LoadByStore> get copyWith =>
      _$LoadByStoreCopyWithImpl<LoadByStore>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadByStore &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.loadByStore(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $LoadByStoreCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $LoadByStoreCopyWith(
          LoadByStore value, $Res Function(LoadByStore) _then) =
      _$LoadByStoreCopyWithImpl;
  @useResult
  $Res call({int storeId});
}

/// @nodoc
class _$LoadByStoreCopyWithImpl<$Res> implements $LoadByStoreCopyWith<$Res> {
  _$LoadByStoreCopyWithImpl(this._self, this._then);

  final LoadByStore _self;
  final $Res Function(LoadByStore) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
  }) {
    return _then(LoadByStore(
      null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadByStatus implements StockAdjustmentsEvent {
  const LoadByStatus(this.status);

  final String status;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadByStatusCopyWith<LoadByStatus> get copyWith =>
      _$LoadByStatusCopyWithImpl<LoadByStatus>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadByStatus &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.loadByStatus(status: $status)';
  }
}

/// @nodoc
abstract mixin class $LoadByStatusCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $LoadByStatusCopyWith(
          LoadByStatus value, $Res Function(LoadByStatus) _then) =
      _$LoadByStatusCopyWithImpl;
  @useResult
  $Res call({String status});
}

/// @nodoc
class _$LoadByStatusCopyWithImpl<$Res> implements $LoadByStatusCopyWith<$Res> {
  _$LoadByStatusCopyWithImpl(this._self, this._then);

  final LoadByStatus _self;
  final $Res Function(LoadByStatus) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
  }) {
    return _then(LoadByStatus(
      null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CreateAdjustment implements StockAdjustmentsEvent {
  const CreateAdjustment(this.adjustment);

  final StockAdjustment adjustment;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateAdjustmentCopyWith<CreateAdjustment> get copyWith =>
      _$CreateAdjustmentCopyWithImpl<CreateAdjustment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateAdjustment &&
            (identical(other.adjustment, adjustment) ||
                other.adjustment == adjustment));
  }

  @override
  int get hashCode => Object.hash(runtimeType, adjustment);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.create(adjustment: $adjustment)';
  }
}

/// @nodoc
abstract mixin class $CreateAdjustmentCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $CreateAdjustmentCopyWith(
          CreateAdjustment value, $Res Function(CreateAdjustment) _then) =
      _$CreateAdjustmentCopyWithImpl;
  @useResult
  $Res call({StockAdjustment adjustment});

  $StockAdjustmentCopyWith<$Res> get adjustment;
}

/// @nodoc
class _$CreateAdjustmentCopyWithImpl<$Res>
    implements $CreateAdjustmentCopyWith<$Res> {
  _$CreateAdjustmentCopyWithImpl(this._self, this._then);

  final CreateAdjustment _self;
  final $Res Function(CreateAdjustment) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? adjustment = null,
  }) {
    return _then(CreateAdjustment(
      null == adjustment
          ? _self.adjustment
          : adjustment // ignore: cast_nullable_to_non_nullable
              as StockAdjustment,
    ));
  }

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockAdjustmentCopyWith<$Res> get adjustment {
    return $StockAdjustmentCopyWith<$Res>(_self.adjustment, (value) {
      return _then(_self.copyWith(adjustment: value));
    });
  }
}

/// @nodoc

class UpdateAdjustment implements StockAdjustmentsEvent {
  const UpdateAdjustment(this.adjustment);

  final StockAdjustment adjustment;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateAdjustmentCopyWith<UpdateAdjustment> get copyWith =>
      _$UpdateAdjustmentCopyWithImpl<UpdateAdjustment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateAdjustment &&
            (identical(other.adjustment, adjustment) ||
                other.adjustment == adjustment));
  }

  @override
  int get hashCode => Object.hash(runtimeType, adjustment);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.update(adjustment: $adjustment)';
  }
}

/// @nodoc
abstract mixin class $UpdateAdjustmentCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $UpdateAdjustmentCopyWith(
          UpdateAdjustment value, $Res Function(UpdateAdjustment) _then) =
      _$UpdateAdjustmentCopyWithImpl;
  @useResult
  $Res call({StockAdjustment adjustment});

  $StockAdjustmentCopyWith<$Res> get adjustment;
}

/// @nodoc
class _$UpdateAdjustmentCopyWithImpl<$Res>
    implements $UpdateAdjustmentCopyWith<$Res> {
  _$UpdateAdjustmentCopyWithImpl(this._self, this._then);

  final UpdateAdjustment _self;
  final $Res Function(UpdateAdjustment) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? adjustment = null,
  }) {
    return _then(UpdateAdjustment(
      null == adjustment
          ? _self.adjustment
          : adjustment // ignore: cast_nullable_to_non_nullable
              as StockAdjustment,
    ));
  }

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockAdjustmentCopyWith<$Res> get adjustment {
    return $StockAdjustmentCopyWith<$Res>(_self.adjustment, (value) {
      return _then(_self.copyWith(adjustment: value));
    });
  }
}

/// @nodoc

class DeleteAdjustment implements StockAdjustmentsEvent {
  const DeleteAdjustment(this.id);

  final int id;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteAdjustmentCopyWith<DeleteAdjustment> get copyWith =>
      _$DeleteAdjustmentCopyWithImpl<DeleteAdjustment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteAdjustment &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeleteAdjustmentCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $DeleteAdjustmentCopyWith(
          DeleteAdjustment value, $Res Function(DeleteAdjustment) _then) =
      _$DeleteAdjustmentCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteAdjustmentCopyWithImpl<$Res>
    implements $DeleteAdjustmentCopyWith<$Res> {
  _$DeleteAdjustmentCopyWithImpl(this._self, this._then);

  final DeleteAdjustment _self;
  final $Res Function(DeleteAdjustment) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeleteAdjustment(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchAll implements StockAdjustmentsEvent {
  const WatchAll();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchAll);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockAdjustmentsEvent.watchAll()';
  }
}

/// @nodoc

class WatchByStore implements StockAdjustmentsEvent {
  const WatchByStore(this.storeId);

  final int storeId;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchByStoreCopyWith<WatchByStore> get copyWith =>
      _$WatchByStoreCopyWithImpl<WatchByStore>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchByStore &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.watchByStore(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $WatchByStoreCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $WatchByStoreCopyWith(
          WatchByStore value, $Res Function(WatchByStore) _then) =
      _$WatchByStoreCopyWithImpl;
  @useResult
  $Res call({int storeId});
}

/// @nodoc
class _$WatchByStoreCopyWithImpl<$Res> implements $WatchByStoreCopyWith<$Res> {
  _$WatchByStoreCopyWithImpl(this._self, this._then);

  final WatchByStore _self;
  final $Res Function(WatchByStore) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
  }) {
    return _then(WatchByStore(
      null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class AdjustmentsChanged implements StockAdjustmentsEvent {
  const AdjustmentsChanged(final List<StockAdjustment> adjustments)
      : _adjustments = adjustments;

  final List<StockAdjustment> _adjustments;
  List<StockAdjustment> get adjustments {
    if (_adjustments is EqualUnmodifiableListView) return _adjustments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_adjustments);
  }

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AdjustmentsChangedCopyWith<AdjustmentsChanged> get copyWith =>
      _$AdjustmentsChangedCopyWithImpl<AdjustmentsChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AdjustmentsChanged &&
            const DeepCollectionEquality()
                .equals(other._adjustments, _adjustments));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_adjustments));

  @override
  String toString() {
    return 'StockAdjustmentsEvent.adjustmentsChanged(adjustments: $adjustments)';
  }
}

/// @nodoc
abstract mixin class $AdjustmentsChangedCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $AdjustmentsChangedCopyWith(
          AdjustmentsChanged value, $Res Function(AdjustmentsChanged) _then) =
      _$AdjustmentsChangedCopyWithImpl;
  @useResult
  $Res call({List<StockAdjustment> adjustments});
}

/// @nodoc
class _$AdjustmentsChangedCopyWithImpl<$Res>
    implements $AdjustmentsChangedCopyWith<$Res> {
  _$AdjustmentsChangedCopyWithImpl(this._self, this._then);

  final AdjustmentsChanged _self;
  final $Res Function(AdjustmentsChanged) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? adjustments = null,
  }) {
    return _then(AdjustmentsChanged(
      null == adjustments
          ? _self._adjustments
          : adjustments // ignore: cast_nullable_to_non_nullable
              as List<StockAdjustment>,
    ));
  }
}

/// @nodoc

class LoadItems implements StockAdjustmentsEvent {
  const LoadItems(this.adjustmentId);

  final int adjustmentId;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadItemsCopyWith<LoadItems> get copyWith =>
      _$LoadItemsCopyWithImpl<LoadItems>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadItems &&
            (identical(other.adjustmentId, adjustmentId) ||
                other.adjustmentId == adjustmentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, adjustmentId);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.loadItems(adjustmentId: $adjustmentId)';
  }
}

/// @nodoc
abstract mixin class $LoadItemsCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $LoadItemsCopyWith(LoadItems value, $Res Function(LoadItems) _then) =
      _$LoadItemsCopyWithImpl;
  @useResult
  $Res call({int adjustmentId});
}

/// @nodoc
class _$LoadItemsCopyWithImpl<$Res> implements $LoadItemsCopyWith<$Res> {
  _$LoadItemsCopyWithImpl(this._self, this._then);

  final LoadItems _self;
  final $Res Function(LoadItems) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? adjustmentId = null,
  }) {
    return _then(LoadItems(
      null == adjustmentId
          ? _self.adjustmentId
          : adjustmentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchItems implements StockAdjustmentsEvent {
  const WatchItems(this.adjustmentId);

  final int adjustmentId;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchItemsCopyWith<WatchItems> get copyWith =>
      _$WatchItemsCopyWithImpl<WatchItems>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchItems &&
            (identical(other.adjustmentId, adjustmentId) ||
                other.adjustmentId == adjustmentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, adjustmentId);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.watchItems(adjustmentId: $adjustmentId)';
  }
}

/// @nodoc
abstract mixin class $WatchItemsCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $WatchItemsCopyWith(
          WatchItems value, $Res Function(WatchItems) _then) =
      _$WatchItemsCopyWithImpl;
  @useResult
  $Res call({int adjustmentId});
}

/// @nodoc
class _$WatchItemsCopyWithImpl<$Res> implements $WatchItemsCopyWith<$Res> {
  _$WatchItemsCopyWithImpl(this._self, this._then);

  final WatchItems _self;
  final $Res Function(WatchItems) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? adjustmentId = null,
  }) {
    return _then(WatchItems(
      null == adjustmentId
          ? _self.adjustmentId
          : adjustmentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ItemsChanged implements StockAdjustmentsEvent {
  const ItemsChanged(final List<StockAdjustmentItem> items) : _items = items;

  final List<StockAdjustmentItem> _items;
  List<StockAdjustmentItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ItemsChangedCopyWith<ItemsChanged> get copyWith =>
      _$ItemsChangedCopyWithImpl<ItemsChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ItemsChanged &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'StockAdjustmentsEvent.itemsChanged(items: $items)';
  }
}

/// @nodoc
abstract mixin class $ItemsChangedCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $ItemsChangedCopyWith(
          ItemsChanged value, $Res Function(ItemsChanged) _then) =
      _$ItemsChangedCopyWithImpl;
  @useResult
  $Res call({List<StockAdjustmentItem> items});
}

/// @nodoc
class _$ItemsChangedCopyWithImpl<$Res> implements $ItemsChangedCopyWith<$Res> {
  _$ItemsChangedCopyWithImpl(this._self, this._then);

  final ItemsChanged _self;
  final $Res Function(ItemsChanged) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(ItemsChanged(
      null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<StockAdjustmentItem>,
    ));
  }
}

/// @nodoc

class AddItem implements StockAdjustmentsEvent {
  const AddItem(this.item);

  final StockAdjustmentItem item;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AddItemCopyWith<AddItem> get copyWith =>
      _$AddItemCopyWithImpl<AddItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddItem &&
            (identical(other.item, item) || other.item == item));
  }

  @override
  int get hashCode => Object.hash(runtimeType, item);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.addItem(item: $item)';
  }
}

/// @nodoc
abstract mixin class $AddItemCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $AddItemCopyWith(AddItem value, $Res Function(AddItem) _then) =
      _$AddItemCopyWithImpl;
  @useResult
  $Res call({StockAdjustmentItem item});

  $StockAdjustmentItemCopyWith<$Res> get item;
}

/// @nodoc
class _$AddItemCopyWithImpl<$Res> implements $AddItemCopyWith<$Res> {
  _$AddItemCopyWithImpl(this._self, this._then);

  final AddItem _self;
  final $Res Function(AddItem) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? item = null,
  }) {
    return _then(AddItem(
      null == item
          ? _self.item
          : item // ignore: cast_nullable_to_non_nullable
              as StockAdjustmentItem,
    ));
  }

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockAdjustmentItemCopyWith<$Res> get item {
    return $StockAdjustmentItemCopyWith<$Res>(_self.item, (value) {
      return _then(_self.copyWith(item: value));
    });
  }
}

/// @nodoc

class UpdateItem implements StockAdjustmentsEvent {
  const UpdateItem(this.item);

  final StockAdjustmentItem item;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateItemCopyWith<UpdateItem> get copyWith =>
      _$UpdateItemCopyWithImpl<UpdateItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateItem &&
            (identical(other.item, item) || other.item == item));
  }

  @override
  int get hashCode => Object.hash(runtimeType, item);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.updateItem(item: $item)';
  }
}

/// @nodoc
abstract mixin class $UpdateItemCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $UpdateItemCopyWith(
          UpdateItem value, $Res Function(UpdateItem) _then) =
      _$UpdateItemCopyWithImpl;
  @useResult
  $Res call({StockAdjustmentItem item});

  $StockAdjustmentItemCopyWith<$Res> get item;
}

/// @nodoc
class _$UpdateItemCopyWithImpl<$Res> implements $UpdateItemCopyWith<$Res> {
  _$UpdateItemCopyWithImpl(this._self, this._then);

  final UpdateItem _self;
  final $Res Function(UpdateItem) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? item = null,
  }) {
    return _then(UpdateItem(
      null == item
          ? _self.item
          : item // ignore: cast_nullable_to_non_nullable
              as StockAdjustmentItem,
    ));
  }

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockAdjustmentItemCopyWith<$Res> get item {
    return $StockAdjustmentItemCopyWith<$Res>(_self.item, (value) {
      return _then(_self.copyWith(item: value));
    });
  }
}

/// @nodoc

class DeleteItem implements StockAdjustmentsEvent {
  const DeleteItem(this.itemId);

  final int itemId;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteItemCopyWith<DeleteItem> get copyWith =>
      _$DeleteItemCopyWithImpl<DeleteItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteItem &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemId);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.deleteItem(itemId: $itemId)';
  }
}

/// @nodoc
abstract mixin class $DeleteItemCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $DeleteItemCopyWith(
          DeleteItem value, $Res Function(DeleteItem) _then) =
      _$DeleteItemCopyWithImpl;
  @useResult
  $Res call({int itemId});
}

/// @nodoc
class _$DeleteItemCopyWithImpl<$Res> implements $DeleteItemCopyWith<$Res> {
  _$DeleteItemCopyWithImpl(this._self, this._then);

  final DeleteItem _self;
  final $Res Function(DeleteItem) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemId = null,
  }) {
    return _then(DeleteItem(
      null == itemId
          ? _self.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ReplaceItems implements StockAdjustmentsEvent {
  const ReplaceItems(
      {required this.adjustmentId,
      required final List<StockAdjustmentItem> items})
      : _items = items;

  final int adjustmentId;
  final List<StockAdjustmentItem> _items;
  List<StockAdjustmentItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReplaceItemsCopyWith<ReplaceItems> get copyWith =>
      _$ReplaceItemsCopyWithImpl<ReplaceItems>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReplaceItems &&
            (identical(other.adjustmentId, adjustmentId) ||
                other.adjustmentId == adjustmentId) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, adjustmentId, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'StockAdjustmentsEvent.replaceItems(adjustmentId: $adjustmentId, items: $items)';
  }
}

/// @nodoc
abstract mixin class $ReplaceItemsCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $ReplaceItemsCopyWith(
          ReplaceItems value, $Res Function(ReplaceItems) _then) =
      _$ReplaceItemsCopyWithImpl;
  @useResult
  $Res call({int adjustmentId, List<StockAdjustmentItem> items});
}

/// @nodoc
class _$ReplaceItemsCopyWithImpl<$Res> implements $ReplaceItemsCopyWith<$Res> {
  _$ReplaceItemsCopyWithImpl(this._self, this._then);

  final ReplaceItems _self;
  final $Res Function(ReplaceItems) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? adjustmentId = null,
    Object? items = null,
  }) {
    return _then(ReplaceItems(
      adjustmentId: null == adjustmentId
          ? _self.adjustmentId
          : adjustmentId // ignore: cast_nullable_to_non_nullable
              as int,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<StockAdjustmentItem>,
    ));
  }
}

/// @nodoc

class ApproveAdjustment implements StockAdjustmentsEvent {
  const ApproveAdjustment({required this.id, this.approvedBy});

  final int id;
  final String? approvedBy;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApproveAdjustmentCopyWith<ApproveAdjustment> get copyWith =>
      _$ApproveAdjustmentCopyWithImpl<ApproveAdjustment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ApproveAdjustment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.approvedBy, approvedBy) ||
                other.approvedBy == approvedBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, approvedBy);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.approve(id: $id, approvedBy: $approvedBy)';
  }
}

/// @nodoc
abstract mixin class $ApproveAdjustmentCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $ApproveAdjustmentCopyWith(
          ApproveAdjustment value, $Res Function(ApproveAdjustment) _then) =
      _$ApproveAdjustmentCopyWithImpl;
  @useResult
  $Res call({int id, String? approvedBy});
}

/// @nodoc
class _$ApproveAdjustmentCopyWithImpl<$Res>
    implements $ApproveAdjustmentCopyWith<$Res> {
  _$ApproveAdjustmentCopyWithImpl(this._self, this._then);

  final ApproveAdjustment _self;
  final $Res Function(ApproveAdjustment) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? approvedBy = freezed,
  }) {
    return _then(ApproveAdjustment(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      approvedBy: freezed == approvedBy
          ? _self.approvedBy
          : approvedBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class ApplyAdjustment implements StockAdjustmentsEvent {
  const ApplyAdjustment({required this.id, this.appliedBy});

  final int id;
  final String? appliedBy;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApplyAdjustmentCopyWith<ApplyAdjustment> get copyWith =>
      _$ApplyAdjustmentCopyWithImpl<ApplyAdjustment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ApplyAdjustment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.appliedBy, appliedBy) ||
                other.appliedBy == appliedBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, appliedBy);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.apply(id: $id, appliedBy: $appliedBy)';
  }
}

/// @nodoc
abstract mixin class $ApplyAdjustmentCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $ApplyAdjustmentCopyWith(
          ApplyAdjustment value, $Res Function(ApplyAdjustment) _then) =
      _$ApplyAdjustmentCopyWithImpl;
  @useResult
  $Res call({int id, String? appliedBy});
}

/// @nodoc
class _$ApplyAdjustmentCopyWithImpl<$Res>
    implements $ApplyAdjustmentCopyWith<$Res> {
  _$ApplyAdjustmentCopyWithImpl(this._self, this._then);

  final ApplyAdjustment _self;
  final $Res Function(ApplyAdjustment) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? appliedBy = freezed,
  }) {
    return _then(ApplyAdjustment(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      appliedBy: freezed == appliedBy
          ? _self.appliedBy
          : appliedBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class CancelAdjustment implements StockAdjustmentsEvent {
  const CancelAdjustment(this.id);

  final int id;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelAdjustmentCopyWith<CancelAdjustment> get copyWith =>
      _$CancelAdjustmentCopyWithImpl<CancelAdjustment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CancelAdjustment &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.cancel(id: $id)';
  }
}

/// @nodoc
abstract mixin class $CancelAdjustmentCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $CancelAdjustmentCopyWith(
          CancelAdjustment value, $Res Function(CancelAdjustment) _then) =
      _$CancelAdjustmentCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$CancelAdjustmentCopyWithImpl<$Res>
    implements $CancelAdjustmentCopyWith<$Res> {
  _$CancelAdjustmentCopyWithImpl(this._self, this._then);

  final CancelAdjustment _self;
  final $Res Function(CancelAdjustment) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(CancelAdjustment(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ClearSelected implements StockAdjustmentsEvent {
  const ClearSelected();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearSelected);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockAdjustmentsEvent.clearSelected()';
  }
}

/// @nodoc

class ClearMessages implements StockAdjustmentsEvent {
  const ClearMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockAdjustmentsEvent.clearMessages()';
  }
}

/// @nodoc

class StreamError implements StockAdjustmentsEvent {
  const StreamError(this.message);

  final String message;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StreamErrorCopyWith<StreamError> get copyWith =>
      _$StreamErrorCopyWithImpl<StreamError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StreamError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'StockAdjustmentsEvent.streamError(message: $message)';
  }
}

/// @nodoc
abstract mixin class $StreamErrorCopyWith<$Res>
    implements $StockAdjustmentsEventCopyWith<$Res> {
  factory $StreamErrorCopyWith(
          StreamError value, $Res Function(StreamError) _then) =
      _$StreamErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$StreamErrorCopyWithImpl<$Res> implements $StreamErrorCopyWith<$Res> {
  _$StreamErrorCopyWithImpl(this._self, this._then);

  final StreamError _self;
  final $Res Function(StreamError) _then;

  /// Create a copy of StockAdjustmentsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(StreamError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
