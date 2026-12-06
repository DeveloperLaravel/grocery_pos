// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entry_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JournalEntryLine {
  int get id;
  int get journalEntryId;
  int get accountId;
  int get lineNumber;
  String? get description;
  int get debitAmount;
  int get creditAmount;
  String? get partyType;
  int? get partyId;
  int? get costCenterId;
  DateTime get createdAt;

  /// Create a copy of JournalEntryLine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLineCopyWith<JournalEntryLine> get copyWith =>
      _$JournalEntryLineCopyWithImpl<JournalEntryLine>(
          this as JournalEntryLine, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLine &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.journalEntryId, journalEntryId) ||
                other.journalEntryId == journalEntryId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.lineNumber, lineNumber) ||
                other.lineNumber == lineNumber) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.debitAmount, debitAmount) ||
                other.debitAmount == debitAmount) &&
            (identical(other.creditAmount, creditAmount) ||
                other.creditAmount == creditAmount) &&
            (identical(other.partyType, partyType) ||
                other.partyType == partyType) &&
            (identical(other.partyId, partyId) || other.partyId == partyId) &&
            (identical(other.costCenterId, costCenterId) ||
                other.costCenterId == costCenterId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      journalEntryId,
      accountId,
      lineNumber,
      description,
      debitAmount,
      creditAmount,
      partyType,
      partyId,
      costCenterId,
      createdAt);

  @override
  String toString() {
    return 'JournalEntryLine(id: $id, journalEntryId: $journalEntryId, accountId: $accountId, lineNumber: $lineNumber, description: $description, debitAmount: $debitAmount, creditAmount: $creditAmount, partyType: $partyType, partyId: $partyId, costCenterId: $costCenterId, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLineCopyWith<$Res> {
  factory $JournalEntryLineCopyWith(
          JournalEntryLine value, $Res Function(JournalEntryLine) _then) =
      _$JournalEntryLineCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int journalEntryId,
      int accountId,
      int lineNumber,
      String? description,
      int debitAmount,
      int creditAmount,
      String? partyType,
      int? partyId,
      int? costCenterId,
      DateTime createdAt});
}

/// @nodoc
class _$JournalEntryLineCopyWithImpl<$Res>
    implements $JournalEntryLineCopyWith<$Res> {
  _$JournalEntryLineCopyWithImpl(this._self, this._then);

  final JournalEntryLine _self;
  final $Res Function(JournalEntryLine) _then;

  /// Create a copy of JournalEntryLine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? journalEntryId = null,
    Object? accountId = null,
    Object? lineNumber = null,
    Object? description = freezed,
    Object? debitAmount = null,
    Object? creditAmount = null,
    Object? partyType = freezed,
    Object? partyId = freezed,
    Object? costCenterId = freezed,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      journalEntryId: null == journalEntryId
          ? _self.journalEntryId
          : journalEntryId // ignore: cast_nullable_to_non_nullable
              as int,
      accountId: null == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as int,
      lineNumber: null == lineNumber
          ? _self.lineNumber
          : lineNumber // ignore: cast_nullable_to_non_nullable
              as int,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      debitAmount: null == debitAmount
          ? _self.debitAmount
          : debitAmount // ignore: cast_nullable_to_non_nullable
              as int,
      creditAmount: null == creditAmount
          ? _self.creditAmount
          : creditAmount // ignore: cast_nullable_to_non_nullable
              as int,
      partyType: freezed == partyType
          ? _self.partyType
          : partyType // ignore: cast_nullable_to_non_nullable
              as String?,
      partyId: freezed == partyId
          ? _self.partyId
          : partyId // ignore: cast_nullable_to_non_nullable
              as int?,
      costCenterId: freezed == costCenterId
          ? _self.costCenterId
          : costCenterId // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [JournalEntryLine].
extension JournalEntryLinePatterns on JournalEntryLine {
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
    TResult Function(_JournalEntryLine value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _JournalEntryLine() when $default != null:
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
    TResult Function(_JournalEntryLine value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _JournalEntryLine():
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
    TResult? Function(_JournalEntryLine value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _JournalEntryLine() when $default != null:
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
            int journalEntryId,
            int accountId,
            int lineNumber,
            String? description,
            int debitAmount,
            int creditAmount,
            String? partyType,
            int? partyId,
            int? costCenterId,
            DateTime createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _JournalEntryLine() when $default != null:
        return $default(
            _that.id,
            _that.journalEntryId,
            _that.accountId,
            _that.lineNumber,
            _that.description,
            _that.debitAmount,
            _that.creditAmount,
            _that.partyType,
            _that.partyId,
            _that.costCenterId,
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
            int journalEntryId,
            int accountId,
            int lineNumber,
            String? description,
            int debitAmount,
            int creditAmount,
            String? partyType,
            int? partyId,
            int? costCenterId,
            DateTime createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _JournalEntryLine():
        return $default(
            _that.id,
            _that.journalEntryId,
            _that.accountId,
            _that.lineNumber,
            _that.description,
            _that.debitAmount,
            _that.creditAmount,
            _that.partyType,
            _that.partyId,
            _that.costCenterId,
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
            int journalEntryId,
            int accountId,
            int lineNumber,
            String? description,
            int debitAmount,
            int creditAmount,
            String? partyType,
            int? partyId,
            int? costCenterId,
            DateTime createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _JournalEntryLine() when $default != null:
        return $default(
            _that.id,
            _that.journalEntryId,
            _that.accountId,
            _that.lineNumber,
            _that.description,
            _that.debitAmount,
            _that.creditAmount,
            _that.partyType,
            _that.partyId,
            _that.costCenterId,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _JournalEntryLine extends JournalEntryLine {
  const _JournalEntryLine(
      {required this.id,
      required this.journalEntryId,
      required this.accountId,
      required this.lineNumber,
      this.description,
      required this.debitAmount,
      required this.creditAmount,
      this.partyType,
      this.partyId,
      this.costCenterId,
      required this.createdAt})
      : super._();

  @override
  final int id;
  @override
  final int journalEntryId;
  @override
  final int accountId;
  @override
  final int lineNumber;
  @override
  final String? description;
  @override
  final int debitAmount;
  @override
  final int creditAmount;
  @override
  final String? partyType;
  @override
  final int? partyId;
  @override
  final int? costCenterId;
  @override
  final DateTime createdAt;

  /// Create a copy of JournalEntryLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$JournalEntryLineCopyWith<_JournalEntryLine> get copyWith =>
      __$JournalEntryLineCopyWithImpl<_JournalEntryLine>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _JournalEntryLine &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.journalEntryId, journalEntryId) ||
                other.journalEntryId == journalEntryId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.lineNumber, lineNumber) ||
                other.lineNumber == lineNumber) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.debitAmount, debitAmount) ||
                other.debitAmount == debitAmount) &&
            (identical(other.creditAmount, creditAmount) ||
                other.creditAmount == creditAmount) &&
            (identical(other.partyType, partyType) ||
                other.partyType == partyType) &&
            (identical(other.partyId, partyId) || other.partyId == partyId) &&
            (identical(other.costCenterId, costCenterId) ||
                other.costCenterId == costCenterId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      journalEntryId,
      accountId,
      lineNumber,
      description,
      debitAmount,
      creditAmount,
      partyType,
      partyId,
      costCenterId,
      createdAt);

  @override
  String toString() {
    return 'JournalEntryLine(id: $id, journalEntryId: $journalEntryId, accountId: $accountId, lineNumber: $lineNumber, description: $description, debitAmount: $debitAmount, creditAmount: $creditAmount, partyType: $partyType, partyId: $partyId, costCenterId: $costCenterId, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$JournalEntryLineCopyWith<$Res>
    implements $JournalEntryLineCopyWith<$Res> {
  factory _$JournalEntryLineCopyWith(
          _JournalEntryLine value, $Res Function(_JournalEntryLine) _then) =
      __$JournalEntryLineCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      int journalEntryId,
      int accountId,
      int lineNumber,
      String? description,
      int debitAmount,
      int creditAmount,
      String? partyType,
      int? partyId,
      int? costCenterId,
      DateTime createdAt});
}

/// @nodoc
class __$JournalEntryLineCopyWithImpl<$Res>
    implements _$JournalEntryLineCopyWith<$Res> {
  __$JournalEntryLineCopyWithImpl(this._self, this._then);

  final _JournalEntryLine _self;
  final $Res Function(_JournalEntryLine) _then;

  /// Create a copy of JournalEntryLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? journalEntryId = null,
    Object? accountId = null,
    Object? lineNumber = null,
    Object? description = freezed,
    Object? debitAmount = null,
    Object? creditAmount = null,
    Object? partyType = freezed,
    Object? partyId = freezed,
    Object? costCenterId = freezed,
    Object? createdAt = null,
  }) {
    return _then(_JournalEntryLine(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      journalEntryId: null == journalEntryId
          ? _self.journalEntryId
          : journalEntryId // ignore: cast_nullable_to_non_nullable
              as int,
      accountId: null == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as int,
      lineNumber: null == lineNumber
          ? _self.lineNumber
          : lineNumber // ignore: cast_nullable_to_non_nullable
              as int,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      debitAmount: null == debitAmount
          ? _self.debitAmount
          : debitAmount // ignore: cast_nullable_to_non_nullable
              as int,
      creditAmount: null == creditAmount
          ? _self.creditAmount
          : creditAmount // ignore: cast_nullable_to_non_nullable
              as int,
      partyType: freezed == partyType
          ? _self.partyType
          : partyType // ignore: cast_nullable_to_non_nullable
              as String?,
      partyId: freezed == partyId
          ? _self.partyId
          : partyId // ignore: cast_nullable_to_non_nullable
              as int?,
      costCenterId: freezed == costCenterId
          ? _self.costCenterId
          : costCenterId // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
