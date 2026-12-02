// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cashier_shift.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashierShift {
  int get id;
  int get registerId;
  int get terminalId;
  int get cashierId;
  String get shiftNumber;
  String get status;
  DateTime get openedAt;
  double get openingCash;
  int? get openedBy;
  DateTime? get closedAt;
  double? get expectedCash;
  double? get countedCash;
  double? get cashDifference;
  int? get closedBy;
  String? get openingNote;
  String? get closingNote;
  String? get cancellationReason;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of CashierShift
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashierShiftCopyWith<CashierShift> get copyWith =>
      _$CashierShiftCopyWithImpl<CashierShift>(
          this as CashierShift, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashierShift &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId) &&
            (identical(other.shiftNumber, shiftNumber) ||
                other.shiftNumber == shiftNumber) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.openedAt, openedAt) ||
                other.openedAt == openedAt) &&
            (identical(other.openingCash, openingCash) ||
                other.openingCash == openingCash) &&
            (identical(other.openedBy, openedBy) ||
                other.openedBy == openedBy) &&
            (identical(other.closedAt, closedAt) ||
                other.closedAt == closedAt) &&
            (identical(other.expectedCash, expectedCash) ||
                other.expectedCash == expectedCash) &&
            (identical(other.countedCash, countedCash) ||
                other.countedCash == countedCash) &&
            (identical(other.cashDifference, cashDifference) ||
                other.cashDifference == cashDifference) &&
            (identical(other.closedBy, closedBy) ||
                other.closedBy == closedBy) &&
            (identical(other.openingNote, openingNote) ||
                other.openingNote == openingNote) &&
            (identical(other.closingNote, closingNote) ||
                other.closingNote == closingNote) &&
            (identical(other.cancellationReason, cancellationReason) ||
                other.cancellationReason == cancellationReason) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        registerId,
        terminalId,
        cashierId,
        shiftNumber,
        status,
        openedAt,
        openingCash,
        openedBy,
        closedAt,
        expectedCash,
        countedCash,
        cashDifference,
        closedBy,
        openingNote,
        closingNote,
        cancellationReason,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'CashierShift(id: $id, registerId: $registerId, terminalId: $terminalId, cashierId: $cashierId, shiftNumber: $shiftNumber, status: $status, openedAt: $openedAt, openingCash: $openingCash, openedBy: $openedBy, closedAt: $closedAt, expectedCash: $expectedCash, countedCash: $countedCash, cashDifference: $cashDifference, closedBy: $closedBy, openingNote: $openingNote, closingNote: $closingNote, cancellationReason: $cancellationReason, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $CashierShiftCopyWith<$Res> {
  factory $CashierShiftCopyWith(
          CashierShift value, $Res Function(CashierShift) _then) =
      _$CashierShiftCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int registerId,
      int terminalId,
      int cashierId,
      String shiftNumber,
      String status,
      DateTime openedAt,
      double openingCash,
      int? openedBy,
      DateTime? closedAt,
      double? expectedCash,
      double? countedCash,
      double? cashDifference,
      int? closedBy,
      String? openingNote,
      String? closingNote,
      String? cancellationReason,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$CashierShiftCopyWithImpl<$Res> implements $CashierShiftCopyWith<$Res> {
  _$CashierShiftCopyWithImpl(this._self, this._then);

  final CashierShift _self;
  final $Res Function(CashierShift) _then;

  /// Create a copy of CashierShift
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? registerId = null,
    Object? terminalId = null,
    Object? cashierId = null,
    Object? shiftNumber = null,
    Object? status = null,
    Object? openedAt = null,
    Object? openingCash = null,
    Object? openedBy = freezed,
    Object? closedAt = freezed,
    Object? expectedCash = freezed,
    Object? countedCash = freezed,
    Object? cashDifference = freezed,
    Object? closedBy = freezed,
    Object? openingNote = freezed,
    Object? closingNote = freezed,
    Object? cancellationReason = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      registerId: null == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int,
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
      cashierId: null == cashierId
          ? _self.cashierId
          : cashierId // ignore: cast_nullable_to_non_nullable
              as int,
      shiftNumber: null == shiftNumber
          ? _self.shiftNumber
          : shiftNumber // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      openedAt: null == openedAt
          ? _self.openedAt
          : openedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      openingCash: null == openingCash
          ? _self.openingCash
          : openingCash // ignore: cast_nullable_to_non_nullable
              as double,
      openedBy: freezed == openedBy
          ? _self.openedBy
          : openedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      closedAt: freezed == closedAt
          ? _self.closedAt
          : closedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expectedCash: freezed == expectedCash
          ? _self.expectedCash
          : expectedCash // ignore: cast_nullable_to_non_nullable
              as double?,
      countedCash: freezed == countedCash
          ? _self.countedCash
          : countedCash // ignore: cast_nullable_to_non_nullable
              as double?,
      cashDifference: freezed == cashDifference
          ? _self.cashDifference
          : cashDifference // ignore: cast_nullable_to_non_nullable
              as double?,
      closedBy: freezed == closedBy
          ? _self.closedBy
          : closedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      openingNote: freezed == openingNote
          ? _self.openingNote
          : openingNote // ignore: cast_nullable_to_non_nullable
              as String?,
      closingNote: freezed == closingNote
          ? _self.closingNote
          : closingNote // ignore: cast_nullable_to_non_nullable
              as String?,
      cancellationReason: freezed == cancellationReason
          ? _self.cancellationReason
          : cancellationReason // ignore: cast_nullable_to_non_nullable
              as String?,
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

/// Adds pattern-matching-related methods to [CashierShift].
extension CashierShiftPatterns on CashierShift {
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
    TResult Function(_CashierShift value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashierShift() when $default != null:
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
    TResult Function(_CashierShift value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShift():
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
    TResult? Function(_CashierShift value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShift() when $default != null:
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
            int registerId,
            int terminalId,
            int cashierId,
            String shiftNumber,
            String status,
            DateTime openedAt,
            double openingCash,
            int? openedBy,
            DateTime? closedAt,
            double? expectedCash,
            double? countedCash,
            double? cashDifference,
            int? closedBy,
            String? openingNote,
            String? closingNote,
            String? cancellationReason,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashierShift() when $default != null:
        return $default(
            _that.id,
            _that.registerId,
            _that.terminalId,
            _that.cashierId,
            _that.shiftNumber,
            _that.status,
            _that.openedAt,
            _that.openingCash,
            _that.openedBy,
            _that.closedAt,
            _that.expectedCash,
            _that.countedCash,
            _that.cashDifference,
            _that.closedBy,
            _that.openingNote,
            _that.closingNote,
            _that.cancellationReason,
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
            int registerId,
            int terminalId,
            int cashierId,
            String shiftNumber,
            String status,
            DateTime openedAt,
            double openingCash,
            int? openedBy,
            DateTime? closedAt,
            double? expectedCash,
            double? countedCash,
            double? cashDifference,
            int? closedBy,
            String? openingNote,
            String? closingNote,
            String? cancellationReason,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShift():
        return $default(
            _that.id,
            _that.registerId,
            _that.terminalId,
            _that.cashierId,
            _that.shiftNumber,
            _that.status,
            _that.openedAt,
            _that.openingCash,
            _that.openedBy,
            _that.closedAt,
            _that.expectedCash,
            _that.countedCash,
            _that.cashDifference,
            _that.closedBy,
            _that.openingNote,
            _that.closingNote,
            _that.cancellationReason,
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
            int registerId,
            int terminalId,
            int cashierId,
            String shiftNumber,
            String status,
            DateTime openedAt,
            double openingCash,
            int? openedBy,
            DateTime? closedAt,
            double? expectedCash,
            double? countedCash,
            double? cashDifference,
            int? closedBy,
            String? openingNote,
            String? closingNote,
            String? cancellationReason,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShift() when $default != null:
        return $default(
            _that.id,
            _that.registerId,
            _that.terminalId,
            _that.cashierId,
            _that.shiftNumber,
            _that.status,
            _that.openedAt,
            _that.openingCash,
            _that.openedBy,
            _that.closedAt,
            _that.expectedCash,
            _that.countedCash,
            _that.cashDifference,
            _that.closedBy,
            _that.openingNote,
            _that.closingNote,
            _that.cancellationReason,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CashierShift implements CashierShift {
  const _CashierShift(
      {required this.id,
      required this.registerId,
      required this.terminalId,
      required this.cashierId,
      required this.shiftNumber,
      required this.status,
      required this.openedAt,
      required this.openingCash,
      this.openedBy,
      this.closedAt,
      this.expectedCash,
      this.countedCash,
      this.cashDifference,
      this.closedBy,
      this.openingNote,
      this.closingNote,
      this.cancellationReason,
      required this.createdAt,
      this.updatedAt});

  @override
  final int id;
  @override
  final int registerId;
  @override
  final int terminalId;
  @override
  final int cashierId;
  @override
  final String shiftNumber;
  @override
  final String status;
  @override
  final DateTime openedAt;
  @override
  final double openingCash;
  @override
  final int? openedBy;
  @override
  final DateTime? closedAt;
  @override
  final double? expectedCash;
  @override
  final double? countedCash;
  @override
  final double? cashDifference;
  @override
  final int? closedBy;
  @override
  final String? openingNote;
  @override
  final String? closingNote;
  @override
  final String? cancellationReason;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of CashierShift
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashierShiftCopyWith<_CashierShift> get copyWith =>
      __$CashierShiftCopyWithImpl<_CashierShift>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashierShift &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId) &&
            (identical(other.shiftNumber, shiftNumber) ||
                other.shiftNumber == shiftNumber) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.openedAt, openedAt) ||
                other.openedAt == openedAt) &&
            (identical(other.openingCash, openingCash) ||
                other.openingCash == openingCash) &&
            (identical(other.openedBy, openedBy) ||
                other.openedBy == openedBy) &&
            (identical(other.closedAt, closedAt) ||
                other.closedAt == closedAt) &&
            (identical(other.expectedCash, expectedCash) ||
                other.expectedCash == expectedCash) &&
            (identical(other.countedCash, countedCash) ||
                other.countedCash == countedCash) &&
            (identical(other.cashDifference, cashDifference) ||
                other.cashDifference == cashDifference) &&
            (identical(other.closedBy, closedBy) ||
                other.closedBy == closedBy) &&
            (identical(other.openingNote, openingNote) ||
                other.openingNote == openingNote) &&
            (identical(other.closingNote, closingNote) ||
                other.closingNote == closingNote) &&
            (identical(other.cancellationReason, cancellationReason) ||
                other.cancellationReason == cancellationReason) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        registerId,
        terminalId,
        cashierId,
        shiftNumber,
        status,
        openedAt,
        openingCash,
        openedBy,
        closedAt,
        expectedCash,
        countedCash,
        cashDifference,
        closedBy,
        openingNote,
        closingNote,
        cancellationReason,
        createdAt,
        updatedAt
      ]);

  @override
  String toString() {
    return 'CashierShift(id: $id, registerId: $registerId, terminalId: $terminalId, cashierId: $cashierId, shiftNumber: $shiftNumber, status: $status, openedAt: $openedAt, openingCash: $openingCash, openedBy: $openedBy, closedAt: $closedAt, expectedCash: $expectedCash, countedCash: $countedCash, cashDifference: $cashDifference, closedBy: $closedBy, openingNote: $openingNote, closingNote: $closingNote, cancellationReason: $cancellationReason, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$CashierShiftCopyWith<$Res>
    implements $CashierShiftCopyWith<$Res> {
  factory _$CashierShiftCopyWith(
          _CashierShift value, $Res Function(_CashierShift) _then) =
      __$CashierShiftCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int registerId,
      int terminalId,
      int cashierId,
      String shiftNumber,
      String status,
      DateTime openedAt,
      double openingCash,
      int? openedBy,
      DateTime? closedAt,
      double? expectedCash,
      double? countedCash,
      double? cashDifference,
      int? closedBy,
      String? openingNote,
      String? closingNote,
      String? cancellationReason,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$CashierShiftCopyWithImpl<$Res>
    implements _$CashierShiftCopyWith<$Res> {
  __$CashierShiftCopyWithImpl(this._self, this._then);

  final _CashierShift _self;
  final $Res Function(_CashierShift) _then;

  /// Create a copy of CashierShift
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? registerId = null,
    Object? terminalId = null,
    Object? cashierId = null,
    Object? shiftNumber = null,
    Object? status = null,
    Object? openedAt = null,
    Object? openingCash = null,
    Object? openedBy = freezed,
    Object? closedAt = freezed,
    Object? expectedCash = freezed,
    Object? countedCash = freezed,
    Object? cashDifference = freezed,
    Object? closedBy = freezed,
    Object? openingNote = freezed,
    Object? closingNote = freezed,
    Object? cancellationReason = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_CashierShift(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      registerId: null == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int,
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
      cashierId: null == cashierId
          ? _self.cashierId
          : cashierId // ignore: cast_nullable_to_non_nullable
              as int,
      shiftNumber: null == shiftNumber
          ? _self.shiftNumber
          : shiftNumber // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      openedAt: null == openedAt
          ? _self.openedAt
          : openedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      openingCash: null == openingCash
          ? _self.openingCash
          : openingCash // ignore: cast_nullable_to_non_nullable
              as double,
      openedBy: freezed == openedBy
          ? _self.openedBy
          : openedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      closedAt: freezed == closedAt
          ? _self.closedAt
          : closedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expectedCash: freezed == expectedCash
          ? _self.expectedCash
          : expectedCash // ignore: cast_nullable_to_non_nullable
              as double?,
      countedCash: freezed == countedCash
          ? _self.countedCash
          : countedCash // ignore: cast_nullable_to_non_nullable
              as double?,
      cashDifference: freezed == cashDifference
          ? _self.cashDifference
          : cashDifference // ignore: cast_nullable_to_non_nullable
              as double?,
      closedBy: freezed == closedBy
          ? _self.closedBy
          : closedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      openingNote: freezed == openingNote
          ? _self.openingNote
          : openingNote // ignore: cast_nullable_to_non_nullable
              as String?,
      closingNote: freezed == closingNote
          ? _self.closingNote
          : closingNote // ignore: cast_nullable_to_non_nullable
              as String?,
      cancellationReason: freezed == cancellationReason
          ? _self.cancellationReason
          : cancellationReason // ignore: cast_nullable_to_non_nullable
              as String?,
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
