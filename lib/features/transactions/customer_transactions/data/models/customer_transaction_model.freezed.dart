// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerTransactionModel {
  int get id;
  String get transactionNumber;
  int get customerId;
  String get transactionType;
  String? get sourceType;
  int? get sourceId;
  String? get referenceNumber;
  int? get journalEntryId;
  int get debitAmount;
  int get creditAmount;
  int get balanceAfter;
  String? get description;
  DateTime get transactionDate;
  bool get isReversal;
  int? get reversedTransactionId;
  String get status;
  int? get createdBy;
  DateTime get createdAt;
  String? get notes;

  /// Create a copy of CustomerTransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CustomerTransactionModelCopyWith<CustomerTransactionModel> get copyWith =>
      _$CustomerTransactionModelCopyWithImpl<CustomerTransactionModel>(
          this as CustomerTransactionModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CustomerTransactionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transactionNumber, transactionNumber) ||
                other.transactionNumber == transactionNumber) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.sourceType, sourceType) ||
                other.sourceType == sourceType) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId) &&
            (identical(other.referenceNumber, referenceNumber) ||
                other.referenceNumber == referenceNumber) &&
            (identical(other.journalEntryId, journalEntryId) ||
                other.journalEntryId == journalEntryId) &&
            (identical(other.debitAmount, debitAmount) ||
                other.debitAmount == debitAmount) &&
            (identical(other.creditAmount, creditAmount) ||
                other.creditAmount == creditAmount) &&
            (identical(other.balanceAfter, balanceAfter) ||
                other.balanceAfter == balanceAfter) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.transactionDate, transactionDate) ||
                other.transactionDate == transactionDate) &&
            (identical(other.isReversal, isReversal) ||
                other.isReversal == isReversal) &&
            (identical(other.reversedTransactionId, reversedTransactionId) ||
                other.reversedTransactionId == reversedTransactionId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        transactionNumber,
        customerId,
        transactionType,
        sourceType,
        sourceId,
        referenceNumber,
        journalEntryId,
        debitAmount,
        creditAmount,
        balanceAfter,
        description,
        transactionDate,
        isReversal,
        reversedTransactionId,
        status,
        createdBy,
        createdAt,
        notes
      ]);

  @override
  String toString() {
    return 'CustomerTransactionModel(id: $id, transactionNumber: $transactionNumber, customerId: $customerId, transactionType: $transactionType, sourceType: $sourceType, sourceId: $sourceId, referenceNumber: $referenceNumber, journalEntryId: $journalEntryId, debitAmount: $debitAmount, creditAmount: $creditAmount, balanceAfter: $balanceAfter, description: $description, transactionDate: $transactionDate, isReversal: $isReversal, reversedTransactionId: $reversedTransactionId, status: $status, createdBy: $createdBy, createdAt: $createdAt, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $CustomerTransactionModelCopyWith<$Res> {
  factory $CustomerTransactionModelCopyWith(CustomerTransactionModel value,
          $Res Function(CustomerTransactionModel) _then) =
      _$CustomerTransactionModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String transactionNumber,
      int customerId,
      String transactionType,
      String? sourceType,
      int? sourceId,
      String? referenceNumber,
      int? journalEntryId,
      int debitAmount,
      int creditAmount,
      int balanceAfter,
      String? description,
      DateTime transactionDate,
      bool isReversal,
      int? reversedTransactionId,
      String status,
      int? createdBy,
      DateTime createdAt,
      String? notes});
}

/// @nodoc
class _$CustomerTransactionModelCopyWithImpl<$Res>
    implements $CustomerTransactionModelCopyWith<$Res> {
  _$CustomerTransactionModelCopyWithImpl(this._self, this._then);

  final CustomerTransactionModel _self;
  final $Res Function(CustomerTransactionModel) _then;

  /// Create a copy of CustomerTransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionNumber = null,
    Object? customerId = null,
    Object? transactionType = null,
    Object? sourceType = freezed,
    Object? sourceId = freezed,
    Object? referenceNumber = freezed,
    Object? journalEntryId = freezed,
    Object? debitAmount = null,
    Object? creditAmount = null,
    Object? balanceAfter = null,
    Object? description = freezed,
    Object? transactionDate = null,
    Object? isReversal = null,
    Object? reversedTransactionId = freezed,
    Object? status = null,
    Object? createdBy = freezed,
    Object? createdAt = null,
    Object? notes = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      transactionNumber: null == transactionNumber
          ? _self.transactionNumber
          : transactionNumber // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      transactionType: null == transactionType
          ? _self.transactionType
          : transactionType // ignore: cast_nullable_to_non_nullable
              as String,
      sourceType: freezed == sourceType
          ? _self.sourceType
          : sourceType // ignore: cast_nullable_to_non_nullable
              as String?,
      sourceId: freezed == sourceId
          ? _self.sourceId
          : sourceId // ignore: cast_nullable_to_non_nullable
              as int?,
      referenceNumber: freezed == referenceNumber
          ? _self.referenceNumber
          : referenceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      journalEntryId: freezed == journalEntryId
          ? _self.journalEntryId
          : journalEntryId // ignore: cast_nullable_to_non_nullable
              as int?,
      debitAmount: null == debitAmount
          ? _self.debitAmount
          : debitAmount // ignore: cast_nullable_to_non_nullable
              as int,
      creditAmount: null == creditAmount
          ? _self.creditAmount
          : creditAmount // ignore: cast_nullable_to_non_nullable
              as int,
      balanceAfter: null == balanceAfter
          ? _self.balanceAfter
          : balanceAfter // ignore: cast_nullable_to_non_nullable
              as int,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionDate: null == transactionDate
          ? _self.transactionDate
          : transactionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isReversal: null == isReversal
          ? _self.isReversal
          : isReversal // ignore: cast_nullable_to_non_nullable
              as bool,
      reversedTransactionId: freezed == reversedTransactionId
          ? _self.reversedTransactionId
          : reversedTransactionId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CustomerTransactionModel].
extension CustomerTransactionModelPatterns on CustomerTransactionModel {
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
    TResult Function(_CustomerTransactionModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CustomerTransactionModel() when $default != null:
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
    TResult Function(_CustomerTransactionModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerTransactionModel():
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
    TResult? Function(_CustomerTransactionModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerTransactionModel() when $default != null:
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
            String transactionNumber,
            int customerId,
            String transactionType,
            String? sourceType,
            int? sourceId,
            String? referenceNumber,
            int? journalEntryId,
            int debitAmount,
            int creditAmount,
            int balanceAfter,
            String? description,
            DateTime transactionDate,
            bool isReversal,
            int? reversedTransactionId,
            String status,
            int? createdBy,
            DateTime createdAt,
            String? notes)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CustomerTransactionModel() when $default != null:
        return $default(
            _that.id,
            _that.transactionNumber,
            _that.customerId,
            _that.transactionType,
            _that.sourceType,
            _that.sourceId,
            _that.referenceNumber,
            _that.journalEntryId,
            _that.debitAmount,
            _that.creditAmount,
            _that.balanceAfter,
            _that.description,
            _that.transactionDate,
            _that.isReversal,
            _that.reversedTransactionId,
            _that.status,
            _that.createdBy,
            _that.createdAt,
            _that.notes);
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
            String transactionNumber,
            int customerId,
            String transactionType,
            String? sourceType,
            int? sourceId,
            String? referenceNumber,
            int? journalEntryId,
            int debitAmount,
            int creditAmount,
            int balanceAfter,
            String? description,
            DateTime transactionDate,
            bool isReversal,
            int? reversedTransactionId,
            String status,
            int? createdBy,
            DateTime createdAt,
            String? notes)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerTransactionModel():
        return $default(
            _that.id,
            _that.transactionNumber,
            _that.customerId,
            _that.transactionType,
            _that.sourceType,
            _that.sourceId,
            _that.referenceNumber,
            _that.journalEntryId,
            _that.debitAmount,
            _that.creditAmount,
            _that.balanceAfter,
            _that.description,
            _that.transactionDate,
            _that.isReversal,
            _that.reversedTransactionId,
            _that.status,
            _that.createdBy,
            _that.createdAt,
            _that.notes);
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
            String transactionNumber,
            int customerId,
            String transactionType,
            String? sourceType,
            int? sourceId,
            String? referenceNumber,
            int? journalEntryId,
            int debitAmount,
            int creditAmount,
            int balanceAfter,
            String? description,
            DateTime transactionDate,
            bool isReversal,
            int? reversedTransactionId,
            String status,
            int? createdBy,
            DateTime createdAt,
            String? notes)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerTransactionModel() when $default != null:
        return $default(
            _that.id,
            _that.transactionNumber,
            _that.customerId,
            _that.transactionType,
            _that.sourceType,
            _that.sourceId,
            _that.referenceNumber,
            _that.journalEntryId,
            _that.debitAmount,
            _that.creditAmount,
            _that.balanceAfter,
            _that.description,
            _that.transactionDate,
            _that.isReversal,
            _that.reversedTransactionId,
            _that.status,
            _that.createdBy,
            _that.createdAt,
            _that.notes);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CustomerTransactionModel implements CustomerTransactionModel {
  const _CustomerTransactionModel(
      {required this.id,
      required this.transactionNumber,
      required this.customerId,
      required this.transactionType,
      this.sourceType,
      this.sourceId,
      this.referenceNumber,
      this.journalEntryId,
      required this.debitAmount,
      required this.creditAmount,
      required this.balanceAfter,
      this.description,
      required this.transactionDate,
      required this.isReversal,
      this.reversedTransactionId,
      required this.status,
      this.createdBy,
      required this.createdAt,
      this.notes});

  @override
  final int id;
  @override
  final String transactionNumber;
  @override
  final int customerId;
  @override
  final String transactionType;
  @override
  final String? sourceType;
  @override
  final int? sourceId;
  @override
  final String? referenceNumber;
  @override
  final int? journalEntryId;
  @override
  final int debitAmount;
  @override
  final int creditAmount;
  @override
  final int balanceAfter;
  @override
  final String? description;
  @override
  final DateTime transactionDate;
  @override
  final bool isReversal;
  @override
  final int? reversedTransactionId;
  @override
  final String status;
  @override
  final int? createdBy;
  @override
  final DateTime createdAt;
  @override
  final String? notes;

  /// Create a copy of CustomerTransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CustomerTransactionModelCopyWith<_CustomerTransactionModel> get copyWith =>
      __$CustomerTransactionModelCopyWithImpl<_CustomerTransactionModel>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CustomerTransactionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transactionNumber, transactionNumber) ||
                other.transactionNumber == transactionNumber) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.sourceType, sourceType) ||
                other.sourceType == sourceType) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId) &&
            (identical(other.referenceNumber, referenceNumber) ||
                other.referenceNumber == referenceNumber) &&
            (identical(other.journalEntryId, journalEntryId) ||
                other.journalEntryId == journalEntryId) &&
            (identical(other.debitAmount, debitAmount) ||
                other.debitAmount == debitAmount) &&
            (identical(other.creditAmount, creditAmount) ||
                other.creditAmount == creditAmount) &&
            (identical(other.balanceAfter, balanceAfter) ||
                other.balanceAfter == balanceAfter) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.transactionDate, transactionDate) ||
                other.transactionDate == transactionDate) &&
            (identical(other.isReversal, isReversal) ||
                other.isReversal == isReversal) &&
            (identical(other.reversedTransactionId, reversedTransactionId) ||
                other.reversedTransactionId == reversedTransactionId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        transactionNumber,
        customerId,
        transactionType,
        sourceType,
        sourceId,
        referenceNumber,
        journalEntryId,
        debitAmount,
        creditAmount,
        balanceAfter,
        description,
        transactionDate,
        isReversal,
        reversedTransactionId,
        status,
        createdBy,
        createdAt,
        notes
      ]);

  @override
  String toString() {
    return 'CustomerTransactionModel(id: $id, transactionNumber: $transactionNumber, customerId: $customerId, transactionType: $transactionType, sourceType: $sourceType, sourceId: $sourceId, referenceNumber: $referenceNumber, journalEntryId: $journalEntryId, debitAmount: $debitAmount, creditAmount: $creditAmount, balanceAfter: $balanceAfter, description: $description, transactionDate: $transactionDate, isReversal: $isReversal, reversedTransactionId: $reversedTransactionId, status: $status, createdBy: $createdBy, createdAt: $createdAt, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$CustomerTransactionModelCopyWith<$Res>
    implements $CustomerTransactionModelCopyWith<$Res> {
  factory _$CustomerTransactionModelCopyWith(_CustomerTransactionModel value,
          $Res Function(_CustomerTransactionModel) _then) =
      __$CustomerTransactionModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String transactionNumber,
      int customerId,
      String transactionType,
      String? sourceType,
      int? sourceId,
      String? referenceNumber,
      int? journalEntryId,
      int debitAmount,
      int creditAmount,
      int balanceAfter,
      String? description,
      DateTime transactionDate,
      bool isReversal,
      int? reversedTransactionId,
      String status,
      int? createdBy,
      DateTime createdAt,
      String? notes});
}

/// @nodoc
class __$CustomerTransactionModelCopyWithImpl<$Res>
    implements _$CustomerTransactionModelCopyWith<$Res> {
  __$CustomerTransactionModelCopyWithImpl(this._self, this._then);

  final _CustomerTransactionModel _self;
  final $Res Function(_CustomerTransactionModel) _then;

  /// Create a copy of CustomerTransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? transactionNumber = null,
    Object? customerId = null,
    Object? transactionType = null,
    Object? sourceType = freezed,
    Object? sourceId = freezed,
    Object? referenceNumber = freezed,
    Object? journalEntryId = freezed,
    Object? debitAmount = null,
    Object? creditAmount = null,
    Object? balanceAfter = null,
    Object? description = freezed,
    Object? transactionDate = null,
    Object? isReversal = null,
    Object? reversedTransactionId = freezed,
    Object? status = null,
    Object? createdBy = freezed,
    Object? createdAt = null,
    Object? notes = freezed,
  }) {
    return _then(_CustomerTransactionModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      transactionNumber: null == transactionNumber
          ? _self.transactionNumber
          : transactionNumber // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      transactionType: null == transactionType
          ? _self.transactionType
          : transactionType // ignore: cast_nullable_to_non_nullable
              as String,
      sourceType: freezed == sourceType
          ? _self.sourceType
          : sourceType // ignore: cast_nullable_to_non_nullable
              as String?,
      sourceId: freezed == sourceId
          ? _self.sourceId
          : sourceId // ignore: cast_nullable_to_non_nullable
              as int?,
      referenceNumber: freezed == referenceNumber
          ? _self.referenceNumber
          : referenceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      journalEntryId: freezed == journalEntryId
          ? _self.journalEntryId
          : journalEntryId // ignore: cast_nullable_to_non_nullable
              as int?,
      debitAmount: null == debitAmount
          ? _self.debitAmount
          : debitAmount // ignore: cast_nullable_to_non_nullable
              as int,
      creditAmount: null == creditAmount
          ? _self.creditAmount
          : creditAmount // ignore: cast_nullable_to_non_nullable
              as int,
      balanceAfter: null == balanceAfter
          ? _self.balanceAfter
          : balanceAfter // ignore: cast_nullable_to_non_nullable
              as int,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionDate: null == transactionDate
          ? _self.transactionDate
          : transactionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isReversal: null == isReversal
          ? _self.isReversal
          : isReversal // ignore: cast_nullable_to_non_nullable
              as bool,
      reversedTransactionId: freezed == reversedTransactionId
          ? _self.reversedTransactionId
          : reversedTransactionId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
