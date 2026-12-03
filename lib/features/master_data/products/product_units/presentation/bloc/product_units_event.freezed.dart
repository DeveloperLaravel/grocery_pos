// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_units_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductUnitsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProductUnitsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductUnitsEvent()';
  }
}

/// @nodoc
class $ProductUnitsEventCopyWith<$Res> {
  $ProductUnitsEventCopyWith(
      ProductUnitsEvent _, $Res Function(ProductUnitsEvent) __);
}

/// Adds pattern-matching-related methods to [ProductUnitsEvent].
extension ProductUnitsEventPatterns on ProductUnitsEvent {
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
    TResult Function(LoadProductUnits value)? load,
    TResult Function(WatchProductUnitsEvent value)? watch,
    TResult Function(StopWatchingProductUnits value)? stopWatching,
    TResult Function(ProductUnitsReceived value)? unitsReceived,
    TResult Function(ProductUnitsWatchFailed value)? watchFailed,
    TResult Function(GetProductUnitByIdEvent value)? getById,
    TResult Function(InsertProductUnitEvent value)? insert,
    TResult Function(UpdateProductUnitEvent value)? update,
    TResult Function(SetBaseProductUnitEvent value)? setBase,
    TResult Function(SetDefaultProductUnitEvent value)? setDefault,
    TResult Function(DeleteProductUnitEvent value)? delete,
    TResult Function(ToggleProductUnitEvent value)? toggle,
    TResult Function(ClearProductUnitsMessages value)? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductUnits() when load != null:
        return load(_that);
      case WatchProductUnitsEvent() when watch != null:
        return watch(_that);
      case StopWatchingProductUnits() when stopWatching != null:
        return stopWatching(_that);
      case ProductUnitsReceived() when unitsReceived != null:
        return unitsReceived(_that);
      case ProductUnitsWatchFailed() when watchFailed != null:
        return watchFailed(_that);
      case GetProductUnitByIdEvent() when getById != null:
        return getById(_that);
      case InsertProductUnitEvent() when insert != null:
        return insert(_that);
      case UpdateProductUnitEvent() when update != null:
        return update(_that);
      case SetBaseProductUnitEvent() when setBase != null:
        return setBase(_that);
      case SetDefaultProductUnitEvent() when setDefault != null:
        return setDefault(_that);
      case DeleteProductUnitEvent() when delete != null:
        return delete(_that);
      case ToggleProductUnitEvent() when toggle != null:
        return toggle(_that);
      case ClearProductUnitsMessages() when clearMessages != null:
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
    required TResult Function(LoadProductUnits value) load,
    required TResult Function(WatchProductUnitsEvent value) watch,
    required TResult Function(StopWatchingProductUnits value) stopWatching,
    required TResult Function(ProductUnitsReceived value) unitsReceived,
    required TResult Function(ProductUnitsWatchFailed value) watchFailed,
    required TResult Function(GetProductUnitByIdEvent value) getById,
    required TResult Function(InsertProductUnitEvent value) insert,
    required TResult Function(UpdateProductUnitEvent value) update,
    required TResult Function(SetBaseProductUnitEvent value) setBase,
    required TResult Function(SetDefaultProductUnitEvent value) setDefault,
    required TResult Function(DeleteProductUnitEvent value) delete,
    required TResult Function(ToggleProductUnitEvent value) toggle,
    required TResult Function(ClearProductUnitsMessages value) clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductUnits():
        return load(_that);
      case WatchProductUnitsEvent():
        return watch(_that);
      case StopWatchingProductUnits():
        return stopWatching(_that);
      case ProductUnitsReceived():
        return unitsReceived(_that);
      case ProductUnitsWatchFailed():
        return watchFailed(_that);
      case GetProductUnitByIdEvent():
        return getById(_that);
      case InsertProductUnitEvent():
        return insert(_that);
      case UpdateProductUnitEvent():
        return update(_that);
      case SetBaseProductUnitEvent():
        return setBase(_that);
      case SetDefaultProductUnitEvent():
        return setDefault(_that);
      case DeleteProductUnitEvent():
        return delete(_that);
      case ToggleProductUnitEvent():
        return toggle(_that);
      case ClearProductUnitsMessages():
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
    TResult? Function(LoadProductUnits value)? load,
    TResult? Function(WatchProductUnitsEvent value)? watch,
    TResult? Function(StopWatchingProductUnits value)? stopWatching,
    TResult? Function(ProductUnitsReceived value)? unitsReceived,
    TResult? Function(ProductUnitsWatchFailed value)? watchFailed,
    TResult? Function(GetProductUnitByIdEvent value)? getById,
    TResult? Function(InsertProductUnitEvent value)? insert,
    TResult? Function(UpdateProductUnitEvent value)? update,
    TResult? Function(SetBaseProductUnitEvent value)? setBase,
    TResult? Function(SetDefaultProductUnitEvent value)? setDefault,
    TResult? Function(DeleteProductUnitEvent value)? delete,
    TResult? Function(ToggleProductUnitEvent value)? toggle,
    TResult? Function(ClearProductUnitsMessages value)? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductUnits() when load != null:
        return load(_that);
      case WatchProductUnitsEvent() when watch != null:
        return watch(_that);
      case StopWatchingProductUnits() when stopWatching != null:
        return stopWatching(_that);
      case ProductUnitsReceived() when unitsReceived != null:
        return unitsReceived(_that);
      case ProductUnitsWatchFailed() when watchFailed != null:
        return watchFailed(_that);
      case GetProductUnitByIdEvent() when getById != null:
        return getById(_that);
      case InsertProductUnitEvent() when insert != null:
        return insert(_that);
      case UpdateProductUnitEvent() when update != null:
        return update(_that);
      case SetBaseProductUnitEvent() when setBase != null:
        return setBase(_that);
      case SetDefaultProductUnitEvent() when setDefault != null:
        return setDefault(_that);
      case DeleteProductUnitEvent() when delete != null:
        return delete(_that);
      case ToggleProductUnitEvent() when toggle != null:
        return toggle(_that);
      case ClearProductUnitsMessages() when clearMessages != null:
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
    TResult Function(int productId)? load,
    TResult Function(int productId)? watch,
    TResult Function()? stopWatching,
    TResult Function(List<ProductUnit> units)? unitsReceived,
    TResult Function(String message)? watchFailed,
    TResult Function(int id)? getById,
    TResult Function(ProductUnit unit)? insert,
    TResult Function(ProductUnit unit)? update,
    TResult Function(int productId, int unitId)? setBase,
    TResult Function(int productId, int unitId)? setDefault,
    TResult Function(int id)? delete,
    TResult Function(int id, bool isActive)? toggle,
    TResult Function()? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductUnits() when load != null:
        return load(_that.productId);
      case WatchProductUnitsEvent() when watch != null:
        return watch(_that.productId);
      case StopWatchingProductUnits() when stopWatching != null:
        return stopWatching();
      case ProductUnitsReceived() when unitsReceived != null:
        return unitsReceived(_that.units);
      case ProductUnitsWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case GetProductUnitByIdEvent() when getById != null:
        return getById(_that.id);
      case InsertProductUnitEvent() when insert != null:
        return insert(_that.unit);
      case UpdateProductUnitEvent() when update != null:
        return update(_that.unit);
      case SetBaseProductUnitEvent() when setBase != null:
        return setBase(_that.productId, _that.unitId);
      case SetDefaultProductUnitEvent() when setDefault != null:
        return setDefault(_that.productId, _that.unitId);
      case DeleteProductUnitEvent() when delete != null:
        return delete(_that.id);
      case ToggleProductUnitEvent() when toggle != null:
        return toggle(_that.id, _that.isActive);
      case ClearProductUnitsMessages() when clearMessages != null:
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
    required TResult Function(int productId) load,
    required TResult Function(int productId) watch,
    required TResult Function() stopWatching,
    required TResult Function(List<ProductUnit> units) unitsReceived,
    required TResult Function(String message) watchFailed,
    required TResult Function(int id) getById,
    required TResult Function(ProductUnit unit) insert,
    required TResult Function(ProductUnit unit) update,
    required TResult Function(int productId, int unitId) setBase,
    required TResult Function(int productId, int unitId) setDefault,
    required TResult Function(int id) delete,
    required TResult Function(int id, bool isActive) toggle,
    required TResult Function() clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductUnits():
        return load(_that.productId);
      case WatchProductUnitsEvent():
        return watch(_that.productId);
      case StopWatchingProductUnits():
        return stopWatching();
      case ProductUnitsReceived():
        return unitsReceived(_that.units);
      case ProductUnitsWatchFailed():
        return watchFailed(_that.message);
      case GetProductUnitByIdEvent():
        return getById(_that.id);
      case InsertProductUnitEvent():
        return insert(_that.unit);
      case UpdateProductUnitEvent():
        return update(_that.unit);
      case SetBaseProductUnitEvent():
        return setBase(_that.productId, _that.unitId);
      case SetDefaultProductUnitEvent():
        return setDefault(_that.productId, _that.unitId);
      case DeleteProductUnitEvent():
        return delete(_that.id);
      case ToggleProductUnitEvent():
        return toggle(_that.id, _that.isActive);
      case ClearProductUnitsMessages():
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
    TResult? Function(int productId)? load,
    TResult? Function(int productId)? watch,
    TResult? Function()? stopWatching,
    TResult? Function(List<ProductUnit> units)? unitsReceived,
    TResult? Function(String message)? watchFailed,
    TResult? Function(int id)? getById,
    TResult? Function(ProductUnit unit)? insert,
    TResult? Function(ProductUnit unit)? update,
    TResult? Function(int productId, int unitId)? setBase,
    TResult? Function(int productId, int unitId)? setDefault,
    TResult? Function(int id)? delete,
    TResult? Function(int id, bool isActive)? toggle,
    TResult? Function()? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductUnits() when load != null:
        return load(_that.productId);
      case WatchProductUnitsEvent() when watch != null:
        return watch(_that.productId);
      case StopWatchingProductUnits() when stopWatching != null:
        return stopWatching();
      case ProductUnitsReceived() when unitsReceived != null:
        return unitsReceived(_that.units);
      case ProductUnitsWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case GetProductUnitByIdEvent() when getById != null:
        return getById(_that.id);
      case InsertProductUnitEvent() when insert != null:
        return insert(_that.unit);
      case UpdateProductUnitEvent() when update != null:
        return update(_that.unit);
      case SetBaseProductUnitEvent() when setBase != null:
        return setBase(_that.productId, _that.unitId);
      case SetDefaultProductUnitEvent() when setDefault != null:
        return setDefault(_that.productId, _that.unitId);
      case DeleteProductUnitEvent() when delete != null:
        return delete(_that.id);
      case ToggleProductUnitEvent() when toggle != null:
        return toggle(_that.id, _that.isActive);
      case ClearProductUnitsMessages() when clearMessages != null:
        return clearMessages();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadProductUnits implements ProductUnitsEvent {
  const LoadProductUnits({required this.productId});

  final int productId;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadProductUnitsCopyWith<LoadProductUnits> get copyWith =>
      _$LoadProductUnitsCopyWithImpl<LoadProductUnits>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadProductUnits &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'ProductUnitsEvent.load(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $LoadProductUnitsCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $LoadProductUnitsCopyWith(
          LoadProductUnits value, $Res Function(LoadProductUnits) _then) =
      _$LoadProductUnitsCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$LoadProductUnitsCopyWithImpl<$Res>
    implements $LoadProductUnitsCopyWith<$Res> {
  _$LoadProductUnitsCopyWithImpl(this._self, this._then);

  final LoadProductUnits _self;
  final $Res Function(LoadProductUnits) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(LoadProductUnits(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchProductUnitsEvent implements ProductUnitsEvent {
  const WatchProductUnitsEvent({required this.productId});

  final int productId;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchProductUnitsEventCopyWith<WatchProductUnitsEvent> get copyWith =>
      _$WatchProductUnitsEventCopyWithImpl<WatchProductUnitsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchProductUnitsEvent &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'ProductUnitsEvent.watch(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $WatchProductUnitsEventCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $WatchProductUnitsEventCopyWith(WatchProductUnitsEvent value,
          $Res Function(WatchProductUnitsEvent) _then) =
      _$WatchProductUnitsEventCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$WatchProductUnitsEventCopyWithImpl<$Res>
    implements $WatchProductUnitsEventCopyWith<$Res> {
  _$WatchProductUnitsEventCopyWithImpl(this._self, this._then);

  final WatchProductUnitsEvent _self;
  final $Res Function(WatchProductUnitsEvent) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(WatchProductUnitsEvent(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class StopWatchingProductUnits implements ProductUnitsEvent {
  const StopWatchingProductUnits();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StopWatchingProductUnits);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductUnitsEvent.stopWatching()';
  }
}

/// @nodoc

class ProductUnitsReceived implements ProductUnitsEvent {
  const ProductUnitsReceived(final List<ProductUnit> units) : _units = units;

  final List<ProductUnit> _units;
  List<ProductUnit> get units {
    if (_units is EqualUnmodifiableListView) return _units;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_units);
  }

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductUnitsReceivedCopyWith<ProductUnitsReceived> get copyWith =>
      _$ProductUnitsReceivedCopyWithImpl<ProductUnitsReceived>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductUnitsReceived &&
            const DeepCollectionEquality().equals(other._units, _units));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_units));

  @override
  String toString() {
    return 'ProductUnitsEvent.unitsReceived(units: $units)';
  }
}

/// @nodoc
abstract mixin class $ProductUnitsReceivedCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $ProductUnitsReceivedCopyWith(ProductUnitsReceived value,
          $Res Function(ProductUnitsReceived) _then) =
      _$ProductUnitsReceivedCopyWithImpl;
  @useResult
  $Res call({List<ProductUnit> units});
}

/// @nodoc
class _$ProductUnitsReceivedCopyWithImpl<$Res>
    implements $ProductUnitsReceivedCopyWith<$Res> {
  _$ProductUnitsReceivedCopyWithImpl(this._self, this._then);

  final ProductUnitsReceived _self;
  final $Res Function(ProductUnitsReceived) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? units = null,
  }) {
    return _then(ProductUnitsReceived(
      null == units
          ? _self._units
          : units // ignore: cast_nullable_to_non_nullable
              as List<ProductUnit>,
    ));
  }
}

/// @nodoc

class ProductUnitsWatchFailed implements ProductUnitsEvent {
  const ProductUnitsWatchFailed(this.message);

  final String message;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductUnitsWatchFailedCopyWith<ProductUnitsWatchFailed> get copyWith =>
      _$ProductUnitsWatchFailedCopyWithImpl<ProductUnitsWatchFailed>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductUnitsWatchFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ProductUnitsEvent.watchFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ProductUnitsWatchFailedCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $ProductUnitsWatchFailedCopyWith(ProductUnitsWatchFailed value,
          $Res Function(ProductUnitsWatchFailed) _then) =
      _$ProductUnitsWatchFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$ProductUnitsWatchFailedCopyWithImpl<$Res>
    implements $ProductUnitsWatchFailedCopyWith<$Res> {
  _$ProductUnitsWatchFailedCopyWithImpl(this._self, this._then);

  final ProductUnitsWatchFailed _self;
  final $Res Function(ProductUnitsWatchFailed) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(ProductUnitsWatchFailed(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class GetProductUnitByIdEvent implements ProductUnitsEvent {
  const GetProductUnitByIdEvent({required this.id});

  final int id;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetProductUnitByIdEventCopyWith<GetProductUnitByIdEvent> get copyWith =>
      _$GetProductUnitByIdEventCopyWithImpl<GetProductUnitByIdEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetProductUnitByIdEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ProductUnitsEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetProductUnitByIdEventCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $GetProductUnitByIdEventCopyWith(GetProductUnitByIdEvent value,
          $Res Function(GetProductUnitByIdEvent) _then) =
      _$GetProductUnitByIdEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetProductUnitByIdEventCopyWithImpl<$Res>
    implements $GetProductUnitByIdEventCopyWith<$Res> {
  _$GetProductUnitByIdEventCopyWithImpl(this._self, this._then);

  final GetProductUnitByIdEvent _self;
  final $Res Function(GetProductUnitByIdEvent) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetProductUnitByIdEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class InsertProductUnitEvent implements ProductUnitsEvent {
  const InsertProductUnitEvent({required this.unit});

  final ProductUnit unit;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InsertProductUnitEventCopyWith<InsertProductUnitEvent> get copyWith =>
      _$InsertProductUnitEventCopyWithImpl<InsertProductUnitEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InsertProductUnitEvent &&
            (identical(other.unit, unit) || other.unit == unit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, unit);

  @override
  String toString() {
    return 'ProductUnitsEvent.insert(unit: $unit)';
  }
}

/// @nodoc
abstract mixin class $InsertProductUnitEventCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $InsertProductUnitEventCopyWith(InsertProductUnitEvent value,
          $Res Function(InsertProductUnitEvent) _then) =
      _$InsertProductUnitEventCopyWithImpl;
  @useResult
  $Res call({ProductUnit unit});
}

/// @nodoc
class _$InsertProductUnitEventCopyWithImpl<$Res>
    implements $InsertProductUnitEventCopyWith<$Res> {
  _$InsertProductUnitEventCopyWithImpl(this._self, this._then);

  final InsertProductUnitEvent _self;
  final $Res Function(InsertProductUnitEvent) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? unit = null,
  }) {
    return _then(InsertProductUnitEvent(
      unit: null == unit
          ? _self.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as ProductUnit,
    ));
  }
}

/// @nodoc

class UpdateProductUnitEvent implements ProductUnitsEvent {
  const UpdateProductUnitEvent({required this.unit});

  final ProductUnit unit;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateProductUnitEventCopyWith<UpdateProductUnitEvent> get copyWith =>
      _$UpdateProductUnitEventCopyWithImpl<UpdateProductUnitEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateProductUnitEvent &&
            (identical(other.unit, unit) || other.unit == unit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, unit);

  @override
  String toString() {
    return 'ProductUnitsEvent.update(unit: $unit)';
  }
}

/// @nodoc
abstract mixin class $UpdateProductUnitEventCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $UpdateProductUnitEventCopyWith(UpdateProductUnitEvent value,
          $Res Function(UpdateProductUnitEvent) _then) =
      _$UpdateProductUnitEventCopyWithImpl;
  @useResult
  $Res call({ProductUnit unit});
}

/// @nodoc
class _$UpdateProductUnitEventCopyWithImpl<$Res>
    implements $UpdateProductUnitEventCopyWith<$Res> {
  _$UpdateProductUnitEventCopyWithImpl(this._self, this._then);

  final UpdateProductUnitEvent _self;
  final $Res Function(UpdateProductUnitEvent) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? unit = null,
  }) {
    return _then(UpdateProductUnitEvent(
      unit: null == unit
          ? _self.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as ProductUnit,
    ));
  }
}

/// @nodoc

class SetBaseProductUnitEvent implements ProductUnitsEvent {
  const SetBaseProductUnitEvent(
      {required this.productId, required this.unitId});

  final int productId;
  final int unitId;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetBaseProductUnitEventCopyWith<SetBaseProductUnitEvent> get copyWith =>
      _$SetBaseProductUnitEventCopyWithImpl<SetBaseProductUnitEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetBaseProductUnitEvent &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.unitId, unitId) || other.unitId == unitId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId, unitId);

  @override
  String toString() {
    return 'ProductUnitsEvent.setBase(productId: $productId, unitId: $unitId)';
  }
}

/// @nodoc
abstract mixin class $SetBaseProductUnitEventCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $SetBaseProductUnitEventCopyWith(SetBaseProductUnitEvent value,
          $Res Function(SetBaseProductUnitEvent) _then) =
      _$SetBaseProductUnitEventCopyWithImpl;
  @useResult
  $Res call({int productId, int unitId});
}

/// @nodoc
class _$SetBaseProductUnitEventCopyWithImpl<$Res>
    implements $SetBaseProductUnitEventCopyWith<$Res> {
  _$SetBaseProductUnitEventCopyWithImpl(this._self, this._then);

  final SetBaseProductUnitEvent _self;
  final $Res Function(SetBaseProductUnitEvent) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
    Object? unitId = null,
  }) {
    return _then(SetBaseProductUnitEvent(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      unitId: null == unitId
          ? _self.unitId
          : unitId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class SetDefaultProductUnitEvent implements ProductUnitsEvent {
  const SetDefaultProductUnitEvent(
      {required this.productId, required this.unitId});

  final int productId;
  final int unitId;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetDefaultProductUnitEventCopyWith<SetDefaultProductUnitEvent>
      get copyWith =>
          _$SetDefaultProductUnitEventCopyWithImpl<SetDefaultProductUnitEvent>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetDefaultProductUnitEvent &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.unitId, unitId) || other.unitId == unitId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId, unitId);

  @override
  String toString() {
    return 'ProductUnitsEvent.setDefault(productId: $productId, unitId: $unitId)';
  }
}

/// @nodoc
abstract mixin class $SetDefaultProductUnitEventCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $SetDefaultProductUnitEventCopyWith(SetDefaultProductUnitEvent value,
          $Res Function(SetDefaultProductUnitEvent) _then) =
      _$SetDefaultProductUnitEventCopyWithImpl;
  @useResult
  $Res call({int productId, int unitId});
}

/// @nodoc
class _$SetDefaultProductUnitEventCopyWithImpl<$Res>
    implements $SetDefaultProductUnitEventCopyWith<$Res> {
  _$SetDefaultProductUnitEventCopyWithImpl(this._self, this._then);

  final SetDefaultProductUnitEvent _self;
  final $Res Function(SetDefaultProductUnitEvent) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
    Object? unitId = null,
  }) {
    return _then(SetDefaultProductUnitEvent(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      unitId: null == unitId
          ? _self.unitId
          : unitId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeleteProductUnitEvent implements ProductUnitsEvent {
  const DeleteProductUnitEvent({required this.id});

  final int id;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteProductUnitEventCopyWith<DeleteProductUnitEvent> get copyWith =>
      _$DeleteProductUnitEventCopyWithImpl<DeleteProductUnitEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteProductUnitEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ProductUnitsEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeleteProductUnitEventCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $DeleteProductUnitEventCopyWith(DeleteProductUnitEvent value,
          $Res Function(DeleteProductUnitEvent) _then) =
      _$DeleteProductUnitEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteProductUnitEventCopyWithImpl<$Res>
    implements $DeleteProductUnitEventCopyWith<$Res> {
  _$DeleteProductUnitEventCopyWithImpl(this._self, this._then);

  final DeleteProductUnitEvent _self;
  final $Res Function(DeleteProductUnitEvent) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeleteProductUnitEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ToggleProductUnitEvent implements ProductUnitsEvent {
  const ToggleProductUnitEvent({required this.id, required this.isActive});

  final int id;
  final bool isActive;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ToggleProductUnitEventCopyWith<ToggleProductUnitEvent> get copyWith =>
      _$ToggleProductUnitEventCopyWithImpl<ToggleProductUnitEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ToggleProductUnitEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, isActive);

  @override
  String toString() {
    return 'ProductUnitsEvent.toggle(id: $id, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $ToggleProductUnitEventCopyWith<$Res>
    implements $ProductUnitsEventCopyWith<$Res> {
  factory $ToggleProductUnitEventCopyWith(ToggleProductUnitEvent value,
          $Res Function(ToggleProductUnitEvent) _then) =
      _$ToggleProductUnitEventCopyWithImpl;
  @useResult
  $Res call({int id, bool isActive});
}

/// @nodoc
class _$ToggleProductUnitEventCopyWithImpl<$Res>
    implements $ToggleProductUnitEventCopyWith<$Res> {
  _$ToggleProductUnitEventCopyWithImpl(this._self, this._then);

  final ToggleProductUnitEvent _self;
  final $Res Function(ToggleProductUnitEvent) _then;

  /// Create a copy of ProductUnitsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? isActive = null,
  }) {
    return _then(ToggleProductUnitEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class ClearProductUnitsMessages implements ProductUnitsEvent {
  const ClearProductUnitsMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClearProductUnitsMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductUnitsEvent.clearMessages()';
  }
}

// dart format on
