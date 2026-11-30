// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_receipt_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseReceiptItem {
  int get id;
  int get purchaseReceiptId;
  int get purchaseItemId;
  double get quantity;
  double get rejectedQuantity;
  String? get notes;

  /// Create a copy of PurchaseReceiptItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseReceiptItemCopyWith<PurchaseReceiptItem> get copyWith =>
      _$PurchaseReceiptItemCopyWithImpl<PurchaseReceiptItem>(
          this as PurchaseReceiptItem, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseReceiptItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.purchaseReceiptId, purchaseReceiptId) ||
                other.purchaseReceiptId == purchaseReceiptId) &&
            (identical(other.purchaseItemId, purchaseItemId) ||
                other.purchaseItemId == purchaseItemId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.rejectedQuantity, rejectedQuantity) ||
                other.rejectedQuantity == rejectedQuantity) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, purchaseReceiptId,
      purchaseItemId, quantity, rejectedQuantity, notes);

  @override
  String toString() {
    return 'PurchaseReceiptItem(id: $id, purchaseReceiptId: $purchaseReceiptId, purchaseItemId: $purchaseItemId, quantity: $quantity, rejectedQuantity: $rejectedQuantity, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $PurchaseReceiptItemCopyWith<$Res> {
  factory $PurchaseReceiptItemCopyWith(
          PurchaseReceiptItem value, $Res Function(PurchaseReceiptItem) _then) =
      _$PurchaseReceiptItemCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int purchaseReceiptId,
      int purchaseItemId,
      double quantity,
      double rejectedQuantity,
      String? notes});
}

/// @nodoc
class _$PurchaseReceiptItemCopyWithImpl<$Res>
    implements $PurchaseReceiptItemCopyWith<$Res> {
  _$PurchaseReceiptItemCopyWithImpl(this._self, this._then);

  final PurchaseReceiptItem _self;
  final $Res Function(PurchaseReceiptItem) _then;

  /// Create a copy of PurchaseReceiptItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? purchaseReceiptId = null,
    Object? purchaseItemId = null,
    Object? quantity = null,
    Object? rejectedQuantity = null,
    Object? notes = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      purchaseReceiptId: null == purchaseReceiptId
          ? _self.purchaseReceiptId
          : purchaseReceiptId // ignore: cast_nullable_to_non_nullable
              as int,
      purchaseItemId: null == purchaseItemId
          ? _self.purchaseItemId
          : purchaseItemId // ignore: cast_nullable_to_non_nullable
              as int,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      rejectedQuantity: null == rejectedQuantity
          ? _self.rejectedQuantity
          : rejectedQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PurchaseReceiptItem].
extension PurchaseReceiptItemPatterns on PurchaseReceiptItem {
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
    TResult Function(_PurchaseReceiptItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptItem() when $default != null:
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
    TResult Function(_PurchaseReceiptItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptItem():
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
    TResult? Function(_PurchaseReceiptItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptItem() when $default != null:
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
    TResult Function(int id, int purchaseReceiptId, int purchaseItemId,
            double quantity, double rejectedQuantity, String? notes)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptItem() when $default != null:
        return $default(_that.id, _that.purchaseReceiptId, _that.purchaseItemId,
            _that.quantity, _that.rejectedQuantity, _that.notes);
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
    TResult Function(int id, int purchaseReceiptId, int purchaseItemId,
            double quantity, double rejectedQuantity, String? notes)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptItem():
        return $default(_that.id, _that.purchaseReceiptId, _that.purchaseItemId,
            _that.quantity, _that.rejectedQuantity, _that.notes);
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
    TResult? Function(int id, int purchaseReceiptId, int purchaseItemId,
            double quantity, double rejectedQuantity, String? notes)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptItem() when $default != null:
        return $default(_that.id, _that.purchaseReceiptId, _that.purchaseItemId,
            _that.quantity, _that.rejectedQuantity, _that.notes);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PurchaseReceiptItem extends PurchaseReceiptItem {
  const _PurchaseReceiptItem(
      {required this.id,
      required this.purchaseReceiptId,
      required this.purchaseItemId,
      required this.quantity,
      this.rejectedQuantity = 0.0,
      this.notes})
      : super._();

  @override
  final int id;
  @override
  final int purchaseReceiptId;
  @override
  final int purchaseItemId;
  @override
  final double quantity;
  @override
  @JsonKey()
  final double rejectedQuantity;
  @override
  final String? notes;

  /// Create a copy of PurchaseReceiptItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PurchaseReceiptItemCopyWith<_PurchaseReceiptItem> get copyWith =>
      __$PurchaseReceiptItemCopyWithImpl<_PurchaseReceiptItem>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PurchaseReceiptItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.purchaseReceiptId, purchaseReceiptId) ||
                other.purchaseReceiptId == purchaseReceiptId) &&
            (identical(other.purchaseItemId, purchaseItemId) ||
                other.purchaseItemId == purchaseItemId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.rejectedQuantity, rejectedQuantity) ||
                other.rejectedQuantity == rejectedQuantity) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, purchaseReceiptId,
      purchaseItemId, quantity, rejectedQuantity, notes);

  @override
  String toString() {
    return 'PurchaseReceiptItem(id: $id, purchaseReceiptId: $purchaseReceiptId, purchaseItemId: $purchaseItemId, quantity: $quantity, rejectedQuantity: $rejectedQuantity, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$PurchaseReceiptItemCopyWith<$Res>
    implements $PurchaseReceiptItemCopyWith<$Res> {
  factory _$PurchaseReceiptItemCopyWith(_PurchaseReceiptItem value,
          $Res Function(_PurchaseReceiptItem) _then) =
      __$PurchaseReceiptItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int purchaseReceiptId,
      int purchaseItemId,
      double quantity,
      double rejectedQuantity,
      String? notes});
}

/// @nodoc
class __$PurchaseReceiptItemCopyWithImpl<$Res>
    implements _$PurchaseReceiptItemCopyWith<$Res> {
  __$PurchaseReceiptItemCopyWithImpl(this._self, this._then);

  final _PurchaseReceiptItem _self;
  final $Res Function(_PurchaseReceiptItem) _then;

  /// Create a copy of PurchaseReceiptItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? purchaseReceiptId = null,
    Object? purchaseItemId = null,
    Object? quantity = null,
    Object? rejectedQuantity = null,
    Object? notes = freezed,
  }) {
    return _then(_PurchaseReceiptItem(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      purchaseReceiptId: null == purchaseReceiptId
          ? _self.purchaseReceiptId
          : purchaseReceiptId // ignore: cast_nullable_to_non_nullable
              as int,
      purchaseItemId: null == purchaseItemId
          ? _self.purchaseItemId
          : purchaseItemId // ignore: cast_nullable_to_non_nullable
              as int,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      rejectedQuantity: null == rejectedQuantity
          ? _self.rejectedQuantity
          : rejectedQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
