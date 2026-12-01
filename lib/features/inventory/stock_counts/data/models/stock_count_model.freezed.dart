// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_count_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockCountModel {
  int get id;
  String get countNumber;
  int get storeId;
  String get status;
  DateTime get countDate;
  DateTime? get startedAt;
  DateTime? get completedAt;
  DateTime? get approvedAt;
  DateTime? get appliedAt;
  bool get isBlindCount;
  bool get freezeStock;
  String? get note;
  String? get createdBy;
  String? get countedBy;
  String? get approvedBy;
  String? get appliedBy;
  DateTime get createdAt;
  DateTime get updatedAt;
  List<StockCountItemModel> get items;

  /// Create a copy of StockCountModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockCountModelCopyWith<StockCountModel> get copyWith =>
      _$StockCountModelCopyWithImpl<StockCountModel>(
          this as StockCountModel, _$identity);

  /// Serializes this StockCountModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockCountModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.countNumber, countNumber) ||
                other.countNumber == countNumber) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.countDate, countDate) ||
                other.countDate == countDate) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.approvedAt, approvedAt) ||
                other.approvedAt == approvedAt) &&
            (identical(other.appliedAt, appliedAt) ||
                other.appliedAt == appliedAt) &&
            (identical(other.isBlindCount, isBlindCount) ||
                other.isBlindCount == isBlindCount) &&
            (identical(other.freezeStock, freezeStock) ||
                other.freezeStock == freezeStock) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.countedBy, countedBy) ||
                other.countedBy == countedBy) &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        countNumber,
        storeId,
        status,
        countDate,
        startedAt,
        completedAt,
        approvedAt,
        appliedAt,
        isBlindCount,
        freezeStock,
        note,
        createdBy,
        countedBy,
        approvedBy,
        appliedBy,
        createdAt,
        updatedAt,
        const DeepCollectionEquality().hash(items)
      ]);

  @override
  String toString() {
    return 'StockCountModel(id: $id, countNumber: $countNumber, storeId: $storeId, status: $status, countDate: $countDate, startedAt: $startedAt, completedAt: $completedAt, approvedAt: $approvedAt, appliedAt: $appliedAt, isBlindCount: $isBlindCount, freezeStock: $freezeStock, note: $note, createdBy: $createdBy, countedBy: $countedBy, approvedBy: $approvedBy, appliedBy: $appliedBy, createdAt: $createdAt, updatedAt: $updatedAt, items: $items)';
  }
}

/// @nodoc
abstract mixin class $StockCountModelCopyWith<$Res> {
  factory $StockCountModelCopyWith(
          StockCountModel value, $Res Function(StockCountModel) _then) =
      _$StockCountModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String countNumber,
      int storeId,
      String status,
      DateTime countDate,
      DateTime? startedAt,
      DateTime? completedAt,
      DateTime? approvedAt,
      DateTime? appliedAt,
      bool isBlindCount,
      bool freezeStock,
      String? note,
      String? createdBy,
      String? countedBy,
      String? approvedBy,
      String? appliedBy,
      DateTime createdAt,
      DateTime updatedAt,
      List<StockCountItemModel> items});
}

/// @nodoc
class _$StockCountModelCopyWithImpl<$Res>
    implements $StockCountModelCopyWith<$Res> {
  _$StockCountModelCopyWithImpl(this._self, this._then);

  final StockCountModel _self;
  final $Res Function(StockCountModel) _then;

  /// Create a copy of StockCountModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? countNumber = null,
    Object? storeId = null,
    Object? status = null,
    Object? countDate = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? approvedAt = freezed,
    Object? appliedAt = freezed,
    Object? isBlindCount = null,
    Object? freezeStock = null,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? countedBy = freezed,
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
      countNumber: null == countNumber
          ? _self.countNumber
          : countNumber // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      countDate: null == countDate
          ? _self.countDate
          : countDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      startedAt: freezed == startedAt
          ? _self.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      approvedAt: freezed == approvedAt
          ? _self.approvedAt
          : approvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      appliedAt: freezed == appliedAt
          ? _self.appliedAt
          : appliedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isBlindCount: null == isBlindCount
          ? _self.isBlindCount
          : isBlindCount // ignore: cast_nullable_to_non_nullable
              as bool,
      freezeStock: null == freezeStock
          ? _self.freezeStock
          : freezeStock // ignore: cast_nullable_to_non_nullable
              as bool,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      countedBy: freezed == countedBy
          ? _self.countedBy
          : countedBy // ignore: cast_nullable_to_non_nullable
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
              as List<StockCountItemModel>,
    ));
  }
}

/// Adds pattern-matching-related methods to [StockCountModel].
extension StockCountModelPatterns on StockCountModel {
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
    TResult Function(_StockCountModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockCountModel() when $default != null:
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
    TResult Function(_StockCountModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountModel():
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
    TResult? Function(_StockCountModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountModel() when $default != null:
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
            String countNumber,
            int storeId,
            String status,
            DateTime countDate,
            DateTime? startedAt,
            DateTime? completedAt,
            DateTime? approvedAt,
            DateTime? appliedAt,
            bool isBlindCount,
            bool freezeStock,
            String? note,
            String? createdBy,
            String? countedBy,
            String? approvedBy,
            String? appliedBy,
            DateTime createdAt,
            DateTime updatedAt,
            List<StockCountItemModel> items)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockCountModel() when $default != null:
        return $default(
            _that.id,
            _that.countNumber,
            _that.storeId,
            _that.status,
            _that.countDate,
            _that.startedAt,
            _that.completedAt,
            _that.approvedAt,
            _that.appliedAt,
            _that.isBlindCount,
            _that.freezeStock,
            _that.note,
            _that.createdBy,
            _that.countedBy,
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
            String countNumber,
            int storeId,
            String status,
            DateTime countDate,
            DateTime? startedAt,
            DateTime? completedAt,
            DateTime? approvedAt,
            DateTime? appliedAt,
            bool isBlindCount,
            bool freezeStock,
            String? note,
            String? createdBy,
            String? countedBy,
            String? approvedBy,
            String? appliedBy,
            DateTime createdAt,
            DateTime updatedAt,
            List<StockCountItemModel> items)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountModel():
        return $default(
            _that.id,
            _that.countNumber,
            _that.storeId,
            _that.status,
            _that.countDate,
            _that.startedAt,
            _that.completedAt,
            _that.approvedAt,
            _that.appliedAt,
            _that.isBlindCount,
            _that.freezeStock,
            _that.note,
            _that.createdBy,
            _that.countedBy,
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
            String countNumber,
            int storeId,
            String status,
            DateTime countDate,
            DateTime? startedAt,
            DateTime? completedAt,
            DateTime? approvedAt,
            DateTime? appliedAt,
            bool isBlindCount,
            bool freezeStock,
            String? note,
            String? createdBy,
            String? countedBy,
            String? approvedBy,
            String? appliedBy,
            DateTime createdAt,
            DateTime updatedAt,
            List<StockCountItemModel> items)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountModel() when $default != null:
        return $default(
            _that.id,
            _that.countNumber,
            _that.storeId,
            _that.status,
            _that.countDate,
            _that.startedAt,
            _that.completedAt,
            _that.approvedAt,
            _that.appliedAt,
            _that.isBlindCount,
            _that.freezeStock,
            _that.note,
            _that.createdBy,
            _that.countedBy,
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
@JsonSerializable()
class _StockCountModel implements StockCountModel {
  const _StockCountModel(
      {required this.id,
      required this.countNumber,
      required this.storeId,
      this.status = 'draft',
      required this.countDate,
      this.startedAt,
      this.completedAt,
      this.approvedAt,
      this.appliedAt,
      this.isBlindCount = false,
      this.freezeStock = false,
      this.note,
      this.createdBy,
      this.countedBy,
      this.approvedBy,
      this.appliedBy,
      required this.createdAt,
      required this.updatedAt,
      final List<StockCountItemModel> items = const []})
      : _items = items;
  factory _StockCountModel.fromJson(Map<String, dynamic> json) =>
      _$StockCountModelFromJson(json);

  @override
  final int id;
  @override
  final String countNumber;
  @override
  final int storeId;
  @override
  @JsonKey()
  final String status;
  @override
  final DateTime countDate;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  @override
  final DateTime? approvedAt;
  @override
  final DateTime? appliedAt;
  @override
  @JsonKey()
  final bool isBlindCount;
  @override
  @JsonKey()
  final bool freezeStock;
  @override
  final String? note;
  @override
  final String? createdBy;
  @override
  final String? countedBy;
  @override
  final String? approvedBy;
  @override
  final String? appliedBy;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  final List<StockCountItemModel> _items;
  @override
  @JsonKey()
  List<StockCountItemModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of StockCountModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockCountModelCopyWith<_StockCountModel> get copyWith =>
      __$StockCountModelCopyWithImpl<_StockCountModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StockCountModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockCountModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.countNumber, countNumber) ||
                other.countNumber == countNumber) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.countDate, countDate) ||
                other.countDate == countDate) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.approvedAt, approvedAt) ||
                other.approvedAt == approvedAt) &&
            (identical(other.appliedAt, appliedAt) ||
                other.appliedAt == appliedAt) &&
            (identical(other.isBlindCount, isBlindCount) ||
                other.isBlindCount == isBlindCount) &&
            (identical(other.freezeStock, freezeStock) ||
                other.freezeStock == freezeStock) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.countedBy, countedBy) ||
                other.countedBy == countedBy) &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        countNumber,
        storeId,
        status,
        countDate,
        startedAt,
        completedAt,
        approvedAt,
        appliedAt,
        isBlindCount,
        freezeStock,
        note,
        createdBy,
        countedBy,
        approvedBy,
        appliedBy,
        createdAt,
        updatedAt,
        const DeepCollectionEquality().hash(_items)
      ]);

  @override
  String toString() {
    return 'StockCountModel(id: $id, countNumber: $countNumber, storeId: $storeId, status: $status, countDate: $countDate, startedAt: $startedAt, completedAt: $completedAt, approvedAt: $approvedAt, appliedAt: $appliedAt, isBlindCount: $isBlindCount, freezeStock: $freezeStock, note: $note, createdBy: $createdBy, countedBy: $countedBy, approvedBy: $approvedBy, appliedBy: $appliedBy, createdAt: $createdAt, updatedAt: $updatedAt, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$StockCountModelCopyWith<$Res>
    implements $StockCountModelCopyWith<$Res> {
  factory _$StockCountModelCopyWith(
          _StockCountModel value, $Res Function(_StockCountModel) _then) =
      __$StockCountModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String countNumber,
      int storeId,
      String status,
      DateTime countDate,
      DateTime? startedAt,
      DateTime? completedAt,
      DateTime? approvedAt,
      DateTime? appliedAt,
      bool isBlindCount,
      bool freezeStock,
      String? note,
      String? createdBy,
      String? countedBy,
      String? approvedBy,
      String? appliedBy,
      DateTime createdAt,
      DateTime updatedAt,
      List<StockCountItemModel> items});
}

/// @nodoc
class __$StockCountModelCopyWithImpl<$Res>
    implements _$StockCountModelCopyWith<$Res> {
  __$StockCountModelCopyWithImpl(this._self, this._then);

  final _StockCountModel _self;
  final $Res Function(_StockCountModel) _then;

  /// Create a copy of StockCountModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? countNumber = null,
    Object? storeId = null,
    Object? status = null,
    Object? countDate = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? approvedAt = freezed,
    Object? appliedAt = freezed,
    Object? isBlindCount = null,
    Object? freezeStock = null,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? countedBy = freezed,
    Object? approvedBy = freezed,
    Object? appliedBy = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? items = null,
  }) {
    return _then(_StockCountModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      countNumber: null == countNumber
          ? _self.countNumber
          : countNumber // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      countDate: null == countDate
          ? _self.countDate
          : countDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      startedAt: freezed == startedAt
          ? _self.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      approvedAt: freezed == approvedAt
          ? _self.approvedAt
          : approvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      appliedAt: freezed == appliedAt
          ? _self.appliedAt
          : appliedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isBlindCount: null == isBlindCount
          ? _self.isBlindCount
          : isBlindCount // ignore: cast_nullable_to_non_nullable
              as bool,
      freezeStock: null == freezeStock
          ? _self.freezeStock
          : freezeStock // ignore: cast_nullable_to_non_nullable
              as bool,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      countedBy: freezed == countedBy
          ? _self.countedBy
          : countedBy // ignore: cast_nullable_to_non_nullable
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
              as List<StockCountItemModel>,
    ));
  }
}

// dart format on
