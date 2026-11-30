// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_receipt_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseReceiptEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PurchaseReceiptEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PurchaseReceiptEvent()';
  }
}

/// @nodoc
class $PurchaseReceiptEventCopyWith<$Res> {
  $PurchaseReceiptEventCopyWith(
      PurchaseReceiptEvent _, $Res Function(PurchaseReceiptEvent) __);
}

/// Adds pattern-matching-related methods to [PurchaseReceiptEvent].
extension PurchaseReceiptEventPatterns on PurchaseReceiptEvent {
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
    TResult Function(LoadAllReceipts value)? loadAll,
    TResult Function(WatchAllReceipts value)? watchAll,
    TResult Function(LoadReceiptById value)? loadById,
    TResult Function(CreateReceipt value)? create,
    TResult Function(ReceiveReceiptItems value)? receiveItems,
    TResult Function(ConfirmReceipt value)? confirm,
    TResult Function(LoadReceiptsByPurchaseOrder value)? loadByPurchaseOrder,
    TResult Function(WatchReceiptsByPurchaseOrder value)? watchByPurchaseOrder,
    TResult Function(ClearSelectedReceipt value)? clearSelected,
    TResult Function(ClearReceiptMessages value)? clearMessages,
    TResult Function(PurchaseReceiptsUpdated value)? receiptsUpdated,
    TResult Function(PurchaseReceiptStreamError value)? streamError,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReceipts() when loadAll != null:
        return loadAll(_that);
      case WatchAllReceipts() when watchAll != null:
        return watchAll(_that);
      case LoadReceiptById() when loadById != null:
        return loadById(_that);
      case CreateReceipt() when create != null:
        return create(_that);
      case ReceiveReceiptItems() when receiveItems != null:
        return receiveItems(_that);
      case ConfirmReceipt() when confirm != null:
        return confirm(_that);
      case LoadReceiptsByPurchaseOrder() when loadByPurchaseOrder != null:
        return loadByPurchaseOrder(_that);
      case WatchReceiptsByPurchaseOrder() when watchByPurchaseOrder != null:
        return watchByPurchaseOrder(_that);
      case ClearSelectedReceipt() when clearSelected != null:
        return clearSelected(_that);
      case ClearReceiptMessages() when clearMessages != null:
        return clearMessages(_that);
      case PurchaseReceiptsUpdated() when receiptsUpdated != null:
        return receiptsUpdated(_that);
      case PurchaseReceiptStreamError() when streamError != null:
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
    required TResult Function(LoadAllReceipts value) loadAll,
    required TResult Function(WatchAllReceipts value) watchAll,
    required TResult Function(LoadReceiptById value) loadById,
    required TResult Function(CreateReceipt value) create,
    required TResult Function(ReceiveReceiptItems value) receiveItems,
    required TResult Function(ConfirmReceipt value) confirm,
    required TResult Function(LoadReceiptsByPurchaseOrder value)
        loadByPurchaseOrder,
    required TResult Function(WatchReceiptsByPurchaseOrder value)
        watchByPurchaseOrder,
    required TResult Function(ClearSelectedReceipt value) clearSelected,
    required TResult Function(ClearReceiptMessages value) clearMessages,
    required TResult Function(PurchaseReceiptsUpdated value) receiptsUpdated,
    required TResult Function(PurchaseReceiptStreamError value) streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReceipts():
        return loadAll(_that);
      case WatchAllReceipts():
        return watchAll(_that);
      case LoadReceiptById():
        return loadById(_that);
      case CreateReceipt():
        return create(_that);
      case ReceiveReceiptItems():
        return receiveItems(_that);
      case ConfirmReceipt():
        return confirm(_that);
      case LoadReceiptsByPurchaseOrder():
        return loadByPurchaseOrder(_that);
      case WatchReceiptsByPurchaseOrder():
        return watchByPurchaseOrder(_that);
      case ClearSelectedReceipt():
        return clearSelected(_that);
      case ClearReceiptMessages():
        return clearMessages(_that);
      case PurchaseReceiptsUpdated():
        return receiptsUpdated(_that);
      case PurchaseReceiptStreamError():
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
    TResult? Function(LoadAllReceipts value)? loadAll,
    TResult? Function(WatchAllReceipts value)? watchAll,
    TResult? Function(LoadReceiptById value)? loadById,
    TResult? Function(CreateReceipt value)? create,
    TResult? Function(ReceiveReceiptItems value)? receiveItems,
    TResult? Function(ConfirmReceipt value)? confirm,
    TResult? Function(LoadReceiptsByPurchaseOrder value)? loadByPurchaseOrder,
    TResult? Function(WatchReceiptsByPurchaseOrder value)? watchByPurchaseOrder,
    TResult? Function(ClearSelectedReceipt value)? clearSelected,
    TResult? Function(ClearReceiptMessages value)? clearMessages,
    TResult? Function(PurchaseReceiptsUpdated value)? receiptsUpdated,
    TResult? Function(PurchaseReceiptStreamError value)? streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReceipts() when loadAll != null:
        return loadAll(_that);
      case WatchAllReceipts() when watchAll != null:
        return watchAll(_that);
      case LoadReceiptById() when loadById != null:
        return loadById(_that);
      case CreateReceipt() when create != null:
        return create(_that);
      case ReceiveReceiptItems() when receiveItems != null:
        return receiveItems(_that);
      case ConfirmReceipt() when confirm != null:
        return confirm(_that);
      case LoadReceiptsByPurchaseOrder() when loadByPurchaseOrder != null:
        return loadByPurchaseOrder(_that);
      case WatchReceiptsByPurchaseOrder() when watchByPurchaseOrder != null:
        return watchByPurchaseOrder(_that);
      case ClearSelectedReceipt() when clearSelected != null:
        return clearSelected(_that);
      case ClearReceiptMessages() when clearMessages != null:
        return clearMessages(_that);
      case PurchaseReceiptsUpdated() when receiptsUpdated != null:
        return receiptsUpdated(_that);
      case PurchaseReceiptStreamError() when streamError != null:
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
    TResult Function()? watchAll,
    TResult Function(int id)? loadById,
    TResult Function(PurchaseReceipt receipt, List<PurchaseReceiptItem> items)?
        create,
    TResult Function(int receiptId, List<PurchaseReceiptItem> items)?
        receiveItems,
    TResult Function(int receiptId)? confirm,
    TResult Function(int purchaseOrderId)? loadByPurchaseOrder,
    TResult Function(int purchaseOrderId)? watchByPurchaseOrder,
    TResult Function()? clearSelected,
    TResult Function()? clearMessages,
    TResult Function(List<PurchaseReceipt> receipts)? receiptsUpdated,
    TResult Function(String message)? streamError,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReceipts() when loadAll != null:
        return loadAll();
      case WatchAllReceipts() when watchAll != null:
        return watchAll();
      case LoadReceiptById() when loadById != null:
        return loadById(_that.id);
      case CreateReceipt() when create != null:
        return create(_that.receipt, _that.items);
      case ReceiveReceiptItems() when receiveItems != null:
        return receiveItems(_that.receiptId, _that.items);
      case ConfirmReceipt() when confirm != null:
        return confirm(_that.receiptId);
      case LoadReceiptsByPurchaseOrder() when loadByPurchaseOrder != null:
        return loadByPurchaseOrder(_that.purchaseOrderId);
      case WatchReceiptsByPurchaseOrder() when watchByPurchaseOrder != null:
        return watchByPurchaseOrder(_that.purchaseOrderId);
      case ClearSelectedReceipt() when clearSelected != null:
        return clearSelected();
      case ClearReceiptMessages() when clearMessages != null:
        return clearMessages();
      case PurchaseReceiptsUpdated() when receiptsUpdated != null:
        return receiptsUpdated(_that.receipts);
      case PurchaseReceiptStreamError() when streamError != null:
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
    required TResult Function() watchAll,
    required TResult Function(int id) loadById,
    required TResult Function(
            PurchaseReceipt receipt, List<PurchaseReceiptItem> items)
        create,
    required TResult Function(int receiptId, List<PurchaseReceiptItem> items)
        receiveItems,
    required TResult Function(int receiptId) confirm,
    required TResult Function(int purchaseOrderId) loadByPurchaseOrder,
    required TResult Function(int purchaseOrderId) watchByPurchaseOrder,
    required TResult Function() clearSelected,
    required TResult Function() clearMessages,
    required TResult Function(List<PurchaseReceipt> receipts) receiptsUpdated,
    required TResult Function(String message) streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReceipts():
        return loadAll();
      case WatchAllReceipts():
        return watchAll();
      case LoadReceiptById():
        return loadById(_that.id);
      case CreateReceipt():
        return create(_that.receipt, _that.items);
      case ReceiveReceiptItems():
        return receiveItems(_that.receiptId, _that.items);
      case ConfirmReceipt():
        return confirm(_that.receiptId);
      case LoadReceiptsByPurchaseOrder():
        return loadByPurchaseOrder(_that.purchaseOrderId);
      case WatchReceiptsByPurchaseOrder():
        return watchByPurchaseOrder(_that.purchaseOrderId);
      case ClearSelectedReceipt():
        return clearSelected();
      case ClearReceiptMessages():
        return clearMessages();
      case PurchaseReceiptsUpdated():
        return receiptsUpdated(_that.receipts);
      case PurchaseReceiptStreamError():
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
    TResult? Function()? watchAll,
    TResult? Function(int id)? loadById,
    TResult? Function(PurchaseReceipt receipt, List<PurchaseReceiptItem> items)?
        create,
    TResult? Function(int receiptId, List<PurchaseReceiptItem> items)?
        receiveItems,
    TResult? Function(int receiptId)? confirm,
    TResult? Function(int purchaseOrderId)? loadByPurchaseOrder,
    TResult? Function(int purchaseOrderId)? watchByPurchaseOrder,
    TResult? Function()? clearSelected,
    TResult? Function()? clearMessages,
    TResult? Function(List<PurchaseReceipt> receipts)? receiptsUpdated,
    TResult? Function(String message)? streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReceipts() when loadAll != null:
        return loadAll();
      case WatchAllReceipts() when watchAll != null:
        return watchAll();
      case LoadReceiptById() when loadById != null:
        return loadById(_that.id);
      case CreateReceipt() when create != null:
        return create(_that.receipt, _that.items);
      case ReceiveReceiptItems() when receiveItems != null:
        return receiveItems(_that.receiptId, _that.items);
      case ConfirmReceipt() when confirm != null:
        return confirm(_that.receiptId);
      case LoadReceiptsByPurchaseOrder() when loadByPurchaseOrder != null:
        return loadByPurchaseOrder(_that.purchaseOrderId);
      case WatchReceiptsByPurchaseOrder() when watchByPurchaseOrder != null:
        return watchByPurchaseOrder(_that.purchaseOrderId);
      case ClearSelectedReceipt() when clearSelected != null:
        return clearSelected();
      case ClearReceiptMessages() when clearMessages != null:
        return clearMessages();
      case PurchaseReceiptsUpdated() when receiptsUpdated != null:
        return receiptsUpdated(_that.receipts);
      case PurchaseReceiptStreamError() when streamError != null:
        return streamError(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllReceipts implements PurchaseReceiptEvent {
  const LoadAllReceipts();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAllReceipts);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PurchaseReceiptEvent.loadAll()';
  }
}

/// @nodoc

class WatchAllReceipts implements PurchaseReceiptEvent {
  const WatchAllReceipts();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchAllReceipts);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PurchaseReceiptEvent.watchAll()';
  }
}

/// @nodoc

class LoadReceiptById implements PurchaseReceiptEvent {
  const LoadReceiptById({required this.id});

  final int id;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadReceiptByIdCopyWith<LoadReceiptById> get copyWith =>
      _$LoadReceiptByIdCopyWithImpl<LoadReceiptById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadReceiptById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PurchaseReceiptEvent.loadById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadReceiptByIdCopyWith<$Res>
    implements $PurchaseReceiptEventCopyWith<$Res> {
  factory $LoadReceiptByIdCopyWith(
          LoadReceiptById value, $Res Function(LoadReceiptById) _then) =
      _$LoadReceiptByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadReceiptByIdCopyWithImpl<$Res>
    implements $LoadReceiptByIdCopyWith<$Res> {
  _$LoadReceiptByIdCopyWithImpl(this._self, this._then);

  final LoadReceiptById _self;
  final $Res Function(LoadReceiptById) _then;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadReceiptById(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CreateReceipt implements PurchaseReceiptEvent {
  const CreateReceipt(
      {required this.receipt, required final List<PurchaseReceiptItem> items})
      : _items = items;

  final PurchaseReceipt receipt;
  final List<PurchaseReceiptItem> _items;
  List<PurchaseReceiptItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateReceiptCopyWith<CreateReceipt> get copyWith =>
      _$CreateReceiptCopyWithImpl<CreateReceipt>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateReceipt &&
            (identical(other.receipt, receipt) || other.receipt == receipt) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, receipt, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'PurchaseReceiptEvent.create(receipt: $receipt, items: $items)';
  }
}

/// @nodoc
abstract mixin class $CreateReceiptCopyWith<$Res>
    implements $PurchaseReceiptEventCopyWith<$Res> {
  factory $CreateReceiptCopyWith(
          CreateReceipt value, $Res Function(CreateReceipt) _then) =
      _$CreateReceiptCopyWithImpl;
  @useResult
  $Res call({PurchaseReceipt receipt, List<PurchaseReceiptItem> items});

  $PurchaseReceiptCopyWith<$Res> get receipt;
}

/// @nodoc
class _$CreateReceiptCopyWithImpl<$Res>
    implements $CreateReceiptCopyWith<$Res> {
  _$CreateReceiptCopyWithImpl(this._self, this._then);

  final CreateReceipt _self;
  final $Res Function(CreateReceipt) _then;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? receipt = null,
    Object? items = null,
  }) {
    return _then(CreateReceipt(
      receipt: null == receipt
          ? _self.receipt
          : receipt // ignore: cast_nullable_to_non_nullable
              as PurchaseReceipt,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PurchaseReceiptItem>,
    ));
  }

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PurchaseReceiptCopyWith<$Res> get receipt {
    return $PurchaseReceiptCopyWith<$Res>(_self.receipt, (value) {
      return _then(_self.copyWith(receipt: value));
    });
  }
}

/// @nodoc

class ReceiveReceiptItems implements PurchaseReceiptEvent {
  const ReceiveReceiptItems(
      {required this.receiptId, required final List<PurchaseReceiptItem> items})
      : _items = items;

  final int receiptId;
  final List<PurchaseReceiptItem> _items;
  List<PurchaseReceiptItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReceiveReceiptItemsCopyWith<ReceiveReceiptItems> get copyWith =>
      _$ReceiveReceiptItemsCopyWithImpl<ReceiveReceiptItems>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReceiveReceiptItems &&
            (identical(other.receiptId, receiptId) ||
                other.receiptId == receiptId) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, receiptId, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'PurchaseReceiptEvent.receiveItems(receiptId: $receiptId, items: $items)';
  }
}

/// @nodoc
abstract mixin class $ReceiveReceiptItemsCopyWith<$Res>
    implements $PurchaseReceiptEventCopyWith<$Res> {
  factory $ReceiveReceiptItemsCopyWith(
          ReceiveReceiptItems value, $Res Function(ReceiveReceiptItems) _then) =
      _$ReceiveReceiptItemsCopyWithImpl;
  @useResult
  $Res call({int receiptId, List<PurchaseReceiptItem> items});
}

/// @nodoc
class _$ReceiveReceiptItemsCopyWithImpl<$Res>
    implements $ReceiveReceiptItemsCopyWith<$Res> {
  _$ReceiveReceiptItemsCopyWithImpl(this._self, this._then);

  final ReceiveReceiptItems _self;
  final $Res Function(ReceiveReceiptItems) _then;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? receiptId = null,
    Object? items = null,
  }) {
    return _then(ReceiveReceiptItems(
      receiptId: null == receiptId
          ? _self.receiptId
          : receiptId // ignore: cast_nullable_to_non_nullable
              as int,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PurchaseReceiptItem>,
    ));
  }
}

/// @nodoc

class ConfirmReceipt implements PurchaseReceiptEvent {
  const ConfirmReceipt({required this.receiptId});

  final int receiptId;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConfirmReceiptCopyWith<ConfirmReceipt> get copyWith =>
      _$ConfirmReceiptCopyWithImpl<ConfirmReceipt>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConfirmReceipt &&
            (identical(other.receiptId, receiptId) ||
                other.receiptId == receiptId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, receiptId);

  @override
  String toString() {
    return 'PurchaseReceiptEvent.confirm(receiptId: $receiptId)';
  }
}

/// @nodoc
abstract mixin class $ConfirmReceiptCopyWith<$Res>
    implements $PurchaseReceiptEventCopyWith<$Res> {
  factory $ConfirmReceiptCopyWith(
          ConfirmReceipt value, $Res Function(ConfirmReceipt) _then) =
      _$ConfirmReceiptCopyWithImpl;
  @useResult
  $Res call({int receiptId});
}

/// @nodoc
class _$ConfirmReceiptCopyWithImpl<$Res>
    implements $ConfirmReceiptCopyWith<$Res> {
  _$ConfirmReceiptCopyWithImpl(this._self, this._then);

  final ConfirmReceipt _self;
  final $Res Function(ConfirmReceipt) _then;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? receiptId = null,
  }) {
    return _then(ConfirmReceipt(
      receiptId: null == receiptId
          ? _self.receiptId
          : receiptId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadReceiptsByPurchaseOrder implements PurchaseReceiptEvent {
  const LoadReceiptsByPurchaseOrder({required this.purchaseOrderId});

  final int purchaseOrderId;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadReceiptsByPurchaseOrderCopyWith<LoadReceiptsByPurchaseOrder>
      get copyWith => _$LoadReceiptsByPurchaseOrderCopyWithImpl<
          LoadReceiptsByPurchaseOrder>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadReceiptsByPurchaseOrder &&
            (identical(other.purchaseOrderId, purchaseOrderId) ||
                other.purchaseOrderId == purchaseOrderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, purchaseOrderId);

  @override
  String toString() {
    return 'PurchaseReceiptEvent.loadByPurchaseOrder(purchaseOrderId: $purchaseOrderId)';
  }
}

/// @nodoc
abstract mixin class $LoadReceiptsByPurchaseOrderCopyWith<$Res>
    implements $PurchaseReceiptEventCopyWith<$Res> {
  factory $LoadReceiptsByPurchaseOrderCopyWith(
          LoadReceiptsByPurchaseOrder value,
          $Res Function(LoadReceiptsByPurchaseOrder) _then) =
      _$LoadReceiptsByPurchaseOrderCopyWithImpl;
  @useResult
  $Res call({int purchaseOrderId});
}

/// @nodoc
class _$LoadReceiptsByPurchaseOrderCopyWithImpl<$Res>
    implements $LoadReceiptsByPurchaseOrderCopyWith<$Res> {
  _$LoadReceiptsByPurchaseOrderCopyWithImpl(this._self, this._then);

  final LoadReceiptsByPurchaseOrder _self;
  final $Res Function(LoadReceiptsByPurchaseOrder) _then;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? purchaseOrderId = null,
  }) {
    return _then(LoadReceiptsByPurchaseOrder(
      purchaseOrderId: null == purchaseOrderId
          ? _self.purchaseOrderId
          : purchaseOrderId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchReceiptsByPurchaseOrder implements PurchaseReceiptEvent {
  const WatchReceiptsByPurchaseOrder({required this.purchaseOrderId});

  final int purchaseOrderId;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchReceiptsByPurchaseOrderCopyWith<WatchReceiptsByPurchaseOrder>
      get copyWith => _$WatchReceiptsByPurchaseOrderCopyWithImpl<
          WatchReceiptsByPurchaseOrder>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchReceiptsByPurchaseOrder &&
            (identical(other.purchaseOrderId, purchaseOrderId) ||
                other.purchaseOrderId == purchaseOrderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, purchaseOrderId);

  @override
  String toString() {
    return 'PurchaseReceiptEvent.watchByPurchaseOrder(purchaseOrderId: $purchaseOrderId)';
  }
}

/// @nodoc
abstract mixin class $WatchReceiptsByPurchaseOrderCopyWith<$Res>
    implements $PurchaseReceiptEventCopyWith<$Res> {
  factory $WatchReceiptsByPurchaseOrderCopyWith(
          WatchReceiptsByPurchaseOrder value,
          $Res Function(WatchReceiptsByPurchaseOrder) _then) =
      _$WatchReceiptsByPurchaseOrderCopyWithImpl;
  @useResult
  $Res call({int purchaseOrderId});
}

/// @nodoc
class _$WatchReceiptsByPurchaseOrderCopyWithImpl<$Res>
    implements $WatchReceiptsByPurchaseOrderCopyWith<$Res> {
  _$WatchReceiptsByPurchaseOrderCopyWithImpl(this._self, this._then);

  final WatchReceiptsByPurchaseOrder _self;
  final $Res Function(WatchReceiptsByPurchaseOrder) _then;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? purchaseOrderId = null,
  }) {
    return _then(WatchReceiptsByPurchaseOrder(
      purchaseOrderId: null == purchaseOrderId
          ? _self.purchaseOrderId
          : purchaseOrderId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ClearSelectedReceipt implements PurchaseReceiptEvent {
  const ClearSelectedReceipt();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearSelectedReceipt);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PurchaseReceiptEvent.clearSelected()';
  }
}

/// @nodoc

class ClearReceiptMessages implements PurchaseReceiptEvent {
  const ClearReceiptMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearReceiptMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PurchaseReceiptEvent.clearMessages()';
  }
}

/// @nodoc

class PurchaseReceiptsUpdated implements PurchaseReceiptEvent {
  const PurchaseReceiptsUpdated({required final List<PurchaseReceipt> receipts})
      : _receipts = receipts;

  final List<PurchaseReceipt> _receipts;
  List<PurchaseReceipt> get receipts {
    if (_receipts is EqualUnmodifiableListView) return _receipts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_receipts);
  }

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseReceiptsUpdatedCopyWith<PurchaseReceiptsUpdated> get copyWith =>
      _$PurchaseReceiptsUpdatedCopyWithImpl<PurchaseReceiptsUpdated>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseReceiptsUpdated &&
            const DeepCollectionEquality().equals(other._receipts, _receipts));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_receipts));

  @override
  String toString() {
    return 'PurchaseReceiptEvent.receiptsUpdated(receipts: $receipts)';
  }
}

/// @nodoc
abstract mixin class $PurchaseReceiptsUpdatedCopyWith<$Res>
    implements $PurchaseReceiptEventCopyWith<$Res> {
  factory $PurchaseReceiptsUpdatedCopyWith(PurchaseReceiptsUpdated value,
          $Res Function(PurchaseReceiptsUpdated) _then) =
      _$PurchaseReceiptsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PurchaseReceipt> receipts});
}

/// @nodoc
class _$PurchaseReceiptsUpdatedCopyWithImpl<$Res>
    implements $PurchaseReceiptsUpdatedCopyWith<$Res> {
  _$PurchaseReceiptsUpdatedCopyWithImpl(this._self, this._then);

  final PurchaseReceiptsUpdated _self;
  final $Res Function(PurchaseReceiptsUpdated) _then;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? receipts = null,
  }) {
    return _then(PurchaseReceiptsUpdated(
      receipts: null == receipts
          ? _self._receipts
          : receipts // ignore: cast_nullable_to_non_nullable
              as List<PurchaseReceipt>,
    ));
  }
}

/// @nodoc

class PurchaseReceiptStreamError implements PurchaseReceiptEvent {
  const PurchaseReceiptStreamError({required this.message});

  final String message;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseReceiptStreamErrorCopyWith<PurchaseReceiptStreamError>
      get copyWith =>
          _$PurchaseReceiptStreamErrorCopyWithImpl<PurchaseReceiptStreamError>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseReceiptStreamError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'PurchaseReceiptEvent.streamError(message: $message)';
  }
}

/// @nodoc
abstract mixin class $PurchaseReceiptStreamErrorCopyWith<$Res>
    implements $PurchaseReceiptEventCopyWith<$Res> {
  factory $PurchaseReceiptStreamErrorCopyWith(PurchaseReceiptStreamError value,
          $Res Function(PurchaseReceiptStreamError) _then) =
      _$PurchaseReceiptStreamErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$PurchaseReceiptStreamErrorCopyWithImpl<$Res>
    implements $PurchaseReceiptStreamErrorCopyWith<$Res> {
  _$PurchaseReceiptStreamErrorCopyWithImpl(this._self, this._then);

  final PurchaseReceiptStreamError _self;
  final $Res Function(PurchaseReceiptStreamError) _then;

  /// Create a copy of PurchaseReceiptEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(PurchaseReceiptStreamError(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
