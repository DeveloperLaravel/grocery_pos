// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_images_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductImagesEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProductImagesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductImagesEvent()';
  }
}

/// @nodoc
class $ProductImagesEventCopyWith<$Res> {
  $ProductImagesEventCopyWith(
      ProductImagesEvent _, $Res Function(ProductImagesEvent) __);
}

/// Adds pattern-matching-related methods to [ProductImagesEvent].
extension ProductImagesEventPatterns on ProductImagesEvent {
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
    TResult Function(LoadProductImages value)? load,
    TResult Function(WatchProductImagesEvent value)? watch,
    TResult Function(ProductImagesUpdated value)? imagesUpdated,
    TResult Function(InsertProductImageEvent value)? insert,
    TResult Function(UpdateProductImageEvent value)? update,
    TResult Function(SetPrimaryProductImageEvent value)? setPrimary,
    TResult Function(DeleteProductImageEvent value)? delete,
    TResult Function(StopWatchingProductImages value)? stopWatching,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductImages() when load != null:
        return load(_that);
      case WatchProductImagesEvent() when watch != null:
        return watch(_that);
      case ProductImagesUpdated() when imagesUpdated != null:
        return imagesUpdated(_that);
      case InsertProductImageEvent() when insert != null:
        return insert(_that);
      case UpdateProductImageEvent() when update != null:
        return update(_that);
      case SetPrimaryProductImageEvent() when setPrimary != null:
        return setPrimary(_that);
      case DeleteProductImageEvent() when delete != null:
        return delete(_that);
      case StopWatchingProductImages() when stopWatching != null:
        return stopWatching(_that);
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
    required TResult Function(LoadProductImages value) load,
    required TResult Function(WatchProductImagesEvent value) watch,
    required TResult Function(ProductImagesUpdated value) imagesUpdated,
    required TResult Function(InsertProductImageEvent value) insert,
    required TResult Function(UpdateProductImageEvent value) update,
    required TResult Function(SetPrimaryProductImageEvent value) setPrimary,
    required TResult Function(DeleteProductImageEvent value) delete,
    required TResult Function(StopWatchingProductImages value) stopWatching,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductImages():
        return load(_that);
      case WatchProductImagesEvent():
        return watch(_that);
      case ProductImagesUpdated():
        return imagesUpdated(_that);
      case InsertProductImageEvent():
        return insert(_that);
      case UpdateProductImageEvent():
        return update(_that);
      case SetPrimaryProductImageEvent():
        return setPrimary(_that);
      case DeleteProductImageEvent():
        return delete(_that);
      case StopWatchingProductImages():
        return stopWatching(_that);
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
    TResult? Function(LoadProductImages value)? load,
    TResult? Function(WatchProductImagesEvent value)? watch,
    TResult? Function(ProductImagesUpdated value)? imagesUpdated,
    TResult? Function(InsertProductImageEvent value)? insert,
    TResult? Function(UpdateProductImageEvent value)? update,
    TResult? Function(SetPrimaryProductImageEvent value)? setPrimary,
    TResult? Function(DeleteProductImageEvent value)? delete,
    TResult? Function(StopWatchingProductImages value)? stopWatching,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductImages() when load != null:
        return load(_that);
      case WatchProductImagesEvent() when watch != null:
        return watch(_that);
      case ProductImagesUpdated() when imagesUpdated != null:
        return imagesUpdated(_that);
      case InsertProductImageEvent() when insert != null:
        return insert(_that);
      case UpdateProductImageEvent() when update != null:
        return update(_that);
      case SetPrimaryProductImageEvent() when setPrimary != null:
        return setPrimary(_that);
      case DeleteProductImageEvent() when delete != null:
        return delete(_that);
      case StopWatchingProductImages() when stopWatching != null:
        return stopWatching(_that);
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
    TResult Function(List<ProductImage> images)? imagesUpdated,
    TResult Function(ProductImage image)? insert,
    TResult Function(ProductImage image)? update,
    TResult Function(int productId, int imageId)? setPrimary,
    TResult Function(int id)? delete,
    TResult Function()? stopWatching,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductImages() when load != null:
        return load(_that.productId);
      case WatchProductImagesEvent() when watch != null:
        return watch(_that.productId);
      case ProductImagesUpdated() when imagesUpdated != null:
        return imagesUpdated(_that.images);
      case InsertProductImageEvent() when insert != null:
        return insert(_that.image);
      case UpdateProductImageEvent() when update != null:
        return update(_that.image);
      case SetPrimaryProductImageEvent() when setPrimary != null:
        return setPrimary(_that.productId, _that.imageId);
      case DeleteProductImageEvent() when delete != null:
        return delete(_that.id);
      case StopWatchingProductImages() when stopWatching != null:
        return stopWatching();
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
    required TResult Function(List<ProductImage> images) imagesUpdated,
    required TResult Function(ProductImage image) insert,
    required TResult Function(ProductImage image) update,
    required TResult Function(int productId, int imageId) setPrimary,
    required TResult Function(int id) delete,
    required TResult Function() stopWatching,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductImages():
        return load(_that.productId);
      case WatchProductImagesEvent():
        return watch(_that.productId);
      case ProductImagesUpdated():
        return imagesUpdated(_that.images);
      case InsertProductImageEvent():
        return insert(_that.image);
      case UpdateProductImageEvent():
        return update(_that.image);
      case SetPrimaryProductImageEvent():
        return setPrimary(_that.productId, _that.imageId);
      case DeleteProductImageEvent():
        return delete(_that.id);
      case StopWatchingProductImages():
        return stopWatching();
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
    TResult? Function(List<ProductImage> images)? imagesUpdated,
    TResult? Function(ProductImage image)? insert,
    TResult? Function(ProductImage image)? update,
    TResult? Function(int productId, int imageId)? setPrimary,
    TResult? Function(int id)? delete,
    TResult? Function()? stopWatching,
  }) {
    final _that = this;
    switch (_that) {
      case LoadProductImages() when load != null:
        return load(_that.productId);
      case WatchProductImagesEvent() when watch != null:
        return watch(_that.productId);
      case ProductImagesUpdated() when imagesUpdated != null:
        return imagesUpdated(_that.images);
      case InsertProductImageEvent() when insert != null:
        return insert(_that.image);
      case UpdateProductImageEvent() when update != null:
        return update(_that.image);
      case SetPrimaryProductImageEvent() when setPrimary != null:
        return setPrimary(_that.productId, _that.imageId);
      case DeleteProductImageEvent() when delete != null:
        return delete(_that.id);
      case StopWatchingProductImages() when stopWatching != null:
        return stopWatching();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadProductImages implements ProductImagesEvent {
  const LoadProductImages({required this.productId});

  final int productId;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadProductImagesCopyWith<LoadProductImages> get copyWith =>
      _$LoadProductImagesCopyWithImpl<LoadProductImages>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadProductImages &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'ProductImagesEvent.load(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $LoadProductImagesCopyWith<$Res>
    implements $ProductImagesEventCopyWith<$Res> {
  factory $LoadProductImagesCopyWith(
          LoadProductImages value, $Res Function(LoadProductImages) _then) =
      _$LoadProductImagesCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$LoadProductImagesCopyWithImpl<$Res>
    implements $LoadProductImagesCopyWith<$Res> {
  _$LoadProductImagesCopyWithImpl(this._self, this._then);

  final LoadProductImages _self;
  final $Res Function(LoadProductImages) _then;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(LoadProductImages(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchProductImagesEvent implements ProductImagesEvent {
  const WatchProductImagesEvent({required this.productId});

  final int productId;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchProductImagesEventCopyWith<WatchProductImagesEvent> get copyWith =>
      _$WatchProductImagesEventCopyWithImpl<WatchProductImagesEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchProductImagesEvent &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'ProductImagesEvent.watch(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $WatchProductImagesEventCopyWith<$Res>
    implements $ProductImagesEventCopyWith<$Res> {
  factory $WatchProductImagesEventCopyWith(WatchProductImagesEvent value,
          $Res Function(WatchProductImagesEvent) _then) =
      _$WatchProductImagesEventCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$WatchProductImagesEventCopyWithImpl<$Res>
    implements $WatchProductImagesEventCopyWith<$Res> {
  _$WatchProductImagesEventCopyWithImpl(this._self, this._then);

  final WatchProductImagesEvent _self;
  final $Res Function(WatchProductImagesEvent) _then;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(WatchProductImagesEvent(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ProductImagesUpdated implements ProductImagesEvent {
  const ProductImagesUpdated({required final List<ProductImage> images})
      : _images = images;

  final List<ProductImage> _images;
  List<ProductImage> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductImagesUpdatedCopyWith<ProductImagesUpdated> get copyWith =>
      _$ProductImagesUpdatedCopyWithImpl<ProductImagesUpdated>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductImagesUpdated &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_images));

  @override
  String toString() {
    return 'ProductImagesEvent.imagesUpdated(images: $images)';
  }
}

/// @nodoc
abstract mixin class $ProductImagesUpdatedCopyWith<$Res>
    implements $ProductImagesEventCopyWith<$Res> {
  factory $ProductImagesUpdatedCopyWith(ProductImagesUpdated value,
          $Res Function(ProductImagesUpdated) _then) =
      _$ProductImagesUpdatedCopyWithImpl;
  @useResult
  $Res call({List<ProductImage> images});
}

/// @nodoc
class _$ProductImagesUpdatedCopyWithImpl<$Res>
    implements $ProductImagesUpdatedCopyWith<$Res> {
  _$ProductImagesUpdatedCopyWithImpl(this._self, this._then);

  final ProductImagesUpdated _self;
  final $Res Function(ProductImagesUpdated) _then;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? images = null,
  }) {
    return _then(ProductImagesUpdated(
      images: null == images
          ? _self._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ProductImage>,
    ));
  }
}

/// @nodoc

class InsertProductImageEvent implements ProductImagesEvent {
  const InsertProductImageEvent({required this.image});

  final ProductImage image;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InsertProductImageEventCopyWith<InsertProductImageEvent> get copyWith =>
      _$InsertProductImageEventCopyWithImpl<InsertProductImageEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InsertProductImageEvent &&
            (identical(other.image, image) || other.image == image));
  }

  @override
  int get hashCode => Object.hash(runtimeType, image);

  @override
  String toString() {
    return 'ProductImagesEvent.insert(image: $image)';
  }
}

/// @nodoc
abstract mixin class $InsertProductImageEventCopyWith<$Res>
    implements $ProductImagesEventCopyWith<$Res> {
  factory $InsertProductImageEventCopyWith(InsertProductImageEvent value,
          $Res Function(InsertProductImageEvent) _then) =
      _$InsertProductImageEventCopyWithImpl;
  @useResult
  $Res call({ProductImage image});
}

/// @nodoc
class _$InsertProductImageEventCopyWithImpl<$Res>
    implements $InsertProductImageEventCopyWith<$Res> {
  _$InsertProductImageEventCopyWithImpl(this._self, this._then);

  final InsertProductImageEvent _self;
  final $Res Function(InsertProductImageEvent) _then;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? image = null,
  }) {
    return _then(InsertProductImageEvent(
      image: null == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as ProductImage,
    ));
  }
}

/// @nodoc

class UpdateProductImageEvent implements ProductImagesEvent {
  const UpdateProductImageEvent({required this.image});

  final ProductImage image;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateProductImageEventCopyWith<UpdateProductImageEvent> get copyWith =>
      _$UpdateProductImageEventCopyWithImpl<UpdateProductImageEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateProductImageEvent &&
            (identical(other.image, image) || other.image == image));
  }

  @override
  int get hashCode => Object.hash(runtimeType, image);

  @override
  String toString() {
    return 'ProductImagesEvent.update(image: $image)';
  }
}

/// @nodoc
abstract mixin class $UpdateProductImageEventCopyWith<$Res>
    implements $ProductImagesEventCopyWith<$Res> {
  factory $UpdateProductImageEventCopyWith(UpdateProductImageEvent value,
          $Res Function(UpdateProductImageEvent) _then) =
      _$UpdateProductImageEventCopyWithImpl;
  @useResult
  $Res call({ProductImage image});
}

/// @nodoc
class _$UpdateProductImageEventCopyWithImpl<$Res>
    implements $UpdateProductImageEventCopyWith<$Res> {
  _$UpdateProductImageEventCopyWithImpl(this._self, this._then);

  final UpdateProductImageEvent _self;
  final $Res Function(UpdateProductImageEvent) _then;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? image = null,
  }) {
    return _then(UpdateProductImageEvent(
      image: null == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as ProductImage,
    ));
  }
}

/// @nodoc

class SetPrimaryProductImageEvent implements ProductImagesEvent {
  const SetPrimaryProductImageEvent(
      {required this.productId, required this.imageId});

  final int productId;
  final int imageId;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetPrimaryProductImageEventCopyWith<SetPrimaryProductImageEvent>
      get copyWith => _$SetPrimaryProductImageEventCopyWithImpl<
          SetPrimaryProductImageEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetPrimaryProductImageEvent &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.imageId, imageId) || other.imageId == imageId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId, imageId);

  @override
  String toString() {
    return 'ProductImagesEvent.setPrimary(productId: $productId, imageId: $imageId)';
  }
}

/// @nodoc
abstract mixin class $SetPrimaryProductImageEventCopyWith<$Res>
    implements $ProductImagesEventCopyWith<$Res> {
  factory $SetPrimaryProductImageEventCopyWith(
          SetPrimaryProductImageEvent value,
          $Res Function(SetPrimaryProductImageEvent) _then) =
      _$SetPrimaryProductImageEventCopyWithImpl;
  @useResult
  $Res call({int productId, int imageId});
}

/// @nodoc
class _$SetPrimaryProductImageEventCopyWithImpl<$Res>
    implements $SetPrimaryProductImageEventCopyWith<$Res> {
  _$SetPrimaryProductImageEventCopyWithImpl(this._self, this._then);

  final SetPrimaryProductImageEvent _self;
  final $Res Function(SetPrimaryProductImageEvent) _then;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
    Object? imageId = null,
  }) {
    return _then(SetPrimaryProductImageEvent(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      imageId: null == imageId
          ? _self.imageId
          : imageId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeleteProductImageEvent implements ProductImagesEvent {
  const DeleteProductImageEvent({required this.id});

  final int id;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteProductImageEventCopyWith<DeleteProductImageEvent> get copyWith =>
      _$DeleteProductImageEventCopyWithImpl<DeleteProductImageEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteProductImageEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ProductImagesEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeleteProductImageEventCopyWith<$Res>
    implements $ProductImagesEventCopyWith<$Res> {
  factory $DeleteProductImageEventCopyWith(DeleteProductImageEvent value,
          $Res Function(DeleteProductImageEvent) _then) =
      _$DeleteProductImageEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteProductImageEventCopyWithImpl<$Res>
    implements $DeleteProductImageEventCopyWith<$Res> {
  _$DeleteProductImageEventCopyWithImpl(this._self, this._then);

  final DeleteProductImageEvent _self;
  final $Res Function(DeleteProductImageEvent) _then;

  /// Create a copy of ProductImagesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeleteProductImageEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class StopWatchingProductImages implements ProductImagesEvent {
  const StopWatchingProductImages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StopWatchingProductImages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductImagesEvent.stopWatching()';
  }
}

// dart format on
