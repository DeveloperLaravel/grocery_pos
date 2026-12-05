// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_tax.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductTax {
  int get id;
  int get productId;
  int get taxId;
  bool get isActive;
  DateTime get createdAt;

  /// Create a copy of ProductTax
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductTaxCopyWith<ProductTax> get copyWith =>
      _$ProductTaxCopyWithImpl<ProductTax>(this as ProductTax, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductTax &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.taxId, taxId) || other.taxId == taxId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, productId, taxId, isActive, createdAt);

  @override
  String toString() {
    return 'ProductTax(id: $id, productId: $productId, taxId: $taxId, isActive: $isActive, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $ProductTaxCopyWith<$Res> {
  factory $ProductTaxCopyWith(
          ProductTax value, $Res Function(ProductTax) _then) =
      _$ProductTaxCopyWithImpl;
  @useResult
  $Res call(
      {int id, int productId, int taxId, bool isActive, DateTime createdAt});
}

/// @nodoc
class _$ProductTaxCopyWithImpl<$Res> implements $ProductTaxCopyWith<$Res> {
  _$ProductTaxCopyWithImpl(this._self, this._then);

  final ProductTax _self;
  final $Res Function(ProductTax) _then;

  /// Create a copy of ProductTax
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = null,
    Object? taxId = null,
    Object? isActive = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      taxId: null == taxId
          ? _self.taxId
          : taxId // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProductTax].
extension ProductTaxPatterns on ProductTax {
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
    TResult Function(_ProductTax value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductTax() when $default != null:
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
    TResult Function(_ProductTax value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductTax():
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
    TResult? Function(_ProductTax value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductTax() when $default != null:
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
    TResult Function(int id, int productId, int taxId, bool isActive,
            DateTime createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductTax() when $default != null:
        return $default(_that.id, _that.productId, _that.taxId, _that.isActive,
            _that.createdAt);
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
            int id, int productId, int taxId, bool isActive, DateTime createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductTax():
        return $default(_that.id, _that.productId, _that.taxId, _that.isActive,
            _that.createdAt);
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
    TResult? Function(int id, int productId, int taxId, bool isActive,
            DateTime createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductTax() when $default != null:
        return $default(_that.id, _that.productId, _that.taxId, _that.isActive,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProductTax implements ProductTax {
  const _ProductTax(
      {required this.id,
      required this.productId,
      required this.taxId,
      this.isActive = true,
      required this.createdAt});

  @override
  final int id;
  @override
  final int productId;
  @override
  final int taxId;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final DateTime createdAt;

  /// Create a copy of ProductTax
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProductTaxCopyWith<_ProductTax> get copyWith =>
      __$ProductTaxCopyWithImpl<_ProductTax>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProductTax &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.taxId, taxId) || other.taxId == taxId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, productId, taxId, isActive, createdAt);

  @override
  String toString() {
    return 'ProductTax(id: $id, productId: $productId, taxId: $taxId, isActive: $isActive, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$ProductTaxCopyWith<$Res>
    implements $ProductTaxCopyWith<$Res> {
  factory _$ProductTaxCopyWith(
          _ProductTax value, $Res Function(_ProductTax) _then) =
      __$ProductTaxCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id, int productId, int taxId, bool isActive, DateTime createdAt});
}

/// @nodoc
class __$ProductTaxCopyWithImpl<$Res> implements _$ProductTaxCopyWith<$Res> {
  __$ProductTaxCopyWithImpl(this._self, this._then);

  final _ProductTax _self;
  final $Res Function(_ProductTax) _then;

  /// Create a copy of ProductTax
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? productId = null,
    Object? taxId = null,
    Object? isActive = null,
    Object? createdAt = null,
  }) {
    return _then(_ProductTax(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      taxId: null == taxId
          ? _self.taxId
          : taxId // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
