// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_images_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductImagesState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProductImagesState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductImagesState()';
  }
}

/// @nodoc
class $ProductImagesStateCopyWith<$Res> {
  $ProductImagesStateCopyWith(
      ProductImagesState _, $Res Function(ProductImagesState) __);
}

/// Adds pattern-matching-related methods to [ProductImagesState].
extension ProductImagesStatePatterns on ProductImagesState {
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
    TResult Function(ProductImagesInitial value)? initial,
    TResult Function(ProductImagesLoading value)? loading,
    TResult Function(ProductImagesLoaded value)? loaded,
    TResult Function(ProductImagesError value)? error,
    TResult Function(ProductImagesProcessing value)? processing,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ProductImagesInitial() when initial != null:
        return initial(_that);
      case ProductImagesLoading() when loading != null:
        return loading(_that);
      case ProductImagesLoaded() when loaded != null:
        return loaded(_that);
      case ProductImagesError() when error != null:
        return error(_that);
      case ProductImagesProcessing() when processing != null:
        return processing(_that);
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
    required TResult Function(ProductImagesInitial value) initial,
    required TResult Function(ProductImagesLoading value) loading,
    required TResult Function(ProductImagesLoaded value) loaded,
    required TResult Function(ProductImagesError value) error,
    required TResult Function(ProductImagesProcessing value) processing,
  }) {
    final _that = this;
    switch (_that) {
      case ProductImagesInitial():
        return initial(_that);
      case ProductImagesLoading():
        return loading(_that);
      case ProductImagesLoaded():
        return loaded(_that);
      case ProductImagesError():
        return error(_that);
      case ProductImagesProcessing():
        return processing(_that);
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
    TResult? Function(ProductImagesInitial value)? initial,
    TResult? Function(ProductImagesLoading value)? loading,
    TResult? Function(ProductImagesLoaded value)? loaded,
    TResult? Function(ProductImagesError value)? error,
    TResult? Function(ProductImagesProcessing value)? processing,
  }) {
    final _that = this;
    switch (_that) {
      case ProductImagesInitial() when initial != null:
        return initial(_that);
      case ProductImagesLoading() when loading != null:
        return loading(_that);
      case ProductImagesLoaded() when loaded != null:
        return loaded(_that);
      case ProductImagesError() when error != null:
        return error(_that);
      case ProductImagesProcessing() when processing != null:
        return processing(_that);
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
    TResult Function()? initial,
    TResult Function(int productId)? loading,
    TResult Function(int productId, List<ProductImage> images, bool isWatching,
            bool isProcessing)?
        loaded,
    TResult Function(String message, List<ProductImage> images, int? productId)?
        error,
    TResult Function(
            int productId, List<ProductImage> images, String operation)?
        processing,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ProductImagesInitial() when initial != null:
        return initial();
      case ProductImagesLoading() when loading != null:
        return loading(_that.productId);
      case ProductImagesLoaded() when loaded != null:
        return loaded(_that.productId, _that.images, _that.isWatching,
            _that.isProcessing);
      case ProductImagesError() when error != null:
        return error(_that.message, _that.images, _that.productId);
      case ProductImagesProcessing() when processing != null:
        return processing(_that.productId, _that.images, _that.operation);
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
    required TResult Function() initial,
    required TResult Function(int productId) loading,
    required TResult Function(int productId, List<ProductImage> images,
            bool isWatching, bool isProcessing)
        loaded,
    required TResult Function(
            String message, List<ProductImage> images, int? productId)
        error,
    required TResult Function(
            int productId, List<ProductImage> images, String operation)
        processing,
  }) {
    final _that = this;
    switch (_that) {
      case ProductImagesInitial():
        return initial();
      case ProductImagesLoading():
        return loading(_that.productId);
      case ProductImagesLoaded():
        return loaded(_that.productId, _that.images, _that.isWatching,
            _that.isProcessing);
      case ProductImagesError():
        return error(_that.message, _that.images, _that.productId);
      case ProductImagesProcessing():
        return processing(_that.productId, _that.images, _that.operation);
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
    TResult? Function()? initial,
    TResult? Function(int productId)? loading,
    TResult? Function(int productId, List<ProductImage> images, bool isWatching,
            bool isProcessing)?
        loaded,
    TResult? Function(
            String message, List<ProductImage> images, int? productId)?
        error,
    TResult? Function(
            int productId, List<ProductImage> images, String operation)?
        processing,
  }) {
    final _that = this;
    switch (_that) {
      case ProductImagesInitial() when initial != null:
        return initial();
      case ProductImagesLoading() when loading != null:
        return loading(_that.productId);
      case ProductImagesLoaded() when loaded != null:
        return loaded(_that.productId, _that.images, _that.isWatching,
            _that.isProcessing);
      case ProductImagesError() when error != null:
        return error(_that.message, _that.images, _that.productId);
      case ProductImagesProcessing() when processing != null:
        return processing(_that.productId, _that.images, _that.operation);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ProductImagesInitial implements ProductImagesState {
  const ProductImagesInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProductImagesInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductImagesState.initial()';
  }
}

/// @nodoc

class ProductImagesLoading implements ProductImagesState {
  const ProductImagesLoading({required this.productId});

  final int productId;

  /// Create a copy of ProductImagesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductImagesLoadingCopyWith<ProductImagesLoading> get copyWith =>
      _$ProductImagesLoadingCopyWithImpl<ProductImagesLoading>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductImagesLoading &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'ProductImagesState.loading(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $ProductImagesLoadingCopyWith<$Res>
    implements $ProductImagesStateCopyWith<$Res> {
  factory $ProductImagesLoadingCopyWith(ProductImagesLoading value,
          $Res Function(ProductImagesLoading) _then) =
      _$ProductImagesLoadingCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$ProductImagesLoadingCopyWithImpl<$Res>
    implements $ProductImagesLoadingCopyWith<$Res> {
  _$ProductImagesLoadingCopyWithImpl(this._self, this._then);

  final ProductImagesLoading _self;
  final $Res Function(ProductImagesLoading) _then;

  /// Create a copy of ProductImagesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(ProductImagesLoading(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ProductImagesLoaded implements ProductImagesState {
  const ProductImagesLoaded(
      {required this.productId,
      required final List<ProductImage> images,
      this.isWatching = false,
      this.isProcessing = false})
      : _images = images;

  final int productId;
  final List<ProductImage> _images;
  List<ProductImage> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @JsonKey()
  final bool isWatching;
  @JsonKey()
  final bool isProcessing;

  /// Create a copy of ProductImagesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductImagesLoadedCopyWith<ProductImagesLoaded> get copyWith =>
      _$ProductImagesLoadedCopyWithImpl<ProductImagesLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductImagesLoaded &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isProcessing, isProcessing) ||
                other.isProcessing == isProcessing));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId,
      const DeepCollectionEquality().hash(_images), isWatching, isProcessing);

  @override
  String toString() {
    return 'ProductImagesState.loaded(productId: $productId, images: $images, isWatching: $isWatching, isProcessing: $isProcessing)';
  }
}

/// @nodoc
abstract mixin class $ProductImagesLoadedCopyWith<$Res>
    implements $ProductImagesStateCopyWith<$Res> {
  factory $ProductImagesLoadedCopyWith(
          ProductImagesLoaded value, $Res Function(ProductImagesLoaded) _then) =
      _$ProductImagesLoadedCopyWithImpl;
  @useResult
  $Res call(
      {int productId,
      List<ProductImage> images,
      bool isWatching,
      bool isProcessing});
}

/// @nodoc
class _$ProductImagesLoadedCopyWithImpl<$Res>
    implements $ProductImagesLoadedCopyWith<$Res> {
  _$ProductImagesLoadedCopyWithImpl(this._self, this._then);

  final ProductImagesLoaded _self;
  final $Res Function(ProductImagesLoaded) _then;

  /// Create a copy of ProductImagesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
    Object? images = null,
    Object? isWatching = null,
    Object? isProcessing = null,
  }) {
    return _then(ProductImagesLoaded(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      images: null == images
          ? _self._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ProductImage>,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isProcessing: null == isProcessing
          ? _self.isProcessing
          : isProcessing // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class ProductImagesError implements ProductImagesState {
  const ProductImagesError(
      {required this.message,
      final List<ProductImage> images = const [],
      this.productId})
      : _images = images;

  final String message;
  final List<ProductImage> _images;
  @JsonKey()
  List<ProductImage> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  final int? productId;

  /// Create a copy of ProductImagesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductImagesErrorCopyWith<ProductImagesError> get copyWith =>
      _$ProductImagesErrorCopyWithImpl<ProductImagesError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductImagesError &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message,
      const DeepCollectionEquality().hash(_images), productId);

  @override
  String toString() {
    return 'ProductImagesState.error(message: $message, images: $images, productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $ProductImagesErrorCopyWith<$Res>
    implements $ProductImagesStateCopyWith<$Res> {
  factory $ProductImagesErrorCopyWith(
          ProductImagesError value, $Res Function(ProductImagesError) _then) =
      _$ProductImagesErrorCopyWithImpl;
  @useResult
  $Res call({String message, List<ProductImage> images, int? productId});
}

/// @nodoc
class _$ProductImagesErrorCopyWithImpl<$Res>
    implements $ProductImagesErrorCopyWith<$Res> {
  _$ProductImagesErrorCopyWithImpl(this._self, this._then);

  final ProductImagesError _self;
  final $Res Function(ProductImagesError) _then;

  /// Create a copy of ProductImagesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? images = null,
    Object? productId = freezed,
  }) {
    return _then(ProductImagesError(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _self._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ProductImage>,
      productId: freezed == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class ProductImagesProcessing implements ProductImagesState {
  const ProductImagesProcessing(
      {required this.productId,
      required final List<ProductImage> images,
      required this.operation})
      : _images = images;

  final int productId;
  final List<ProductImage> _images;
  List<ProductImage> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  final String operation;

  /// Create a copy of ProductImagesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductImagesProcessingCopyWith<ProductImagesProcessing> get copyWith =>
      _$ProductImagesProcessingCopyWithImpl<ProductImagesProcessing>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductImagesProcessing &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.operation, operation) ||
                other.operation == operation));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId,
      const DeepCollectionEquality().hash(_images), operation);

  @override
  String toString() {
    return 'ProductImagesState.processing(productId: $productId, images: $images, operation: $operation)';
  }
}

/// @nodoc
abstract mixin class $ProductImagesProcessingCopyWith<$Res>
    implements $ProductImagesStateCopyWith<$Res> {
  factory $ProductImagesProcessingCopyWith(ProductImagesProcessing value,
          $Res Function(ProductImagesProcessing) _then) =
      _$ProductImagesProcessingCopyWithImpl;
  @useResult
  $Res call({int productId, List<ProductImage> images, String operation});
}

/// @nodoc
class _$ProductImagesProcessingCopyWithImpl<$Res>
    implements $ProductImagesProcessingCopyWith<$Res> {
  _$ProductImagesProcessingCopyWithImpl(this._self, this._then);

  final ProductImagesProcessing _self;
  final $Res Function(ProductImagesProcessing) _then;

  /// Create a copy of ProductImagesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
    Object? images = null,
    Object? operation = null,
  }) {
    return _then(ProductImagesProcessing(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      images: null == images
          ? _self._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ProductImage>,
      operation: null == operation
          ? _self.operation
          : operation // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
