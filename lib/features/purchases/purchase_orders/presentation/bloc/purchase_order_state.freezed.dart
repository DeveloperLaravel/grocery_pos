// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseOrderState {
  PurchaseOrderStatusView get status;
  List<PurchaseOrder> get orders;
  PurchaseOrder? get selectedOrder;
  List<PurchaseItem> get items;
  int get itemsCount;
  double get itemsTotal;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of PurchaseOrderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderStateCopyWith<PurchaseOrderState> get copyWith =>
      _$PurchaseOrderStateCopyWithImpl<PurchaseOrderState>(
          this as PurchaseOrderState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.orders, orders) &&
            (identical(other.selectedOrder, selectedOrder) ||
                other.selectedOrder == selectedOrder) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.itemsCount, itemsCount) ||
                other.itemsCount == itemsCount) &&
            (identical(other.itemsTotal, itemsTotal) ||
                other.itemsTotal == itemsTotal) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(orders),
      selectedOrder,
      const DeepCollectionEquality().hash(items),
      itemsCount,
      itemsTotal,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PurchaseOrderState(status: $status, orders: $orders, selectedOrder: $selectedOrder, items: $items, itemsCount: $itemsCount, itemsTotal: $itemsTotal, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderStateCopyWith<$Res> {
  factory $PurchaseOrderStateCopyWith(
          PurchaseOrderState value, $Res Function(PurchaseOrderState) _then) =
      _$PurchaseOrderStateCopyWithImpl;
  @useResult
  $Res call(
      {PurchaseOrderStatusView status,
      List<PurchaseOrder> orders,
      PurchaseOrder? selectedOrder,
      List<PurchaseItem> items,
      int itemsCount,
      double itemsTotal,
      String? errorMessage,
      String? successMessage});

  $PurchaseOrderCopyWith<$Res>? get selectedOrder;
}

/// @nodoc
class _$PurchaseOrderStateCopyWithImpl<$Res>
    implements $PurchaseOrderStateCopyWith<$Res> {
  _$PurchaseOrderStateCopyWithImpl(this._self, this._then);

  final PurchaseOrderState _self;
  final $Res Function(PurchaseOrderState) _then;

  /// Create a copy of PurchaseOrderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? orders = null,
    Object? selectedOrder = freezed,
    Object? items = null,
    Object? itemsCount = null,
    Object? itemsTotal = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as PurchaseOrderStatusView,
      orders: null == orders
          ? _self.orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<PurchaseOrder>,
      selectedOrder: freezed == selectedOrder
          ? _self.selectedOrder
          : selectedOrder // ignore: cast_nullable_to_non_nullable
              as PurchaseOrder?,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PurchaseItem>,
      itemsCount: null == itemsCount
          ? _self.itemsCount
          : itemsCount // ignore: cast_nullable_to_non_nullable
              as int,
      itemsTotal: null == itemsTotal
          ? _self.itemsTotal
          : itemsTotal // ignore: cast_nullable_to_non_nullable
              as double,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of PurchaseOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PurchaseOrderCopyWith<$Res>? get selectedOrder {
    if (_self.selectedOrder == null) {
      return null;
    }

    return $PurchaseOrderCopyWith<$Res>(_self.selectedOrder!, (value) {
      return _then(_self.copyWith(selectedOrder: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PurchaseOrderState].
extension PurchaseOrderStatePatterns on PurchaseOrderState {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_PurchaseOrderState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrderState() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_PurchaseOrderState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrderState():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_PurchaseOrderState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrderState() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            PurchaseOrderStatusView status,
            List<PurchaseOrder> orders,
            PurchaseOrder? selectedOrder,
            List<PurchaseItem> items,
            int itemsCount,
            double itemsTotal,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrderState() when $default != null:
        return $default(
            _that.status,
            _that.orders,
            _that.selectedOrder,
            _that.items,
            _that.itemsCount,
            _that.itemsTotal,
            _that.errorMessage,
            _that.successMessage);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            PurchaseOrderStatusView status,
            List<PurchaseOrder> orders,
            PurchaseOrder? selectedOrder,
            List<PurchaseItem> items,
            int itemsCount,
            double itemsTotal,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrderState():
        return $default(
            _that.status,
            _that.orders,
            _that.selectedOrder,
            _that.items,
            _that.itemsCount,
            _that.itemsTotal,
            _that.errorMessage,
            _that.successMessage);
      case _:
        throw StateError('Unexpected subclass');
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            PurchaseOrderStatusView status,
            List<PurchaseOrder> orders,
            PurchaseOrder? selectedOrder,
            List<PurchaseItem> items,
            int itemsCount,
            double itemsTotal,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseOrderState() when $default != null:
        return $default(
            _that.status,
            _that.orders,
            _that.selectedOrder,
            _that.items,
            _that.itemsCount,
            _that.itemsTotal,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PurchaseOrderState implements PurchaseOrderState {
  const _PurchaseOrderState(
      {this.status = PurchaseOrderStatusView.initial,
      final List<PurchaseOrder> orders = const [],
      this.selectedOrder,
      final List<PurchaseItem> items = const [],
      this.itemsCount = 0,
      this.itemsTotal = 0.0,
      this.errorMessage,
      this.successMessage})
      : _orders = orders,
        _items = items;

  @override
  @JsonKey()
  final PurchaseOrderStatusView status;
  final List<PurchaseOrder> _orders;
  @override
  @JsonKey()
  List<PurchaseOrder> get orders {
    if (_orders is EqualUnmodifiableListView) return _orders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orders);
  }

  @override
  final PurchaseOrder? selectedOrder;
  final List<PurchaseItem> _items;
  @override
  @JsonKey()
  List<PurchaseItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final int itemsCount;
  @override
  @JsonKey()
  final double itemsTotal;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of PurchaseOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PurchaseOrderStateCopyWith<_PurchaseOrderState> get copyWith =>
      __$PurchaseOrderStateCopyWithImpl<_PurchaseOrderState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PurchaseOrderState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._orders, _orders) &&
            (identical(other.selectedOrder, selectedOrder) ||
                other.selectedOrder == selectedOrder) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.itemsCount, itemsCount) ||
                other.itemsCount == itemsCount) &&
            (identical(other.itemsTotal, itemsTotal) ||
                other.itemsTotal == itemsTotal) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(_orders),
      selectedOrder,
      const DeepCollectionEquality().hash(_items),
      itemsCount,
      itemsTotal,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PurchaseOrderState(status: $status, orders: $orders, selectedOrder: $selectedOrder, items: $items, itemsCount: $itemsCount, itemsTotal: $itemsTotal, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$PurchaseOrderStateCopyWith<$Res>
    implements $PurchaseOrderStateCopyWith<$Res> {
  factory _$PurchaseOrderStateCopyWith(
          _PurchaseOrderState value, $Res Function(_PurchaseOrderState) _then) =
      __$PurchaseOrderStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {PurchaseOrderStatusView status,
      List<PurchaseOrder> orders,
      PurchaseOrder? selectedOrder,
      List<PurchaseItem> items,
      int itemsCount,
      double itemsTotal,
      String? errorMessage,
      String? successMessage});

  @override
  $PurchaseOrderCopyWith<$Res>? get selectedOrder;
}

/// @nodoc
class __$PurchaseOrderStateCopyWithImpl<$Res>
    implements _$PurchaseOrderStateCopyWith<$Res> {
  __$PurchaseOrderStateCopyWithImpl(this._self, this._then);

  final _PurchaseOrderState _self;
  final $Res Function(_PurchaseOrderState) _then;

  /// Create a copy of PurchaseOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? orders = null,
    Object? selectedOrder = freezed,
    Object? items = null,
    Object? itemsCount = null,
    Object? itemsTotal = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_PurchaseOrderState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as PurchaseOrderStatusView,
      orders: null == orders
          ? _self._orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<PurchaseOrder>,
      selectedOrder: freezed == selectedOrder
          ? _self.selectedOrder
          : selectedOrder // ignore: cast_nullable_to_non_nullable
              as PurchaseOrder?,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PurchaseItem>,
      itemsCount: null == itemsCount
          ? _self.itemsCount
          : itemsCount // ignore: cast_nullable_to_non_nullable
              as int,
      itemsTotal: null == itemsTotal
          ? _self.itemsTotal
          : itemsTotal // ignore: cast_nullable_to_non_nullable
              as double,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of PurchaseOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PurchaseOrderCopyWith<$Res>? get selectedOrder {
    if (_self.selectedOrder == null) {
      return null;
    }

    return $PurchaseOrderCopyWith<$Res>(_self.selectedOrder!, (value) {
      return _then(_self.copyWith(selectedOrder: value));
    });
  }
}

// dart format on
