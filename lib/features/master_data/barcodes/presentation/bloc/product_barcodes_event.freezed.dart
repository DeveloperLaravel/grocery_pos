// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_barcodes_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductBarcodesEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProductBarcodesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductBarcodesEvent()';
  }
}

/// @nodoc
class $ProductBarcodesEventCopyWith<$Res> {
  $ProductBarcodesEventCopyWith(
      ProductBarcodesEvent _, $Res Function(ProductBarcodesEvent) __);
}

/// Adds pattern-matching-related methods to [ProductBarcodesEvent].
extension ProductBarcodesEventPatterns on ProductBarcodesEvent {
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
    TResult Function(LoadProductBarcodes value)? load,
    TResult Function(WatchProductBarcodes value)? watch,
    TResult Function(GetBarcode value)? getBarcode,
    TResult Function(InsertProductBarcode value)? insert,
    TResult Function(ProductBarcodesDataChanged value)? dataChanged,
    TResult Function(UpdateProductBarcode value)? update,
    TResult Function(DeleteProductBarcode value)? delete,
    TResult Function(SetDefaultBarcode value)? setDefault,
    TResult Function(ToggleProductBarcode value)? toggle,
    TResult Function(ProductBarcodesWatchError value)? watchError,
    TResult Function(ClearSelectedBarcode value)? clearSelectedBarcode,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductBarcodes() when load != null:
        return load(_that);
      case WatchProductBarcodes() when watch != null:
        return watch(_that);
      case GetBarcode() when getBarcode != null:
        return getBarcode(_that);
      case InsertProductBarcode() when insert != null:
        return insert(_that);
      case ProductBarcodesDataChanged() when dataChanged != null:
        return dataChanged(_that);
      case UpdateProductBarcode() when update != null:
        return update(_that);
      case DeleteProductBarcode() when delete != null:
        return delete(_that);
      case SetDefaultBarcode() when setDefault != null:
        return setDefault(_that);
      case ToggleProductBarcode() when toggle != null:
        return toggle(_that);
      case ProductBarcodesWatchError() when watchError != null:
        return watchError(_that);
      case ClearSelectedBarcode() when clearSelectedBarcode != null:
        return clearSelectedBarcode(_that);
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
    required TResult Function(LoadProductBarcodes value) load,
    required TResult Function(WatchProductBarcodes value) watch,
    required TResult Function(GetBarcode value) getBarcode,
    required TResult Function(InsertProductBarcode value) insert,
    required TResult Function(ProductBarcodesDataChanged value) dataChanged,
    required TResult Function(UpdateProductBarcode value) update,
    required TResult Function(DeleteProductBarcode value) delete,
    required TResult Function(SetDefaultBarcode value) setDefault,
    required TResult Function(ToggleProductBarcode value) toggle,
    required TResult Function(ProductBarcodesWatchError value) watchError,
    required TResult Function(ClearSelectedBarcode value) clearSelectedBarcode,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductBarcodes():
        return load(_that);
      case WatchProductBarcodes():
        return watch(_that);
      case GetBarcode():
        return getBarcode(_that);
      case InsertProductBarcode():
        return insert(_that);
      case ProductBarcodesDataChanged():
        return dataChanged(_that);
      case UpdateProductBarcode():
        return update(_that);
      case DeleteProductBarcode():
        return delete(_that);
      case SetDefaultBarcode():
        return setDefault(_that);
      case ToggleProductBarcode():
        return toggle(_that);
      case ProductBarcodesWatchError():
        return watchError(_that);
      case ClearSelectedBarcode():
        return clearSelectedBarcode(_that);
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
    TResult? Function(LoadProductBarcodes value)? load,
    TResult? Function(WatchProductBarcodes value)? watch,
    TResult? Function(GetBarcode value)? getBarcode,
    TResult? Function(InsertProductBarcode value)? insert,
    TResult? Function(ProductBarcodesDataChanged value)? dataChanged,
    TResult? Function(UpdateProductBarcode value)? update,
    TResult? Function(DeleteProductBarcode value)? delete,
    TResult? Function(SetDefaultBarcode value)? setDefault,
    TResult? Function(ToggleProductBarcode value)? toggle,
    TResult? Function(ProductBarcodesWatchError value)? watchError,
    TResult? Function(ClearSelectedBarcode value)? clearSelectedBarcode,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductBarcodes() when load != null:
        return load(_that);
      case WatchProductBarcodes() when watch != null:
        return watch(_that);
      case GetBarcode() when getBarcode != null:
        return getBarcode(_that);
      case InsertProductBarcode() when insert != null:
        return insert(_that);
      case ProductBarcodesDataChanged() when dataChanged != null:
        return dataChanged(_that);
      case UpdateProductBarcode() when update != null:
        return update(_that);
      case DeleteProductBarcode() when delete != null:
        return delete(_that);
      case SetDefaultBarcode() when setDefault != null:
        return setDefault(_that);
      case ToggleProductBarcode() when toggle != null:
        return toggle(_that);
      case ProductBarcodesWatchError() when watchError != null:
        return watchError(_that);
      case ClearSelectedBarcode() when clearSelectedBarcode != null:
        return clearSelectedBarcode(_that);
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
    TResult Function(String barcode)? getBarcode,
    TResult Function(ProductBarcode barcode)? insert,
    TResult Function(List<ProductBarcode> barcodes)? dataChanged,
    TResult Function(ProductBarcode barcode)? update,
    TResult Function(int id)? delete,
    TResult Function(int productId, int barcodeId)? setDefault,
    TResult Function(int id, bool isActive)? toggle,
    TResult Function(String message)? watchError,
    TResult Function()? clearSelectedBarcode,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductBarcodes() when load != null:
        return load(_that.productId);
      case WatchProductBarcodes() when watch != null:
        return watch(_that.productId);
      case GetBarcode() when getBarcode != null:
        return getBarcode(_that.barcode);
      case InsertProductBarcode() when insert != null:
        return insert(_that.barcode);
      case ProductBarcodesDataChanged() when dataChanged != null:
        return dataChanged(_that.barcodes);
      case UpdateProductBarcode() when update != null:
        return update(_that.barcode);
      case DeleteProductBarcode() when delete != null:
        return delete(_that.id);
      case SetDefaultBarcode() when setDefault != null:
        return setDefault(_that.productId, _that.barcodeId);
      case ToggleProductBarcode() when toggle != null:
        return toggle(_that.id, _that.isActive);
      case ProductBarcodesWatchError() when watchError != null:
        return watchError(_that.message);
      case ClearSelectedBarcode() when clearSelectedBarcode != null:
        return clearSelectedBarcode();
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
    required TResult Function(String barcode) getBarcode,
    required TResult Function(ProductBarcode barcode) insert,
    required TResult Function(List<ProductBarcode> barcodes) dataChanged,
    required TResult Function(ProductBarcode barcode) update,
    required TResult Function(int id) delete,
    required TResult Function(int productId, int barcodeId) setDefault,
    required TResult Function(int id, bool isActive) toggle,
    required TResult Function(String message) watchError,
    required TResult Function() clearSelectedBarcode,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductBarcodes():
        return load(_that.productId);
      case WatchProductBarcodes():
        return watch(_that.productId);
      case GetBarcode():
        return getBarcode(_that.barcode);
      case InsertProductBarcode():
        return insert(_that.barcode);
      case ProductBarcodesDataChanged():
        return dataChanged(_that.barcodes);
      case UpdateProductBarcode():
        return update(_that.barcode);
      case DeleteProductBarcode():
        return delete(_that.id);
      case SetDefaultBarcode():
        return setDefault(_that.productId, _that.barcodeId);
      case ToggleProductBarcode():
        return toggle(_that.id, _that.isActive);
      case ProductBarcodesWatchError():
        return watchError(_that.message);
      case ClearSelectedBarcode():
        return clearSelectedBarcode();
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
    TResult? Function(String barcode)? getBarcode,
    TResult? Function(ProductBarcode barcode)? insert,
    TResult? Function(List<ProductBarcode> barcodes)? dataChanged,
    TResult? Function(ProductBarcode barcode)? update,
    TResult? Function(int id)? delete,
    TResult? Function(int productId, int barcodeId)? setDefault,
    TResult? Function(int id, bool isActive)? toggle,
    TResult? Function(String message)? watchError,
    TResult? Function()? clearSelectedBarcode,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductBarcodes() when load != null:
        return load(_that.productId);
      case WatchProductBarcodes() when watch != null:
        return watch(_that.productId);
      case GetBarcode() when getBarcode != null:
        return getBarcode(_that.barcode);
      case InsertProductBarcode() when insert != null:
        return insert(_that.barcode);
      case ProductBarcodesDataChanged() when dataChanged != null:
        return dataChanged(_that.barcodes);
      case UpdateProductBarcode() when update != null:
        return update(_that.barcode);
      case DeleteProductBarcode() when delete != null:
        return delete(_that.id);
      case SetDefaultBarcode() when setDefault != null:
        return setDefault(_that.productId, _that.barcodeId);
      case ToggleProductBarcode() when toggle != null:
        return toggle(_that.id, _that.isActive);
      case ProductBarcodesWatchError() when watchError != null:
        return watchError(_that.message);
      case ClearSelectedBarcode() when clearSelectedBarcode != null:
        return clearSelectedBarcode();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadProductBarcodes implements ProductBarcodesEvent {
  const LoadProductBarcodes({required this.productId});

  final int productId;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadProductBarcodesCopyWith<LoadProductBarcodes> get copyWith =>
      _$LoadProductBarcodesCopyWithImpl<LoadProductBarcodes>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadProductBarcodes &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'ProductBarcodesEvent.load(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $LoadProductBarcodesCopyWith<$Res>
    implements $ProductBarcodesEventCopyWith<$Res> {
  factory $LoadProductBarcodesCopyWith(
          LoadProductBarcodes value, $Res Function(LoadProductBarcodes) _then) =
      _$LoadProductBarcodesCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$LoadProductBarcodesCopyWithImpl<$Res>
    implements $LoadProductBarcodesCopyWith<$Res> {
  _$LoadProductBarcodesCopyWithImpl(this._self, this._then);

  final LoadProductBarcodes _self;
  final $Res Function(LoadProductBarcodes) _then;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(LoadProductBarcodes(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchProductBarcodes implements ProductBarcodesEvent {
  const WatchProductBarcodes({required this.productId});

  final int productId;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchProductBarcodesCopyWith<WatchProductBarcodes> get copyWith =>
      _$WatchProductBarcodesCopyWithImpl<WatchProductBarcodes>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchProductBarcodes &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'ProductBarcodesEvent.watch(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $WatchProductBarcodesCopyWith<$Res>
    implements $ProductBarcodesEventCopyWith<$Res> {
  factory $WatchProductBarcodesCopyWith(WatchProductBarcodes value,
          $Res Function(WatchProductBarcodes) _then) =
      _$WatchProductBarcodesCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$WatchProductBarcodesCopyWithImpl<$Res>
    implements $WatchProductBarcodesCopyWith<$Res> {
  _$WatchProductBarcodesCopyWithImpl(this._self, this._then);

  final WatchProductBarcodes _self;
  final $Res Function(WatchProductBarcodes) _then;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(WatchProductBarcodes(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetBarcode implements ProductBarcodesEvent {
  const GetBarcode({required this.barcode});

  final String barcode;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetBarcodeCopyWith<GetBarcode> get copyWith =>
      _$GetBarcodeCopyWithImpl<GetBarcode>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetBarcode &&
            (identical(other.barcode, barcode) || other.barcode == barcode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, barcode);

  @override
  String toString() {
    return 'ProductBarcodesEvent.getBarcode(barcode: $barcode)';
  }
}

/// @nodoc
abstract mixin class $GetBarcodeCopyWith<$Res>
    implements $ProductBarcodesEventCopyWith<$Res> {
  factory $GetBarcodeCopyWith(
          GetBarcode value, $Res Function(GetBarcode) _then) =
      _$GetBarcodeCopyWithImpl;
  @useResult
  $Res call({String barcode});
}

/// @nodoc
class _$GetBarcodeCopyWithImpl<$Res> implements $GetBarcodeCopyWith<$Res> {
  _$GetBarcodeCopyWithImpl(this._self, this._then);

  final GetBarcode _self;
  final $Res Function(GetBarcode) _then;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? barcode = null,
  }) {
    return _then(GetBarcode(
      barcode: null == barcode
          ? _self.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class InsertProductBarcode implements ProductBarcodesEvent {
  const InsertProductBarcode({required this.barcode});

  final ProductBarcode barcode;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InsertProductBarcodeCopyWith<InsertProductBarcode> get copyWith =>
      _$InsertProductBarcodeCopyWithImpl<InsertProductBarcode>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InsertProductBarcode &&
            (identical(other.barcode, barcode) || other.barcode == barcode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, barcode);

  @override
  String toString() {
    return 'ProductBarcodesEvent.insert(barcode: $barcode)';
  }
}

/// @nodoc
abstract mixin class $InsertProductBarcodeCopyWith<$Res>
    implements $ProductBarcodesEventCopyWith<$Res> {
  factory $InsertProductBarcodeCopyWith(InsertProductBarcode value,
          $Res Function(InsertProductBarcode) _then) =
      _$InsertProductBarcodeCopyWithImpl;
  @useResult
  $Res call({ProductBarcode barcode});
}

/// @nodoc
class _$InsertProductBarcodeCopyWithImpl<$Res>
    implements $InsertProductBarcodeCopyWith<$Res> {
  _$InsertProductBarcodeCopyWithImpl(this._self, this._then);

  final InsertProductBarcode _self;
  final $Res Function(InsertProductBarcode) _then;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? barcode = null,
  }) {
    return _then(InsertProductBarcode(
      barcode: null == barcode
          ? _self.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as ProductBarcode,
    ));
  }
}

/// @nodoc

class ProductBarcodesDataChanged implements ProductBarcodesEvent {
  const ProductBarcodesDataChanged(
      {required final List<ProductBarcode> barcodes})
      : _barcodes = barcodes;

  final List<ProductBarcode> _barcodes;
  List<ProductBarcode> get barcodes {
    if (_barcodes is EqualUnmodifiableListView) return _barcodes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_barcodes);
  }

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductBarcodesDataChangedCopyWith<ProductBarcodesDataChanged>
      get copyWith =>
          _$ProductBarcodesDataChangedCopyWithImpl<ProductBarcodesDataChanged>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductBarcodesDataChanged &&
            const DeepCollectionEquality().equals(other._barcodes, _barcodes));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_barcodes));

  @override
  String toString() {
    return 'ProductBarcodesEvent.dataChanged(barcodes: $barcodes)';
  }
}

/// @nodoc
abstract mixin class $ProductBarcodesDataChangedCopyWith<$Res>
    implements $ProductBarcodesEventCopyWith<$Res> {
  factory $ProductBarcodesDataChangedCopyWith(ProductBarcodesDataChanged value,
          $Res Function(ProductBarcodesDataChanged) _then) =
      _$ProductBarcodesDataChangedCopyWithImpl;
  @useResult
  $Res call({List<ProductBarcode> barcodes});
}

/// @nodoc
class _$ProductBarcodesDataChangedCopyWithImpl<$Res>
    implements $ProductBarcodesDataChangedCopyWith<$Res> {
  _$ProductBarcodesDataChangedCopyWithImpl(this._self, this._then);

  final ProductBarcodesDataChanged _self;
  final $Res Function(ProductBarcodesDataChanged) _then;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? barcodes = null,
  }) {
    return _then(ProductBarcodesDataChanged(
      barcodes: null == barcodes
          ? _self._barcodes
          : barcodes // ignore: cast_nullable_to_non_nullable
              as List<ProductBarcode>,
    ));
  }
}

/// @nodoc

class UpdateProductBarcode implements ProductBarcodesEvent {
  const UpdateProductBarcode({required this.barcode});

  final ProductBarcode barcode;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateProductBarcodeCopyWith<UpdateProductBarcode> get copyWith =>
      _$UpdateProductBarcodeCopyWithImpl<UpdateProductBarcode>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateProductBarcode &&
            (identical(other.barcode, barcode) || other.barcode == barcode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, barcode);

  @override
  String toString() {
    return 'ProductBarcodesEvent.update(barcode: $barcode)';
  }
}

/// @nodoc
abstract mixin class $UpdateProductBarcodeCopyWith<$Res>
    implements $ProductBarcodesEventCopyWith<$Res> {
  factory $UpdateProductBarcodeCopyWith(UpdateProductBarcode value,
          $Res Function(UpdateProductBarcode) _then) =
      _$UpdateProductBarcodeCopyWithImpl;
  @useResult
  $Res call({ProductBarcode barcode});
}

/// @nodoc
class _$UpdateProductBarcodeCopyWithImpl<$Res>
    implements $UpdateProductBarcodeCopyWith<$Res> {
  _$UpdateProductBarcodeCopyWithImpl(this._self, this._then);

  final UpdateProductBarcode _self;
  final $Res Function(UpdateProductBarcode) _then;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? barcode = null,
  }) {
    return _then(UpdateProductBarcode(
      barcode: null == barcode
          ? _self.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as ProductBarcode,
    ));
  }
}

/// @nodoc

class DeleteProductBarcode implements ProductBarcodesEvent {
  const DeleteProductBarcode({required this.id});

  final int id;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteProductBarcodeCopyWith<DeleteProductBarcode> get copyWith =>
      _$DeleteProductBarcodeCopyWithImpl<DeleteProductBarcode>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteProductBarcode &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ProductBarcodesEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeleteProductBarcodeCopyWith<$Res>
    implements $ProductBarcodesEventCopyWith<$Res> {
  factory $DeleteProductBarcodeCopyWith(DeleteProductBarcode value,
          $Res Function(DeleteProductBarcode) _then) =
      _$DeleteProductBarcodeCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteProductBarcodeCopyWithImpl<$Res>
    implements $DeleteProductBarcodeCopyWith<$Res> {
  _$DeleteProductBarcodeCopyWithImpl(this._self, this._then);

  final DeleteProductBarcode _self;
  final $Res Function(DeleteProductBarcode) _then;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeleteProductBarcode(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class SetDefaultBarcode implements ProductBarcodesEvent {
  const SetDefaultBarcode({required this.productId, required this.barcodeId});

  final int productId;
  final int barcodeId;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetDefaultBarcodeCopyWith<SetDefaultBarcode> get copyWith =>
      _$SetDefaultBarcodeCopyWithImpl<SetDefaultBarcode>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetDefaultBarcode &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.barcodeId, barcodeId) ||
                other.barcodeId == barcodeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId, barcodeId);

  @override
  String toString() {
    return 'ProductBarcodesEvent.setDefault(productId: $productId, barcodeId: $barcodeId)';
  }
}

/// @nodoc
abstract mixin class $SetDefaultBarcodeCopyWith<$Res>
    implements $ProductBarcodesEventCopyWith<$Res> {
  factory $SetDefaultBarcodeCopyWith(
          SetDefaultBarcode value, $Res Function(SetDefaultBarcode) _then) =
      _$SetDefaultBarcodeCopyWithImpl;
  @useResult
  $Res call({int productId, int barcodeId});
}

/// @nodoc
class _$SetDefaultBarcodeCopyWithImpl<$Res>
    implements $SetDefaultBarcodeCopyWith<$Res> {
  _$SetDefaultBarcodeCopyWithImpl(this._self, this._then);

  final SetDefaultBarcode _self;
  final $Res Function(SetDefaultBarcode) _then;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
    Object? barcodeId = null,
  }) {
    return _then(SetDefaultBarcode(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      barcodeId: null == barcodeId
          ? _self.barcodeId
          : barcodeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ToggleProductBarcode implements ProductBarcodesEvent {
  const ToggleProductBarcode({required this.id, required this.isActive});

  final int id;
  final bool isActive;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ToggleProductBarcodeCopyWith<ToggleProductBarcode> get copyWith =>
      _$ToggleProductBarcodeCopyWithImpl<ToggleProductBarcode>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ToggleProductBarcode &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, isActive);

  @override
  String toString() {
    return 'ProductBarcodesEvent.toggle(id: $id, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $ToggleProductBarcodeCopyWith<$Res>
    implements $ProductBarcodesEventCopyWith<$Res> {
  factory $ToggleProductBarcodeCopyWith(ToggleProductBarcode value,
          $Res Function(ToggleProductBarcode) _then) =
      _$ToggleProductBarcodeCopyWithImpl;
  @useResult
  $Res call({int id, bool isActive});
}

/// @nodoc
class _$ToggleProductBarcodeCopyWithImpl<$Res>
    implements $ToggleProductBarcodeCopyWith<$Res> {
  _$ToggleProductBarcodeCopyWithImpl(this._self, this._then);

  final ToggleProductBarcode _self;
  final $Res Function(ToggleProductBarcode) _then;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? isActive = null,
  }) {
    return _then(ToggleProductBarcode(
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

class ProductBarcodesWatchError implements ProductBarcodesEvent {
  const ProductBarcodesWatchError({required this.message});

  final String message;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductBarcodesWatchErrorCopyWith<ProductBarcodesWatchError> get copyWith =>
      _$ProductBarcodesWatchErrorCopyWithImpl<ProductBarcodesWatchError>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductBarcodesWatchError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ProductBarcodesEvent.watchError(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ProductBarcodesWatchErrorCopyWith<$Res>
    implements $ProductBarcodesEventCopyWith<$Res> {
  factory $ProductBarcodesWatchErrorCopyWith(ProductBarcodesWatchError value,
          $Res Function(ProductBarcodesWatchError) _then) =
      _$ProductBarcodesWatchErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$ProductBarcodesWatchErrorCopyWithImpl<$Res>
    implements $ProductBarcodesWatchErrorCopyWith<$Res> {
  _$ProductBarcodesWatchErrorCopyWithImpl(this._self, this._then);

  final ProductBarcodesWatchError _self;
  final $Res Function(ProductBarcodesWatchError) _then;

  /// Create a copy of ProductBarcodesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(ProductBarcodesWatchError(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ClearSelectedBarcode implements ProductBarcodesEvent {
  const ClearSelectedBarcode();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearSelectedBarcode);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductBarcodesEvent.clearSelectedBarcode()';
  }
}

// dart format on
