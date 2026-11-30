// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_movement_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockMovementModel {
  int get id;
  int get storeId;
  int get productId;
  int? get productUnitId;
  String? get movementNumber;
  String get movementType;
  String? get referenceType;
  int? get referenceId;
  double get enteredQuantity;
  double get conversionFactor;
  double get quantity;
  String get unitName;
  double get previousQuantity;
  double get newQuantity;
  double get unitCost;
  double get totalCost;
  String? get note;
  int? get createdBy;
  DateTime get movementDate;
  DateTime get createdAt;

  /// Create a copy of StockMovementModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockMovementModelCopyWith<StockMovementModel> get copyWith =>
      _$StockMovementModelCopyWithImpl<StockMovementModel>(
          this as StockMovementModel, _$identity);

  /// Serializes this StockMovementModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockMovementModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.movementNumber, movementNumber) ||
                other.movementNumber == movementNumber) &&
            (identical(other.movementType, movementType) ||
                other.movementType == movementType) &&
            (identical(other.referenceType, referenceType) ||
                other.referenceType == referenceType) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId) &&
            (identical(other.enteredQuantity, enteredQuantity) ||
                other.enteredQuantity == enteredQuantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.previousQuantity, previousQuantity) ||
                other.previousQuantity == previousQuantity) &&
            (identical(other.newQuantity, newQuantity) ||
                other.newQuantity == newQuantity) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.movementDate, movementDate) ||
                other.movementDate == movementDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        storeId,
        productId,
        productUnitId,
        movementNumber,
        movementType,
        referenceType,
        referenceId,
        enteredQuantity,
        conversionFactor,
        quantity,
        unitName,
        previousQuantity,
        newQuantity,
        unitCost,
        totalCost,
        note,
        createdBy,
        movementDate,
        createdAt
      ]);

  @override
  String toString() {
    return 'StockMovementModel(id: $id, storeId: $storeId, productId: $productId, productUnitId: $productUnitId, movementNumber: $movementNumber, movementType: $movementType, referenceType: $referenceType, referenceId: $referenceId, enteredQuantity: $enteredQuantity, conversionFactor: $conversionFactor, quantity: $quantity, unitName: $unitName, previousQuantity: $previousQuantity, newQuantity: $newQuantity, unitCost: $unitCost, totalCost: $totalCost, note: $note, createdBy: $createdBy, movementDate: $movementDate, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $StockMovementModelCopyWith<$Res> {
  factory $StockMovementModelCopyWith(
          StockMovementModel value, $Res Function(StockMovementModel) _then) =
      _$StockMovementModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int storeId,
      int productId,
      int? productUnitId,
      String? movementNumber,
      String movementType,
      String? referenceType,
      int? referenceId,
      double enteredQuantity,
      double conversionFactor,
      double quantity,
      String unitName,
      double previousQuantity,
      double newQuantity,
      double unitCost,
      double totalCost,
      String? note,
      int? createdBy,
      DateTime movementDate,
      DateTime createdAt});
}

/// @nodoc
class _$StockMovementModelCopyWithImpl<$Res>
    implements $StockMovementModelCopyWith<$Res> {
  _$StockMovementModelCopyWithImpl(this._self, this._then);

  final StockMovementModel _self;
  final $Res Function(StockMovementModel) _then;

  /// Create a copy of StockMovementModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? storeId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? movementNumber = freezed,
    Object? movementType = null,
    Object? referenceType = freezed,
    Object? referenceId = freezed,
    Object? enteredQuantity = null,
    Object? conversionFactor = null,
    Object? quantity = null,
    Object? unitName = null,
    Object? previousQuantity = null,
    Object? newQuantity = null,
    Object? unitCost = null,
    Object? totalCost = null,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? movementDate = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      movementNumber: freezed == movementNumber
          ? _self.movementNumber
          : movementNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      movementType: null == movementType
          ? _self.movementType
          : movementType // ignore: cast_nullable_to_non_nullable
              as String,
      referenceType: freezed == referenceType
          ? _self.referenceType
          : referenceType // ignore: cast_nullable_to_non_nullable
              as String?,
      referenceId: freezed == referenceId
          ? _self.referenceId
          : referenceId // ignore: cast_nullable_to_non_nullable
              as int?,
      enteredQuantity: null == enteredQuantity
          ? _self.enteredQuantity
          : enteredQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unitName: null == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String,
      previousQuantity: null == previousQuantity
          ? _self.previousQuantity
          : previousQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      newQuantity: null == newQuantity
          ? _self.newQuantity
          : newQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      unitCost: null == unitCost
          ? _self.unitCost
          : unitCost // ignore: cast_nullable_to_non_nullable
              as double,
      totalCost: null == totalCost
          ? _self.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      movementDate: null == movementDate
          ? _self.movementDate
          : movementDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [StockMovementModel].
extension StockMovementModelPatterns on StockMovementModel {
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
    TResult Function(_StockMovementModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockMovementModel() when $default != null:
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
    TResult Function(_StockMovementModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockMovementModel():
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
    TResult? Function(_StockMovementModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockMovementModel() when $default != null:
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
            int storeId,
            int productId,
            int? productUnitId,
            String? movementNumber,
            String movementType,
            String? referenceType,
            int? referenceId,
            double enteredQuantity,
            double conversionFactor,
            double quantity,
            String unitName,
            double previousQuantity,
            double newQuantity,
            double unitCost,
            double totalCost,
            String? note,
            int? createdBy,
            DateTime movementDate,
            DateTime createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockMovementModel() when $default != null:
        return $default(
            _that.id,
            _that.storeId,
            _that.productId,
            _that.productUnitId,
            _that.movementNumber,
            _that.movementType,
            _that.referenceType,
            _that.referenceId,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.quantity,
            _that.unitName,
            _that.previousQuantity,
            _that.newQuantity,
            _that.unitCost,
            _that.totalCost,
            _that.note,
            _that.createdBy,
            _that.movementDate,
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
            int id,
            int storeId,
            int productId,
            int? productUnitId,
            String? movementNumber,
            String movementType,
            String? referenceType,
            int? referenceId,
            double enteredQuantity,
            double conversionFactor,
            double quantity,
            String unitName,
            double previousQuantity,
            double newQuantity,
            double unitCost,
            double totalCost,
            String? note,
            int? createdBy,
            DateTime movementDate,
            DateTime createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockMovementModel():
        return $default(
            _that.id,
            _that.storeId,
            _that.productId,
            _that.productUnitId,
            _that.movementNumber,
            _that.movementType,
            _that.referenceType,
            _that.referenceId,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.quantity,
            _that.unitName,
            _that.previousQuantity,
            _that.newQuantity,
            _that.unitCost,
            _that.totalCost,
            _that.note,
            _that.createdBy,
            _that.movementDate,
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
    TResult? Function(
            int id,
            int storeId,
            int productId,
            int? productUnitId,
            String? movementNumber,
            String movementType,
            String? referenceType,
            int? referenceId,
            double enteredQuantity,
            double conversionFactor,
            double quantity,
            String unitName,
            double previousQuantity,
            double newQuantity,
            double unitCost,
            double totalCost,
            String? note,
            int? createdBy,
            DateTime movementDate,
            DateTime createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockMovementModel() when $default != null:
        return $default(
            _that.id,
            _that.storeId,
            _that.productId,
            _that.productUnitId,
            _that.movementNumber,
            _that.movementType,
            _that.referenceType,
            _that.referenceId,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.quantity,
            _that.unitName,
            _that.previousQuantity,
            _that.newQuantity,
            _that.unitCost,
            _that.totalCost,
            _that.note,
            _that.createdBy,
            _that.movementDate,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _StockMovementModel implements StockMovementModel {
  const _StockMovementModel(
      {required this.id,
      required this.storeId,
      required this.productId,
      this.productUnitId,
      this.movementNumber,
      required this.movementType,
      this.referenceType,
      this.referenceId,
      required this.enteredQuantity,
      required this.conversionFactor,
      required this.quantity,
      required this.unitName,
      required this.previousQuantity,
      required this.newQuantity,
      required this.unitCost,
      required this.totalCost,
      this.note,
      this.createdBy,
      required this.movementDate,
      required this.createdAt});
  factory _StockMovementModel.fromJson(Map<String, dynamic> json) =>
      _$StockMovementModelFromJson(json);

  @override
  final int id;
  @override
  final int storeId;
  @override
  final int productId;
  @override
  final int? productUnitId;
  @override
  final String? movementNumber;
  @override
  final String movementType;
  @override
  final String? referenceType;
  @override
  final int? referenceId;
  @override
  final double enteredQuantity;
  @override
  final double conversionFactor;
  @override
  final double quantity;
  @override
  final String unitName;
  @override
  final double previousQuantity;
  @override
  final double newQuantity;
  @override
  final double unitCost;
  @override
  final double totalCost;
  @override
  final String? note;
  @override
  final int? createdBy;
  @override
  final DateTime movementDate;
  @override
  final DateTime createdAt;

  /// Create a copy of StockMovementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockMovementModelCopyWith<_StockMovementModel> get copyWith =>
      __$StockMovementModelCopyWithImpl<_StockMovementModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StockMovementModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockMovementModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.movementNumber, movementNumber) ||
                other.movementNumber == movementNumber) &&
            (identical(other.movementType, movementType) ||
                other.movementType == movementType) &&
            (identical(other.referenceType, referenceType) ||
                other.referenceType == referenceType) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId) &&
            (identical(other.enteredQuantity, enteredQuantity) ||
                other.enteredQuantity == enteredQuantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.previousQuantity, previousQuantity) ||
                other.previousQuantity == previousQuantity) &&
            (identical(other.newQuantity, newQuantity) ||
                other.newQuantity == newQuantity) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.movementDate, movementDate) ||
                other.movementDate == movementDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        storeId,
        productId,
        productUnitId,
        movementNumber,
        movementType,
        referenceType,
        referenceId,
        enteredQuantity,
        conversionFactor,
        quantity,
        unitName,
        previousQuantity,
        newQuantity,
        unitCost,
        totalCost,
        note,
        createdBy,
        movementDate,
        createdAt
      ]);

  @override
  String toString() {
    return 'StockMovementModel(id: $id, storeId: $storeId, productId: $productId, productUnitId: $productUnitId, movementNumber: $movementNumber, movementType: $movementType, referenceType: $referenceType, referenceId: $referenceId, enteredQuantity: $enteredQuantity, conversionFactor: $conversionFactor, quantity: $quantity, unitName: $unitName, previousQuantity: $previousQuantity, newQuantity: $newQuantity, unitCost: $unitCost, totalCost: $totalCost, note: $note, createdBy: $createdBy, movementDate: $movementDate, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$StockMovementModelCopyWith<$Res>
    implements $StockMovementModelCopyWith<$Res> {
  factory _$StockMovementModelCopyWith(
          _StockMovementModel value, $Res Function(_StockMovementModel) _then) =
      __$StockMovementModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int storeId,
      int productId,
      int? productUnitId,
      String? movementNumber,
      String movementType,
      String? referenceType,
      int? referenceId,
      double enteredQuantity,
      double conversionFactor,
      double quantity,
      String unitName,
      double previousQuantity,
      double newQuantity,
      double unitCost,
      double totalCost,
      String? note,
      int? createdBy,
      DateTime movementDate,
      DateTime createdAt});
}

/// @nodoc
class __$StockMovementModelCopyWithImpl<$Res>
    implements _$StockMovementModelCopyWith<$Res> {
  __$StockMovementModelCopyWithImpl(this._self, this._then);

  final _StockMovementModel _self;
  final $Res Function(_StockMovementModel) _then;

  /// Create a copy of StockMovementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? storeId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? movementNumber = freezed,
    Object? movementType = null,
    Object? referenceType = freezed,
    Object? referenceId = freezed,
    Object? enteredQuantity = null,
    Object? conversionFactor = null,
    Object? quantity = null,
    Object? unitName = null,
    Object? previousQuantity = null,
    Object? newQuantity = null,
    Object? unitCost = null,
    Object? totalCost = null,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? movementDate = null,
    Object? createdAt = null,
  }) {
    return _then(_StockMovementModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      movementNumber: freezed == movementNumber
          ? _self.movementNumber
          : movementNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      movementType: null == movementType
          ? _self.movementType
          : movementType // ignore: cast_nullable_to_non_nullable
              as String,
      referenceType: freezed == referenceType
          ? _self.referenceType
          : referenceType // ignore: cast_nullable_to_non_nullable
              as String?,
      referenceId: freezed == referenceId
          ? _self.referenceId
          : referenceId // ignore: cast_nullable_to_non_nullable
              as int?,
      enteredQuantity: null == enteredQuantity
          ? _self.enteredQuantity
          : enteredQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unitName: null == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String,
      previousQuantity: null == previousQuantity
          ? _self.previousQuantity
          : previousQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      newQuantity: null == newQuantity
          ? _self.newQuantity
          : newQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      unitCost: null == unitCost
          ? _self.unitCost
          : unitCost // ignore: cast_nullable_to_non_nullable
              as double,
      totalCost: null == totalCost
          ? _self.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      movementDate: null == movementDate
          ? _self.movementDate
          : movementDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
