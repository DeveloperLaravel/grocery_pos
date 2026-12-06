// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_list_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PriceListItemModel {
  int get id;
  int get priceListId;
  int get productId;
  int? get productUnitId;
  double get price;
  double get minimumQuantity;
  double? get maximumQuantity;
  DateTime? get startsAt;
  DateTime? get endsAt;
  bool get isActive;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of PriceListItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PriceListItemModelCopyWith<PriceListItemModel> get copyWith =>
      _$PriceListItemModelCopyWithImpl<PriceListItemModel>(
          this as PriceListItemModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PriceListItemModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.priceListId, priceListId) ||
                other.priceListId == priceListId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.minimumQuantity, minimumQuantity) ||
                other.minimumQuantity == minimumQuantity) &&
            (identical(other.maximumQuantity, maximumQuantity) ||
                other.maximumQuantity == maximumQuantity) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      priceListId,
      productId,
      productUnitId,
      price,
      minimumQuantity,
      maximumQuantity,
      startsAt,
      endsAt,
      isActive,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'PriceListItemModel(id: $id, priceListId: $priceListId, productId: $productId, productUnitId: $productUnitId, price: $price, minimumQuantity: $minimumQuantity, maximumQuantity: $maximumQuantity, startsAt: $startsAt, endsAt: $endsAt, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $PriceListItemModelCopyWith<$Res> {
  factory $PriceListItemModelCopyWith(
          PriceListItemModel value, $Res Function(PriceListItemModel) _then) =
      _$PriceListItemModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int priceListId,
      int productId,
      int? productUnitId,
      double price,
      double minimumQuantity,
      double? maximumQuantity,
      DateTime? startsAt,
      DateTime? endsAt,
      bool isActive,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$PriceListItemModelCopyWithImpl<$Res>
    implements $PriceListItemModelCopyWith<$Res> {
  _$PriceListItemModelCopyWithImpl(this._self, this._then);

  final PriceListItemModel _self;
  final $Res Function(PriceListItemModel) _then;

  /// Create a copy of PriceListItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? priceListId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? price = null,
    Object? minimumQuantity = null,
    Object? maximumQuantity = freezed,
    Object? startsAt = freezed,
    Object? endsAt = freezed,
    Object? isActive = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      priceListId: null == priceListId
          ? _self.priceListId
          : priceListId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      minimumQuantity: null == minimumQuantity
          ? _self.minimumQuantity
          : minimumQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      maximumQuantity: freezed == maximumQuantity
          ? _self.maximumQuantity
          : maximumQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      startsAt: freezed == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endsAt: freezed == endsAt
          ? _self.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PriceListItemModel].
extension PriceListItemModelPatterns on PriceListItemModel {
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
    TResult Function(_PriceListItemModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PriceListItemModel() when $default != null:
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
    TResult Function(_PriceListItemModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListItemModel():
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
    TResult? Function(_PriceListItemModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListItemModel() when $default != null:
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
            int id,
            int priceListId,
            int productId,
            int? productUnitId,
            double price,
            double minimumQuantity,
            double? maximumQuantity,
            DateTime? startsAt,
            DateTime? endsAt,
            bool isActive,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PriceListItemModel() when $default != null:
        return $default(
            _that.id,
            _that.priceListId,
            _that.productId,
            _that.productUnitId,
            _that.price,
            _that.minimumQuantity,
            _that.maximumQuantity,
            _that.startsAt,
            _that.endsAt,
            _that.isActive,
            _that.createdAt,
            _that.updatedAt);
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
            int id,
            int priceListId,
            int productId,
            int? productUnitId,
            double price,
            double minimumQuantity,
            double? maximumQuantity,
            DateTime? startsAt,
            DateTime? endsAt,
            bool isActive,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListItemModel():
        return $default(
            _that.id,
            _that.priceListId,
            _that.productId,
            _that.productUnitId,
            _that.price,
            _that.minimumQuantity,
            _that.maximumQuantity,
            _that.startsAt,
            _that.endsAt,
            _that.isActive,
            _that.createdAt,
            _that.updatedAt);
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
            int id,
            int priceListId,
            int productId,
            int? productUnitId,
            double price,
            double minimumQuantity,
            double? maximumQuantity,
            DateTime? startsAt,
            DateTime? endsAt,
            bool isActive,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListItemModel() when $default != null:
        return $default(
            _that.id,
            _that.priceListId,
            _that.productId,
            _that.productUnitId,
            _that.price,
            _that.minimumQuantity,
            _that.maximumQuantity,
            _that.startsAt,
            _that.endsAt,
            _that.isActive,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PriceListItemModel implements PriceListItemModel {
  const _PriceListItemModel(
      {required this.id,
      required this.priceListId,
      required this.productId,
      this.productUnitId,
      required this.price,
      required this.minimumQuantity,
      this.maximumQuantity,
      this.startsAt,
      this.endsAt,
      required this.isActive,
      required this.createdAt,
      this.updatedAt});

  @override
  final int id;
  @override
  final int priceListId;
  @override
  final int productId;
  @override
  final int? productUnitId;
  @override
  final double price;
  @override
  final double minimumQuantity;
  @override
  final double? maximumQuantity;
  @override
  final DateTime? startsAt;
  @override
  final DateTime? endsAt;
  @override
  final bool isActive;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of PriceListItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PriceListItemModelCopyWith<_PriceListItemModel> get copyWith =>
      __$PriceListItemModelCopyWithImpl<_PriceListItemModel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PriceListItemModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.priceListId, priceListId) ||
                other.priceListId == priceListId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.minimumQuantity, minimumQuantity) ||
                other.minimumQuantity == minimumQuantity) &&
            (identical(other.maximumQuantity, maximumQuantity) ||
                other.maximumQuantity == maximumQuantity) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      priceListId,
      productId,
      productUnitId,
      price,
      minimumQuantity,
      maximumQuantity,
      startsAt,
      endsAt,
      isActive,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'PriceListItemModel(id: $id, priceListId: $priceListId, productId: $productId, productUnitId: $productUnitId, price: $price, minimumQuantity: $minimumQuantity, maximumQuantity: $maximumQuantity, startsAt: $startsAt, endsAt: $endsAt, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$PriceListItemModelCopyWith<$Res>
    implements $PriceListItemModelCopyWith<$Res> {
  factory _$PriceListItemModelCopyWith(
          _PriceListItemModel value, $Res Function(_PriceListItemModel) _then) =
      __$PriceListItemModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int priceListId,
      int productId,
      int? productUnitId,
      double price,
      double minimumQuantity,
      double? maximumQuantity,
      DateTime? startsAt,
      DateTime? endsAt,
      bool isActive,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$PriceListItemModelCopyWithImpl<$Res>
    implements _$PriceListItemModelCopyWith<$Res> {
  __$PriceListItemModelCopyWithImpl(this._self, this._then);

  final _PriceListItemModel _self;
  final $Res Function(_PriceListItemModel) _then;

  /// Create a copy of PriceListItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? priceListId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? price = null,
    Object? minimumQuantity = null,
    Object? maximumQuantity = freezed,
    Object? startsAt = freezed,
    Object? endsAt = freezed,
    Object? isActive = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_PriceListItemModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      priceListId: null == priceListId
          ? _self.priceListId
          : priceListId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      minimumQuantity: null == minimumQuantity
          ? _self.minimumQuantity
          : minimumQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      maximumQuantity: freezed == maximumQuantity
          ? _self.maximumQuantity
          : maximumQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      startsAt: freezed == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endsAt: freezed == endsAt
          ? _self.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
