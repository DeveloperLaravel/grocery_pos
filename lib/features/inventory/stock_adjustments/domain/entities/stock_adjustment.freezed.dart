// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_adjustment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockAdjustment {
  int get id;
  String get adjustmentNumber;
  int get storeId;
  String get adjustmentType;
  String get status;
  String get reasonType;
  DateTime get adjustmentDate;
  DateTime? get approvedAt;
  DateTime? get appliedAt;
  String? get note;
  String? get createdBy;
  String? get approvedBy;
  String? get appliedBy;
  DateTime get createdAt;
  DateTime get updatedAt;
  List<StockAdjustmentItem> get items;

  /// Create a copy of StockAdjustment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockAdjustmentCopyWith<StockAdjustment> get copyWith =>
      _$StockAdjustmentCopyWithImpl<StockAdjustment>(
          this as StockAdjustment, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockAdjustment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.adjustmentNumber, adjustmentNumber) ||
                other.adjustmentNumber == adjustmentNumber) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.adjustmentType, adjustmentType) ||
                other.adjustmentType == adjustmentType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.reasonType, reasonType) ||
                other.reasonType == reasonType) &&
            (identical(other.adjustmentDate, adjustmentDate) ||
                other.adjustmentDate == adjustmentDate) &&
            (identical(other.approvedAt, approvedAt) ||
                other.approvedAt == approvedAt) &&
            (identical(other.appliedAt, appliedAt) ||
                other.appliedAt == appliedAt) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.approvedBy, approvedBy) ||
                other.approvedBy == approvedBy) &&
            (identical(other.appliedBy, appliedBy) ||
                other.appliedBy == appliedBy) &&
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
      adjustmentNumber,
      storeId,
      adjustmentType,
      status,
      reasonType,
      adjustmentDate,
      approvedAt,
      appliedAt,
      note,
      createdBy,
      approvedBy,
      appliedBy,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(items));

  @override
  String toString() {
    return 'StockAdjustment(id: $id, adjustmentNumber: $adjustmentNumber, storeId: $storeId, adjustmentType: $adjustmentType, status: $status, reasonType: $reasonType, adjustmentDate: $adjustmentDate, approvedAt: $approvedAt, appliedAt: $appliedAt, note: $note, createdBy: $createdBy, approvedBy: $approvedBy, appliedBy: $appliedBy, createdAt: $createdAt, updatedAt: $updatedAt, items: $items)';
  }
}

/// @nodoc
abstract mixin class $StockAdjustmentCopyWith<$Res> {
  factory $StockAdjustmentCopyWith(
          StockAdjustment value, $Res Function(StockAdjustment) _then) =
      _$StockAdjustmentCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String adjustmentNumber,
      int storeId,
      String adjustmentType,
      String status,
      String reasonType,
      DateTime adjustmentDate,
      DateTime? approvedAt,
      DateTime? appliedAt,
      String? note,
      String? createdBy,
      String? approvedBy,
      String? appliedBy,
      DateTime createdAt,
      DateTime updatedAt,
      List<StockAdjustmentItem> items});
}

/// @nodoc
class _$StockAdjustmentCopyWithImpl<$Res>
    implements $StockAdjustmentCopyWith<$Res> {
  _$StockAdjustmentCopyWithImpl(this._self, this._then);

  final StockAdjustment _self;
  final $Res Function(StockAdjustment) _then;

  /// Create a copy of StockAdjustment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? adjustmentNumber = null,
    Object? storeId = null,
    Object? adjustmentType = null,
    Object? status = null,
    Object? reasonType = null,
    Object? adjustmentDate = null,
    Object? approvedAt = freezed,
    Object? appliedAt = freezed,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? approvedBy = freezed,
    Object? appliedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? items = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      adjustmentNumber: null == adjustmentNumber
          ? _self.adjustmentNumber
          : adjustmentNumber // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      adjustmentType: null == adjustmentType
          ? _self.adjustmentType
          : adjustmentType // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      reasonType: null == reasonType
          ? _self.reasonType
          : reasonType // ignore: cast_nullable_to_non_nullable
              as String,
      adjustmentDate: null == adjustmentDate
          ? _self.adjustmentDate
          : adjustmentDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      approvedAt: freezed == approvedAt
          ? _self.approvedAt
          : approvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      appliedAt: freezed == appliedAt
          ? _self.appliedAt
          : appliedAt // ignore: cast_nullable_to_non_nullable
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
      appliedBy: freezed == appliedBy
          ? _self.appliedBy
          : appliedBy // ignore: cast_nullable_to_non_nullable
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
              as List<StockAdjustmentItem>,
    ));
  }
}

/// Adds pattern-matching-related methods to [StockAdjustment].
extension StockAdjustmentPatterns on StockAdjustment {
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
    TResult Function(_StockAdjustment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockAdjustment() when $default != null:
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
    TResult Function(_StockAdjustment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustment():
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
    TResult? Function(_StockAdjustment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustment() when $default != null:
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
            String adjustmentNumber,
            int storeId,
            String adjustmentType,
            String status,
            String reasonType,
            DateTime adjustmentDate,
            DateTime? approvedAt,
            DateTime? appliedAt,
            String? note,
            String? createdBy,
            String? approvedBy,
            String? appliedBy,
            DateTime createdAt,
            DateTime updatedAt,
            List<StockAdjustmentItem> items)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockAdjustment() when $default != null:
        return $default(
            _that.id,
            _that.adjustmentNumber,
            _that.storeId,
            _that.adjustmentType,
            _that.status,
            _that.reasonType,
            _that.adjustmentDate,
            _that.approvedAt,
            _that.appliedAt,
            _that.note,
            _that.createdBy,
            _that.approvedBy,
            _that.appliedBy,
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
            String adjustmentNumber,
            int storeId,
            String adjustmentType,
            String status,
            String reasonType,
            DateTime adjustmentDate,
            DateTime? approvedAt,
            DateTime? appliedAt,
            String? note,
            String? createdBy,
            String? approvedBy,
            String? appliedBy,
            DateTime createdAt,
            DateTime updatedAt,
            List<StockAdjustmentItem> items)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustment():
        return $default(
            _that.id,
            _that.adjustmentNumber,
            _that.storeId,
            _that.adjustmentType,
            _that.status,
            _that.reasonType,
            _that.adjustmentDate,
            _that.approvedAt,
            _that.appliedAt,
            _that.note,
            _that.createdBy,
            _that.approvedBy,
            _that.appliedBy,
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
            String adjustmentNumber,
            int storeId,
            String adjustmentType,
            String status,
            String reasonType,
            DateTime adjustmentDate,
            DateTime? approvedAt,
            DateTime? appliedAt,
            String? note,
            String? createdBy,
            String? approvedBy,
            String? appliedBy,
            DateTime createdAt,
            DateTime updatedAt,
            List<StockAdjustmentItem> items)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockAdjustment() when $default != null:
        return $default(
            _that.id,
            _that.adjustmentNumber,
            _that.storeId,
            _that.adjustmentType,
            _that.status,
            _that.reasonType,
            _that.adjustmentDate,
            _that.approvedAt,
            _that.appliedAt,
            _that.note,
            _that.createdBy,
            _that.approvedBy,
            _that.appliedBy,
            _that.createdAt,
            _that.updatedAt,
            _that.items);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StockAdjustment implements StockAdjustment {
  const _StockAdjustment(
      {required this.id,
      required this.adjustmentNumber,
      required this.storeId,
      required this.adjustmentType,
      required this.status,
      required this.reasonType,
      required this.adjustmentDate,
      this.approvedAt,
      this.appliedAt,
      this.note,
      this.createdBy,
      this.approvedBy,
      this.appliedBy,
      required this.createdAt,
      required this.updatedAt,
      final List<StockAdjustmentItem> items = const []})
      : _items = items;

  @override
  final int id;
  @override
  final String adjustmentNumber;
  @override
  final int storeId;
  @override
  final String adjustmentType;
  @override
  final String status;
  @override
  final String reasonType;
  @override
  final DateTime adjustmentDate;
  @override
  final DateTime? approvedAt;
  @override
  final DateTime? appliedAt;
  @override
  final String? note;
  @override
  final String? createdBy;
  @override
  final String? approvedBy;
  @override
  final String? appliedBy;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  final List<StockAdjustmentItem> _items;
  @override
  @JsonKey()
  List<StockAdjustmentItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of StockAdjustment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockAdjustmentCopyWith<_StockAdjustment> get copyWith =>
      __$StockAdjustmentCopyWithImpl<_StockAdjustment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockAdjustment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.adjustmentNumber, adjustmentNumber) ||
                other.adjustmentNumber == adjustmentNumber) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.adjustmentType, adjustmentType) ||
                other.adjustmentType == adjustmentType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.reasonType, reasonType) ||
                other.reasonType == reasonType) &&
            (identical(other.adjustmentDate, adjustmentDate) ||
                other.adjustmentDate == adjustmentDate) &&
            (identical(other.approvedAt, approvedAt) ||
                other.approvedAt == approvedAt) &&
            (identical(other.appliedAt, appliedAt) ||
                other.appliedAt == appliedAt) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.approvedBy, approvedBy) ||
                other.approvedBy == approvedBy) &&
            (identical(other.appliedBy, appliedBy) ||
                other.appliedBy == appliedBy) &&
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
      adjustmentNumber,
      storeId,
      adjustmentType,
      status,
      reasonType,
      adjustmentDate,
      approvedAt,
      appliedAt,
      note,
      createdBy,
      approvedBy,
      appliedBy,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'StockAdjustment(id: $id, adjustmentNumber: $adjustmentNumber, storeId: $storeId, adjustmentType: $adjustmentType, status: $status, reasonType: $reasonType, adjustmentDate: $adjustmentDate, approvedAt: $approvedAt, appliedAt: $appliedAt, note: $note, createdBy: $createdBy, approvedBy: $approvedBy, appliedBy: $appliedBy, createdAt: $createdAt, updatedAt: $updatedAt, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$StockAdjustmentCopyWith<$Res>
    implements $StockAdjustmentCopyWith<$Res> {
  factory _$StockAdjustmentCopyWith(
          _StockAdjustment value, $Res Function(_StockAdjustment) _then) =
      __$StockAdjustmentCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String adjustmentNumber,
      int storeId,
      String adjustmentType,
      String status,
      String reasonType,
      DateTime adjustmentDate,
      DateTime? approvedAt,
      DateTime? appliedAt,
      String? note,
      String? createdBy,
      String? approvedBy,
      String? appliedBy,
      DateTime createdAt,
      DateTime updatedAt,
      List<StockAdjustmentItem> items});
}

/// @nodoc
class __$StockAdjustmentCopyWithImpl<$Res>
    implements _$StockAdjustmentCopyWith<$Res> {
  __$StockAdjustmentCopyWithImpl(this._self, this._then);

  final _StockAdjustment _self;
  final $Res Function(_StockAdjustment) _then;

  /// Create a copy of StockAdjustment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? adjustmentNumber = null,
    Object? storeId = null,
    Object? adjustmentType = null,
    Object? status = null,
    Object? reasonType = null,
    Object? adjustmentDate = null,
    Object? approvedAt = freezed,
    Object? appliedAt = freezed,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? approvedBy = freezed,
    Object? appliedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? items = null,
  }) {
    return _then(_StockAdjustment(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      adjustmentNumber: null == adjustmentNumber
          ? _self.adjustmentNumber
          : adjustmentNumber // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      adjustmentType: null == adjustmentType
          ? _self.adjustmentType
          : adjustmentType // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      reasonType: null == reasonType
          ? _self.reasonType
          : reasonType // ignore: cast_nullable_to_non_nullable
              as String,
      adjustmentDate: null == adjustmentDate
          ? _self.adjustmentDate
          : adjustmentDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      approvedAt: freezed == approvedAt
          ? _self.approvedAt
          : approvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      appliedAt: freezed == appliedAt
          ? _self.appliedAt
          : appliedAt // ignore: cast_nullable_to_non_nullable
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
      appliedBy: freezed == appliedBy
          ? _self.appliedBy
          : appliedBy // ignore: cast_nullable_to_non_nullable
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
              as List<StockAdjustmentItem>,
    ));
  }
}

// dart format on
