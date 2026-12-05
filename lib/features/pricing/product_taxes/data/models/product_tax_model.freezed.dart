// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_tax_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductTaxModel {
  int get id;
  int get productId;
  int get taxId;
  bool get isActive;
  DateTime get createdAt;

  /// Create a copy of ProductTaxModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductTaxModelCopyWith<ProductTaxModel> get copyWith =>
      _$ProductTaxModelCopyWithImpl<ProductTaxModel>(
          this as ProductTaxModel, _$identity);

  /// Serializes this ProductTaxModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductTaxModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.taxId, taxId) || other.taxId == taxId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, productId, taxId, isActive, createdAt);

  @override
  String toString() {
    return 'ProductTaxModel(id: $id, productId: $productId, taxId: $taxId, isActive: $isActive, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $ProductTaxModelCopyWith<$Res> {
  factory $ProductTaxModelCopyWith(
          ProductTaxModel value, $Res Function(ProductTaxModel) _then) =
      _$ProductTaxModelCopyWithImpl;
  @useResult
  $Res call(
      {int id, int productId, int taxId, bool isActive, DateTime createdAt});
}

/// @nodoc
class _$ProductTaxModelCopyWithImpl<$Res>
    implements $ProductTaxModelCopyWith<$Res> {
  _$ProductTaxModelCopyWithImpl(this._self, this._then);

  final ProductTaxModel _self;
  final $Res Function(ProductTaxModel) _then;

  /// Create a copy of ProductTaxModel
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

/// Adds pattern-matching-related methods to [ProductTaxModel].
extension ProductTaxModelPatterns on ProductTaxModel {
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
    TResult Function(_ProductTaxModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductTaxModel() when $default != null:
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
    TResult Function(_ProductTaxModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductTaxModel():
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
    TResult? Function(_ProductTaxModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductTaxModel() when $default != null:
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
      case _ProductTaxModel() when $default != null:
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
      case _ProductTaxModel():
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
      case _ProductTaxModel() when $default != null:
        return $default(_that.id, _that.productId, _that.taxId, _that.isActive,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ProductTaxModel extends ProductTaxModel {
  const _ProductTaxModel(
      {required this.id,
      required this.productId,
      required this.taxId,
      this.isActive = true,
      required this.createdAt})
      : super._();
  factory _ProductTaxModel.fromJson(Map<String, dynamic> json) =>
      _$ProductTaxModelFromJson(json);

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

  /// Create a copy of ProductTaxModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProductTaxModelCopyWith<_ProductTaxModel> get copyWith =>
      __$ProductTaxModelCopyWithImpl<_ProductTaxModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ProductTaxModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProductTaxModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.taxId, taxId) || other.taxId == taxId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, productId, taxId, isActive, createdAt);

  @override
  String toString() {
    return 'ProductTaxModel(id: $id, productId: $productId, taxId: $taxId, isActive: $isActive, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$ProductTaxModelCopyWith<$Res>
    implements $ProductTaxModelCopyWith<$Res> {
  factory _$ProductTaxModelCopyWith(
          _ProductTaxModel value, $Res Function(_ProductTaxModel) _then) =
      __$ProductTaxModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id, int productId, int taxId, bool isActive, DateTime createdAt});
}

/// @nodoc
class __$ProductTaxModelCopyWithImpl<$Res>
    implements _$ProductTaxModelCopyWith<$Res> {
  __$ProductTaxModelCopyWithImpl(this._self, this._then);

  final _ProductTaxModel _self;
  final $Res Function(_ProductTaxModel) _then;

  /// Create a copy of ProductTaxModel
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
    return _then(_ProductTaxModel(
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
