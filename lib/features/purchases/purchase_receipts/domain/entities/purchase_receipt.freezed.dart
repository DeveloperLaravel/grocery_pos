// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_receipt.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseReceipt {
  int get id;
  int get purchaseOrderId;
  String get receiptNumber;
  DateTime get receivedAt;
  String get status;
  String? get notes;
  String? get internalNotes;
  DateTime get createdAt;
  DateTime get updatedAt;
  List<PurchaseReceiptItem> get items;

  /// Create a copy of PurchaseReceipt
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseReceiptCopyWith<PurchaseReceipt> get copyWith =>
      _$PurchaseReceiptCopyWithImpl<PurchaseReceipt>(
          this as PurchaseReceipt, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseReceipt &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.purchaseOrderId, purchaseOrderId) ||
                other.purchaseOrderId == purchaseOrderId) &&
            (identical(other.receiptNumber, receiptNumber) ||
                other.receiptNumber == receiptNumber) &&
            (identical(other.receivedAt, receivedAt) ||
                other.receivedAt == receivedAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.internalNotes, internalNotes) ||
                other.internalNotes == internalNotes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other.items, items));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      purchaseOrderId,
      receiptNumber,
      receivedAt,
      status,
      notes,
      internalNotes,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(items));

  @override
  String toString() {
    return 'PurchaseReceipt(id: $id, purchaseOrderId: $purchaseOrderId, receiptNumber: $receiptNumber, receivedAt: $receivedAt, status: $status, notes: $notes, internalNotes: $internalNotes, createdAt: $createdAt, updatedAt: $updatedAt, items: $items)';
  }
}

/// @nodoc
abstract mixin class $PurchaseReceiptCopyWith<$Res> {
  factory $PurchaseReceiptCopyWith(
          PurchaseReceipt value, $Res Function(PurchaseReceipt) _then) =
      _$PurchaseReceiptCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int purchaseOrderId,
      String receiptNumber,
      DateTime receivedAt,
      String status,
      String? notes,
      String? internalNotes,
      DateTime createdAt,
      DateTime updatedAt,
      List<PurchaseReceiptItem> items});
}

/// @nodoc
class _$PurchaseReceiptCopyWithImpl<$Res>
    implements $PurchaseReceiptCopyWith<$Res> {
  _$PurchaseReceiptCopyWithImpl(this._self, this._then);

  final PurchaseReceipt _self;
  final $Res Function(PurchaseReceipt) _then;

  /// Create a copy of PurchaseReceipt
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? purchaseOrderId = null,
    Object? receiptNumber = null,
    Object? receivedAt = null,
    Object? status = null,
    Object? notes = freezed,
    Object? internalNotes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? items = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      purchaseOrderId: null == purchaseOrderId
          ? _self.purchaseOrderId
          : purchaseOrderId // ignore: cast_nullable_to_non_nullable
              as int,
      receiptNumber: null == receiptNumber
          ? _self.receiptNumber
          : receiptNumber // ignore: cast_nullable_to_non_nullable
              as String,
      receivedAt: null == receivedAt
          ? _self.receivedAt
          : receivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      internalNotes: freezed == internalNotes
          ? _self.internalNotes
          : internalNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PurchaseReceiptItem>,
    ));
  }
}

/// Adds pattern-matching-related methods to [PurchaseReceipt].
extension PurchaseReceiptPatterns on PurchaseReceipt {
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
    TResult Function(_PurchaseReceipt value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceipt() when $default != null:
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
    TResult Function(_PurchaseReceipt value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceipt():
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
    TResult? Function(_PurchaseReceipt value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceipt() when $default != null:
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
            int purchaseOrderId,
            String receiptNumber,
            DateTime receivedAt,
            String status,
            String? notes,
            String? internalNotes,
            DateTime createdAt,
            DateTime updatedAt,
            List<PurchaseReceiptItem> items)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceipt() when $default != null:
        return $default(
            _that.id,
            _that.purchaseOrderId,
            _that.receiptNumber,
            _that.receivedAt,
            _that.status,
            _that.notes,
            _that.internalNotes,
            _that.createdAt,
            _that.updatedAt,
            _that.items);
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
            int purchaseOrderId,
            String receiptNumber,
            DateTime receivedAt,
            String status,
            String? notes,
            String? internalNotes,
            DateTime createdAt,
            DateTime updatedAt,
            List<PurchaseReceiptItem> items)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceipt():
        return $default(
            _that.id,
            _that.purchaseOrderId,
            _that.receiptNumber,
            _that.receivedAt,
            _that.status,
            _that.notes,
            _that.internalNotes,
            _that.createdAt,
            _that.updatedAt,
            _that.items);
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
            int purchaseOrderId,
            String receiptNumber,
            DateTime receivedAt,
            String status,
            String? notes,
            String? internalNotes,
            DateTime createdAt,
            DateTime updatedAt,
            List<PurchaseReceiptItem> items)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceipt() when $default != null:
        return $default(
            _that.id,
            _that.purchaseOrderId,
            _that.receiptNumber,
            _that.receivedAt,
            _that.status,
            _that.notes,
            _that.internalNotes,
            _that.createdAt,
            _that.updatedAt,
            _that.items);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PurchaseReceipt extends PurchaseReceipt {
  const _PurchaseReceipt(
      {required this.id,
      required this.purchaseOrderId,
      required this.receiptNumber,
      required this.receivedAt,
      this.status = 'draft',
      this.notes,
      this.internalNotes,
      required this.createdAt,
      required this.updatedAt,
      final List<PurchaseReceiptItem> items = const []})
      : _items = items,
        super._();

  @override
  final int id;
  @override
  final int purchaseOrderId;
  @override
  final String receiptNumber;
  @override
  final DateTime receivedAt;
  @override
  @JsonKey()
  final String status;
  @override
  final String? notes;
  @override
  final String? internalNotes;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  final List<PurchaseReceiptItem> _items;
  @override
  @JsonKey()
  List<PurchaseReceiptItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of PurchaseReceipt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PurchaseReceiptCopyWith<_PurchaseReceipt> get copyWith =>
      __$PurchaseReceiptCopyWithImpl<_PurchaseReceipt>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PurchaseReceipt &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.purchaseOrderId, purchaseOrderId) ||
                other.purchaseOrderId == purchaseOrderId) &&
            (identical(other.receiptNumber, receiptNumber) ||
                other.receiptNumber == receiptNumber) &&
            (identical(other.receivedAt, receivedAt) ||
                other.receivedAt == receivedAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.internalNotes, internalNotes) ||
                other.internalNotes == internalNotes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      purchaseOrderId,
      receiptNumber,
      receivedAt,
      status,
      notes,
      internalNotes,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'PurchaseReceipt(id: $id, purchaseOrderId: $purchaseOrderId, receiptNumber: $receiptNumber, receivedAt: $receivedAt, status: $status, notes: $notes, internalNotes: $internalNotes, createdAt: $createdAt, updatedAt: $updatedAt, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$PurchaseReceiptCopyWith<$Res>
    implements $PurchaseReceiptCopyWith<$Res> {
  factory _$PurchaseReceiptCopyWith(
          _PurchaseReceipt value, $Res Function(_PurchaseReceipt) _then) =
      __$PurchaseReceiptCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int purchaseOrderId,
      String receiptNumber,
      DateTime receivedAt,
      String status,
      String? notes,
      String? internalNotes,
      DateTime createdAt,
      DateTime updatedAt,
      List<PurchaseReceiptItem> items});
}

/// @nodoc
class __$PurchaseReceiptCopyWithImpl<$Res>
    implements _$PurchaseReceiptCopyWith<$Res> {
  __$PurchaseReceiptCopyWithImpl(this._self, this._then);

  final _PurchaseReceipt _self;
  final $Res Function(_PurchaseReceipt) _then;

  /// Create a copy of PurchaseReceipt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? purchaseOrderId = null,
    Object? receiptNumber = null,
    Object? receivedAt = null,
    Object? status = null,
    Object? notes = freezed,
    Object? internalNotes = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? items = null,
  }) {
    return _then(_PurchaseReceipt(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      purchaseOrderId: null == purchaseOrderId
          ? _self.purchaseOrderId
          : purchaseOrderId // ignore: cast_nullable_to_non_nullable
              as int,
      receiptNumber: null == receiptNumber
          ? _self.receiptNumber
          : receiptNumber // ignore: cast_nullable_to_non_nullable
              as String,
      receivedAt: null == receivedAt
          ? _self.receivedAt
          : receivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      internalNotes: freezed == internalNotes
          ? _self.internalNotes
          : internalNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PurchaseReceiptItem>,
    ));
  }
}

// dart format on
