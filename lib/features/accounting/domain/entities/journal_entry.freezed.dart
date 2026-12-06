// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JournalEntry {
  int get id;
  String get entryNumber;
  DateTime get entryDate;
  String get description;
  String? get referenceNumber;
  String get sourceType;
  int? get sourceId;
  String get status;
  int get totalDebit;
  int get totalCredit;
  int? get reversedEntryId;
  bool get isReversal;
  int? get createdBy;
  int? get postedBy;
  DateTime? get postedAt;
  String? get notes;
  DateTime get createdAt;
  DateTime? get updatedAt;

  /// Create a copy of JournalEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryCopyWith<JournalEntry> get copyWith =>
      _$JournalEntryCopyWithImpl<JournalEntry>(
          this as JournalEntry, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntry &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entryNumber, entryNumber) ||
                other.entryNumber == entryNumber) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.referenceNumber, referenceNumber) ||
                other.referenceNumber == referenceNumber) &&
            (identical(other.sourceType, sourceType) ||
                other.sourceType == sourceType) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalDebit, totalDebit) ||
                other.totalDebit == totalDebit) &&
            (identical(other.totalCredit, totalCredit) ||
                other.totalCredit == totalCredit) &&
            (identical(other.reversedEntryId, reversedEntryId) ||
                other.reversedEntryId == reversedEntryId) &&
            (identical(other.isReversal, isReversal) ||
                other.isReversal == isReversal) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.postedBy, postedBy) ||
                other.postedBy == postedBy) &&
            (identical(other.postedAt, postedAt) ||
                other.postedAt == postedAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      entryNumber,
      entryDate,
      description,
      referenceNumber,
      sourceType,
      sourceId,
      status,
      totalDebit,
      totalCredit,
      reversedEntryId,
      isReversal,
      createdBy,
      postedBy,
      postedAt,
      notes,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'JournalEntry(id: $id, entryNumber: $entryNumber, entryDate: $entryDate, description: $description, referenceNumber: $referenceNumber, sourceType: $sourceType, sourceId: $sourceId, status: $status, totalDebit: $totalDebit, totalCredit: $totalCredit, reversedEntryId: $reversedEntryId, isReversal: $isReversal, createdBy: $createdBy, postedBy: $postedBy, postedAt: $postedAt, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryCopyWith<$Res> {
  factory $JournalEntryCopyWith(
          JournalEntry value, $Res Function(JournalEntry) _then) =
      _$JournalEntryCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String entryNumber,
      DateTime entryDate,
      String description,
      String? referenceNumber,
      String sourceType,
      int? sourceId,
      String status,
      int totalDebit,
      int totalCredit,
      int? reversedEntryId,
      bool isReversal,
      int? createdBy,
      int? postedBy,
      DateTime? postedAt,
      String? notes,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$JournalEntryCopyWithImpl<$Res> implements $JournalEntryCopyWith<$Res> {
  _$JournalEntryCopyWithImpl(this._self, this._then);

  final JournalEntry _self;
  final $Res Function(JournalEntry) _then;

  /// Create a copy of JournalEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? entryNumber = null,
    Object? entryDate = null,
    Object? description = null,
    Object? referenceNumber = freezed,
    Object? sourceType = null,
    Object? sourceId = freezed,
    Object? status = null,
    Object? totalDebit = null,
    Object? totalCredit = null,
    Object? reversedEntryId = freezed,
    Object? isReversal = null,
    Object? createdBy = freezed,
    Object? postedBy = freezed,
    Object? postedAt = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      entryNumber: null == entryNumber
          ? _self.entryNumber
          : entryNumber // ignore: cast_nullable_to_non_nullable
              as String,
      entryDate: null == entryDate
          ? _self.entryDate
          : entryDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      referenceNumber: freezed == referenceNumber
          ? _self.referenceNumber
          : referenceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      sourceType: null == sourceType
          ? _self.sourceType
          : sourceType // ignore: cast_nullable_to_non_nullable
              as String,
      sourceId: freezed == sourceId
          ? _self.sourceId
          : sourceId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      totalDebit: null == totalDebit
          ? _self.totalDebit
          : totalDebit // ignore: cast_nullable_to_non_nullable
              as int,
      totalCredit: null == totalCredit
          ? _self.totalCredit
          : totalCredit // ignore: cast_nullable_to_non_nullable
              as int,
      reversedEntryId: freezed == reversedEntryId
          ? _self.reversedEntryId
          : reversedEntryId // ignore: cast_nullable_to_non_nullable
              as int?,
      isReversal: null == isReversal
          ? _self.isReversal
          : isReversal // ignore: cast_nullable_to_non_nullable
              as bool,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      postedBy: freezed == postedBy
          ? _self.postedBy
          : postedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      postedAt: freezed == postedAt
          ? _self.postedAt
          : postedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [JournalEntry].
extension JournalEntryPatterns on JournalEntry {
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
    TResult Function(_JournalEntry value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _JournalEntry() when $default != null:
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
    TResult Function(_JournalEntry value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _JournalEntry():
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
    TResult? Function(_JournalEntry value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _JournalEntry() when $default != null:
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
            String entryNumber,
            DateTime entryDate,
            String description,
            String? referenceNumber,
            String sourceType,
            int? sourceId,
            String status,
            int totalDebit,
            int totalCredit,
            int? reversedEntryId,
            bool isReversal,
            int? createdBy,
            int? postedBy,
            DateTime? postedAt,
            String? notes,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _JournalEntry() when $default != null:
        return $default(
            _that.id,
            _that.entryNumber,
            _that.entryDate,
            _that.description,
            _that.referenceNumber,
            _that.sourceType,
            _that.sourceId,
            _that.status,
            _that.totalDebit,
            _that.totalCredit,
            _that.reversedEntryId,
            _that.isReversal,
            _that.createdBy,
            _that.postedBy,
            _that.postedAt,
            _that.notes,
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
            String entryNumber,
            DateTime entryDate,
            String description,
            String? referenceNumber,
            String sourceType,
            int? sourceId,
            String status,
            int totalDebit,
            int totalCredit,
            int? reversedEntryId,
            bool isReversal,
            int? createdBy,
            int? postedBy,
            DateTime? postedAt,
            String? notes,
            DateTime createdAt,
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _JournalEntry():
        return $default(
            _that.id,
            _that.entryNumber,
            _that.entryDate,
            _that.description,
            _that.referenceNumber,
            _that.sourceType,
            _that.sourceId,
            _that.status,
            _that.totalDebit,
            _that.totalCredit,
            _that.reversedEntryId,
            _that.isReversal,
            _that.createdBy,
            _that.postedBy,
            _that.postedAt,
            _that.notes,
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
            String entryNumber,
            DateTime entryDate,
            String description,
            String? referenceNumber,
            String sourceType,
            int? sourceId,
            String status,
            int totalDebit,
            int totalCredit,
            int? reversedEntryId,
            bool isReversal,
            int? createdBy,
            int? postedBy,
            DateTime? postedAt,
            String? notes,
            DateTime createdAt,
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _JournalEntry() when $default != null:
        return $default(
            _that.id,
            _that.entryNumber,
            _that.entryDate,
            _that.description,
            _that.referenceNumber,
            _that.sourceType,
            _that.sourceId,
            _that.status,
            _that.totalDebit,
            _that.totalCredit,
            _that.reversedEntryId,
            _that.isReversal,
            _that.createdBy,
            _that.postedBy,
            _that.postedAt,
            _that.notes,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _JournalEntry extends JournalEntry {
  const _JournalEntry(
      {required this.id,
      required this.entryNumber,
      required this.entryDate,
      required this.description,
      this.referenceNumber,
      required this.sourceType,
      this.sourceId,
      required this.status,
      required this.totalDebit,
      required this.totalCredit,
      this.reversedEntryId,
      required this.isReversal,
      this.createdBy,
      this.postedBy,
      this.postedAt,
      this.notes,
      required this.createdAt,
      this.updatedAt})
      : super._();

  @override
  final int id;
  @override
  final String entryNumber;
  @override
  final DateTime entryDate;
  @override
  final String description;
  @override
  final String? referenceNumber;
  @override
  final String sourceType;
  @override
  final int? sourceId;
  @override
  final String status;
  @override
  final int totalDebit;
  @override
  final int totalCredit;
  @override
  final int? reversedEntryId;
  @override
  final bool isReversal;
  @override
  final int? createdBy;
  @override
  final int? postedBy;
  @override
  final DateTime? postedAt;
  @override
  final String? notes;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  /// Create a copy of JournalEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$JournalEntryCopyWith<_JournalEntry> get copyWith =>
      __$JournalEntryCopyWithImpl<_JournalEntry>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _JournalEntry &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entryNumber, entryNumber) ||
                other.entryNumber == entryNumber) &&
            (identical(other.entryDate, entryDate) ||
                other.entryDate == entryDate) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.referenceNumber, referenceNumber) ||
                other.referenceNumber == referenceNumber) &&
            (identical(other.sourceType, sourceType) ||
                other.sourceType == sourceType) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalDebit, totalDebit) ||
                other.totalDebit == totalDebit) &&
            (identical(other.totalCredit, totalCredit) ||
                other.totalCredit == totalCredit) &&
            (identical(other.reversedEntryId, reversedEntryId) ||
                other.reversedEntryId == reversedEntryId) &&
            (identical(other.isReversal, isReversal) ||
                other.isReversal == isReversal) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.postedBy, postedBy) ||
                other.postedBy == postedBy) &&
            (identical(other.postedAt, postedAt) ||
                other.postedAt == postedAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      entryNumber,
      entryDate,
      description,
      referenceNumber,
      sourceType,
      sourceId,
      status,
      totalDebit,
      totalCredit,
      reversedEntryId,
      isReversal,
      createdBy,
      postedBy,
      postedAt,
      notes,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'JournalEntry(id: $id, entryNumber: $entryNumber, entryDate: $entryDate, description: $description, referenceNumber: $referenceNumber, sourceType: $sourceType, sourceId: $sourceId, status: $status, totalDebit: $totalDebit, totalCredit: $totalCredit, reversedEntryId: $reversedEntryId, isReversal: $isReversal, createdBy: $createdBy, postedBy: $postedBy, postedAt: $postedAt, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$JournalEntryCopyWith<$Res>
    implements $JournalEntryCopyWith<$Res> {
  factory _$JournalEntryCopyWith(
          _JournalEntry value, $Res Function(_JournalEntry) _then) =
      __$JournalEntryCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String entryNumber,
      DateTime entryDate,
      String description,
      String? referenceNumber,
      String sourceType,
      int? sourceId,
      String status,
      int totalDebit,
      int totalCredit,
      int? reversedEntryId,
      bool isReversal,
      int? createdBy,
      int? postedBy,
      DateTime? postedAt,
      String? notes,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$JournalEntryCopyWithImpl<$Res>
    implements _$JournalEntryCopyWith<$Res> {
  __$JournalEntryCopyWithImpl(this._self, this._then);

  final _JournalEntry _self;
  final $Res Function(_JournalEntry) _then;

  /// Create a copy of JournalEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? entryNumber = null,
    Object? entryDate = null,
    Object? description = null,
    Object? referenceNumber = freezed,
    Object? sourceType = null,
    Object? sourceId = freezed,
    Object? status = null,
    Object? totalDebit = null,
    Object? totalCredit = null,
    Object? reversedEntryId = freezed,
    Object? isReversal = null,
    Object? createdBy = freezed,
    Object? postedBy = freezed,
    Object? postedAt = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_JournalEntry(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      entryNumber: null == entryNumber
          ? _self.entryNumber
          : entryNumber // ignore: cast_nullable_to_non_nullable
              as String,
      entryDate: null == entryDate
          ? _self.entryDate
          : entryDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      referenceNumber: freezed == referenceNumber
          ? _self.referenceNumber
          : referenceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      sourceType: null == sourceType
          ? _self.sourceType
          : sourceType // ignore: cast_nullable_to_non_nullable
              as String,
      sourceId: freezed == sourceId
          ? _self.sourceId
          : sourceId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      totalDebit: null == totalDebit
          ? _self.totalDebit
          : totalDebit // ignore: cast_nullable_to_non_nullable
              as int,
      totalCredit: null == totalCredit
          ? _self.totalCredit
          : totalCredit // ignore: cast_nullable_to_non_nullable
              as int,
      reversedEntryId: freezed == reversedEntryId
          ? _self.reversedEntryId
          : reversedEntryId // ignore: cast_nullable_to_non_nullable
              as int?,
      isReversal: null == isReversal
          ? _self.isReversal
          : isReversal // ignore: cast_nullable_to_non_nullable
              as bool,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      postedBy: freezed == postedBy
          ? _self.postedBy
          : postedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      postedAt: freezed == postedAt
          ? _self.postedAt
          : postedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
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
