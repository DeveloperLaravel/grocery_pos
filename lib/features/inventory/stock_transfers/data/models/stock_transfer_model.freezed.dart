// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_transfer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockTransferModel {
  int get id;
  String get transferNumber;
  int get fromStoreId;
  int get toStoreId;
  String get status;
  DateTime get transferDate;
  DateTime? get expectedArrivalDate;
  DateTime? get shippedAt;
  DateTime? get receivedAt;
  String? get note;
  String? get createdBy;
  String? get approvedBy;
  String? get shippedBy;
  String? get receivedBy;
  DateTime get createdAt;
  DateTime get updatedAt;
  List<StockTransferItemModel> get items;

  /// Create a copy of StockTransferModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockTransferModelCopyWith<StockTransferModel> get copyWith =>
      _$StockTransferModelCopyWithImpl<StockTransferModel>(
          this as StockTransferModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockTransferModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transferNumber, transferNumber) ||
                other.transferNumber == transferNumber) &&
            (identical(other.fromStoreId, fromStoreId) ||
                other.fromStoreId == fromStoreId) &&
            (identical(other.toStoreId, toStoreId) ||
                other.toStoreId == toStoreId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.transferDate, transferDate) ||
                other.transferDate == transferDate) &&
            (identical(other.expectedArrivalDate, expectedArrivalDate) ||
                other.expectedArrivalDate == expectedArrivalDate) &&
            (identical(other.shippedAt, shippedAt) ||
                other.shippedAt == shippedAt) &&
            (identical(other.receivedAt, receivedAt) ||
                other.receivedAt == receivedAt) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.approvedBy, approvedBy) ||
                other.approvedBy == approvedBy) &&
            (identical(other.shippedBy, shippedBy) ||
                other.shippedBy == shippedBy) &&
            (identical(other.receivedBy, receivedBy) ||
                other.receivedBy == receivedBy) &&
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
      transferNumber,
      fromStoreId,
      toStoreId,
      status,
      transferDate,
      expectedArrivalDate,
      shippedAt,
      receivedAt,
      note,
      createdBy,
      approvedBy,
      shippedBy,
      receivedBy,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(items));

  @override
  String toString() {
    return 'StockTransferModel(id: $id, transferNumber: $transferNumber, fromStoreId: $fromStoreId, toStoreId: $toStoreId, status: $status, transferDate: $transferDate, expectedArrivalDate: $expectedArrivalDate, shippedAt: $shippedAt, receivedAt: $receivedAt, note: $note, createdBy: $createdBy, approvedBy: $approvedBy, shippedBy: $shippedBy, receivedBy: $receivedBy, createdAt: $createdAt, updatedAt: $updatedAt, items: $items)';
  }
}

/// @nodoc
abstract mixin class $StockTransferModelCopyWith<$Res> {
  factory $StockTransferModelCopyWith(
          StockTransferModel value, $Res Function(StockTransferModel) _then) =
      _$StockTransferModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String transferNumber,
      int fromStoreId,
      int toStoreId,
      String status,
      DateTime transferDate,
      DateTime? expectedArrivalDate,
      DateTime? shippedAt,
      DateTime? receivedAt,
      String? note,
      String? createdBy,
      String? approvedBy,
      String? shippedBy,
      String? receivedBy,
      DateTime createdAt,
      DateTime updatedAt,
      List<StockTransferItemModel> items});
}

/// @nodoc
class _$StockTransferModelCopyWithImpl<$Res>
    implements $StockTransferModelCopyWith<$Res> {
  _$StockTransferModelCopyWithImpl(this._self, this._then);

  final StockTransferModel _self;
  final $Res Function(StockTransferModel) _then;

  /// Create a copy of StockTransferModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transferNumber = null,
    Object? fromStoreId = null,
    Object? toStoreId = null,
    Object? status = null,
    Object? transferDate = null,
    Object? expectedArrivalDate = freezed,
    Object? shippedAt = freezed,
    Object? receivedAt = freezed,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? approvedBy = freezed,
    Object? shippedBy = freezed,
    Object? receivedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? items = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      transferNumber: null == transferNumber
          ? _self.transferNumber
          : transferNumber // ignore: cast_nullable_to_non_nullable
              as String,
      fromStoreId: null == fromStoreId
          ? _self.fromStoreId
          : fromStoreId // ignore: cast_nullable_to_non_nullable
              as int,
      toStoreId: null == toStoreId
          ? _self.toStoreId
          : toStoreId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      transferDate: null == transferDate
          ? _self.transferDate
          : transferDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expectedArrivalDate: freezed == expectedArrivalDate
          ? _self.expectedArrivalDate
          : expectedArrivalDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      shippedAt: freezed == shippedAt
          ? _self.shippedAt
          : shippedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      receivedAt: freezed == receivedAt
          ? _self.receivedAt
          : receivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      approvedBy: freezed == approvedBy
          ? _self.approvedBy
          : approvedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      shippedBy: freezed == shippedBy
          ? _self.shippedBy
          : shippedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      receivedBy: freezed == receivedBy
          ? _self.receivedBy
          : receivedBy // ignore: cast_nullable_to_non_nullable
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
              as List<StockTransferItemModel>,
    ));
  }
}

/// Adds pattern-matching-related methods to [StockTransferModel].
extension StockTransferModelPatterns on StockTransferModel {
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
    TResult Function(_StockTransferModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockTransferModel() when $default != null:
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
    TResult Function(_StockTransferModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockTransferModel():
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
    TResult? Function(_StockTransferModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockTransferModel() when $default != null:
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
            String transferNumber,
            int fromStoreId,
            int toStoreId,
            String status,
            DateTime transferDate,
            DateTime? expectedArrivalDate,
            DateTime? shippedAt,
            DateTime? receivedAt,
            String? note,
            String? createdBy,
            String? approvedBy,
            String? shippedBy,
            String? receivedBy,
            DateTime createdAt,
            DateTime updatedAt,
            List<StockTransferItemModel> items)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockTransferModel() when $default != null:
        return $default(
            _that.id,
            _that.transferNumber,
            _that.fromStoreId,
            _that.toStoreId,
            _that.status,
            _that.transferDate,
            _that.expectedArrivalDate,
            _that.shippedAt,
            _that.receivedAt,
            _that.note,
            _that.createdBy,
            _that.approvedBy,
            _that.shippedBy,
            _that.receivedBy,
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
            String transferNumber,
            int fromStoreId,
            int toStoreId,
            String status,
            DateTime transferDate,
            DateTime? expectedArrivalDate,
            DateTime? shippedAt,
            DateTime? receivedAt,
            String? note,
            String? createdBy,
            String? approvedBy,
            String? shippedBy,
            String? receivedBy,
            DateTime createdAt,
            DateTime updatedAt,
            List<StockTransferItemModel> items)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockTransferModel():
        return $default(
            _that.id,
            _that.transferNumber,
            _that.fromStoreId,
            _that.toStoreId,
            _that.status,
            _that.transferDate,
            _that.expectedArrivalDate,
            _that.shippedAt,
            _that.receivedAt,
            _that.note,
            _that.createdBy,
            _that.approvedBy,
            _that.shippedBy,
            _that.receivedBy,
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
            String transferNumber,
            int fromStoreId,
            int toStoreId,
            String status,
            DateTime transferDate,
            DateTime? expectedArrivalDate,
            DateTime? shippedAt,
            DateTime? receivedAt,
            String? note,
            String? createdBy,
            String? approvedBy,
            String? shippedBy,
            String? receivedBy,
            DateTime createdAt,
            DateTime updatedAt,
            List<StockTransferItemModel> items)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockTransferModel() when $default != null:
        return $default(
            _that.id,
            _that.transferNumber,
            _that.fromStoreId,
            _that.toStoreId,
            _that.status,
            _that.transferDate,
            _that.expectedArrivalDate,
            _that.shippedAt,
            _that.receivedAt,
            _that.note,
            _that.createdBy,
            _that.approvedBy,
            _that.shippedBy,
            _that.receivedBy,
            _that.createdAt,
            _that.updatedAt,
            _that.items);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StockTransferModel implements StockTransferModel {
  const _StockTransferModel(
      {required this.id,
      required this.transferNumber,
      required this.fromStoreId,
      required this.toStoreId,
      required this.status,
      required this.transferDate,
      this.expectedArrivalDate,
      this.shippedAt,
      this.receivedAt,
      this.note,
      this.createdBy,
      this.approvedBy,
      this.shippedBy,
      this.receivedBy,
      required this.createdAt,
      required this.updatedAt,
      final List<StockTransferItemModel> items = const []})
      : _items = items;

  @override
  final int id;
  @override
  final String transferNumber;
  @override
  final int fromStoreId;
  @override
  final int toStoreId;
  @override
  final String status;
  @override
  final DateTime transferDate;
  @override
  final DateTime? expectedArrivalDate;
  @override
  final DateTime? shippedAt;
  @override
  final DateTime? receivedAt;
  @override
  final String? note;
  @override
  final String? createdBy;
  @override
  final String? approvedBy;
  @override
  final String? shippedBy;
  @override
  final String? receivedBy;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  final List<StockTransferItemModel> _items;
  @override
  @JsonKey()
  List<StockTransferItemModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of StockTransferModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockTransferModelCopyWith<_StockTransferModel> get copyWith =>
      __$StockTransferModelCopyWithImpl<_StockTransferModel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockTransferModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transferNumber, transferNumber) ||
                other.transferNumber == transferNumber) &&
            (identical(other.fromStoreId, fromStoreId) ||
                other.fromStoreId == fromStoreId) &&
            (identical(other.toStoreId, toStoreId) ||
                other.toStoreId == toStoreId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.transferDate, transferDate) ||
                other.transferDate == transferDate) &&
            (identical(other.expectedArrivalDate, expectedArrivalDate) ||
                other.expectedArrivalDate == expectedArrivalDate) &&
            (identical(other.shippedAt, shippedAt) ||
                other.shippedAt == shippedAt) &&
            (identical(other.receivedAt, receivedAt) ||
                other.receivedAt == receivedAt) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.approvedBy, approvedBy) ||
                other.approvedBy == approvedBy) &&
            (identical(other.shippedBy, shippedBy) ||
                other.shippedBy == shippedBy) &&
            (identical(other.receivedBy, receivedBy) ||
                other.receivedBy == receivedBy) &&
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
      transferNumber,
      fromStoreId,
      toStoreId,
      status,
      transferDate,
      expectedArrivalDate,
      shippedAt,
      receivedAt,
      note,
      createdBy,
      approvedBy,
      shippedBy,
      receivedBy,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'StockTransferModel(id: $id, transferNumber: $transferNumber, fromStoreId: $fromStoreId, toStoreId: $toStoreId, status: $status, transferDate: $transferDate, expectedArrivalDate: $expectedArrivalDate, shippedAt: $shippedAt, receivedAt: $receivedAt, note: $note, createdBy: $createdBy, approvedBy: $approvedBy, shippedBy: $shippedBy, receivedBy: $receivedBy, createdAt: $createdAt, updatedAt: $updatedAt, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$StockTransferModelCopyWith<$Res>
    implements $StockTransferModelCopyWith<$Res> {
  factory _$StockTransferModelCopyWith(
          _StockTransferModel value, $Res Function(_StockTransferModel) _then) =
      __$StockTransferModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String transferNumber,
      int fromStoreId,
      int toStoreId,
      String status,
      DateTime transferDate,
      DateTime? expectedArrivalDate,
      DateTime? shippedAt,
      DateTime? receivedAt,
      String? note,
      String? createdBy,
      String? approvedBy,
      String? shippedBy,
      String? receivedBy,
      DateTime createdAt,
      DateTime updatedAt,
      List<StockTransferItemModel> items});
}

/// @nodoc
class __$StockTransferModelCopyWithImpl<$Res>
    implements _$StockTransferModelCopyWith<$Res> {
  __$StockTransferModelCopyWithImpl(this._self, this._then);

  final _StockTransferModel _self;
  final $Res Function(_StockTransferModel) _then;

  /// Create a copy of StockTransferModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? transferNumber = null,
    Object? fromStoreId = null,
    Object? toStoreId = null,
    Object? status = null,
    Object? transferDate = null,
    Object? expectedArrivalDate = freezed,
    Object? shippedAt = freezed,
    Object? receivedAt = freezed,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? approvedBy = freezed,
    Object? shippedBy = freezed,
    Object? receivedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? items = null,
  }) {
    return _then(_StockTransferModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      transferNumber: null == transferNumber
          ? _self.transferNumber
          : transferNumber // ignore: cast_nullable_to_non_nullable
              as String,
      fromStoreId: null == fromStoreId
          ? _self.fromStoreId
          : fromStoreId // ignore: cast_nullable_to_non_nullable
              as int,
      toStoreId: null == toStoreId
          ? _self.toStoreId
          : toStoreId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      transferDate: null == transferDate
          ? _self.transferDate
          : transferDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expectedArrivalDate: freezed == expectedArrivalDate
          ? _self.expectedArrivalDate
          : expectedArrivalDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      shippedAt: freezed == shippedAt
          ? _self.shippedAt
          : shippedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      receivedAt: freezed == receivedAt
          ? _self.receivedAt
          : receivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      approvedBy: freezed == approvedBy
          ? _self.approvedBy
          : approvedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      shippedBy: freezed == shippedBy
          ? _self.shippedBy
          : shippedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      receivedBy: freezed == receivedBy
          ? _self.receivedBy
          : receivedBy // ignore: cast_nullable_to_non_nullable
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
              as List<StockTransferItemModel>,
    ));
  }
}

// dart format on
