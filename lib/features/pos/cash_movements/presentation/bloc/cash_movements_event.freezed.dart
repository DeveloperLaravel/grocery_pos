// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_movements_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashMovementsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CashMovementsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CashMovementsEvent()';
  }
}

/// @nodoc
class $CashMovementsEventCopyWith<$Res> {
  $CashMovementsEventCopyWith(
      CashMovementsEvent _, $Res Function(CashMovementsEvent) __);
}

/// Adds pattern-matching-related methods to [CashMovementsEvent].
extension CashMovementsEventPatterns on CashMovementsEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadCashMovements value)? load,
    TResult Function(WatchCashMovements value)? watch,
    TResult Function(StopWatchingCashMovements value)? stopWatching,
    TResult Function(GetCashMovementById value)? getById,
    TResult Function(CashMovementsUpdated value)? updated,
    TResult Function(CreateCashMovement value)? create,
    TResult Function(CancelCashMovement value)? cancel,
    TResult Function(GetNetCashForShift value)? getNetCash,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashMovements() when load != null:
        return load(_that);
      case WatchCashMovements() when watch != null:
        return watch(_that);
      case StopWatchingCashMovements() when stopWatching != null:
        return stopWatching(_that);
      case GetCashMovementById() when getById != null:
        return getById(_that);
      case CashMovementsUpdated() when updated != null:
        return updated(_that);
      case CreateCashMovement() when create != null:
        return create(_that);
      case CancelCashMovement() when cancel != null:
        return cancel(_that);
      case GetNetCashForShift() when getNetCash != null:
        return getNetCash(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(LoadCashMovements value) load,
    required TResult Function(WatchCashMovements value) watch,
    required TResult Function(StopWatchingCashMovements value) stopWatching,
    required TResult Function(GetCashMovementById value) getById,
    required TResult Function(CashMovementsUpdated value) updated,
    required TResult Function(CreateCashMovement value) create,
    required TResult Function(CancelCashMovement value) cancel,
    required TResult Function(GetNetCashForShift value) getNetCash,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashMovements():
        return load(_that);
      case WatchCashMovements():
        return watch(_that);
      case StopWatchingCashMovements():
        return stopWatching(_that);
      case GetCashMovementById():
        return getById(_that);
      case CashMovementsUpdated():
        return updated(_that);
      case CreateCashMovement():
        return create(_that);
      case CancelCashMovement():
        return cancel(_that);
      case GetNetCashForShift():
        return getNetCash(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadCashMovements value)? load,
    TResult? Function(WatchCashMovements value)? watch,
    TResult? Function(StopWatchingCashMovements value)? stopWatching,
    TResult? Function(GetCashMovementById value)? getById,
    TResult? Function(CashMovementsUpdated value)? updated,
    TResult? Function(CreateCashMovement value)? create,
    TResult? Function(CancelCashMovement value)? cancel,
    TResult? Function(GetNetCashForShift value)? getNetCash,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashMovements() when load != null:
        return load(_that);
      case WatchCashMovements() when watch != null:
        return watch(_that);
      case StopWatchingCashMovements() when stopWatching != null:
        return stopWatching(_that);
      case GetCashMovementById() when getById != null:
        return getById(_that);
      case CashMovementsUpdated() when updated != null:
        return updated(_that);
      case CreateCashMovement() when create != null:
        return create(_that);
      case CancelCashMovement() when cancel != null:
        return cancel(_that);
      case GetNetCashForShift() when getNetCash != null:
        return getNetCash(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(CashMovementFilter filter)? load,
    TResult Function(CashMovementFilter filter)? watch,
    TResult Function()? stopWatching,
    TResult Function(int id)? getById,
    TResult Function(List<CashMovement> movements)? updated,
    TResult Function(
            int shiftId,
            int registerId,
            String movementNumber,
            String movementType,
            double amount,
            String reason,
            String? description,
            String? referenceType,
            int? referenceId,
            String paymentMethod,
            int? createdBy,
            DateTime? movementDate)?
        create,
    TResult Function(int movementId, String reason, int? cancelledBy)? cancel,
    TResult Function(int shiftId)? getNetCash,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashMovements() when load != null:
        return load(_that.filter);
      case WatchCashMovements() when watch != null:
        return watch(_that.filter);
      case StopWatchingCashMovements() when stopWatching != null:
        return stopWatching();
      case GetCashMovementById() when getById != null:
        return getById(_that.id);
      case CashMovementsUpdated() when updated != null:
        return updated(_that.movements);
      case CreateCashMovement() when create != null:
        return create(
            _that.shiftId,
            _that.registerId,
            _that.movementNumber,
            _that.movementType,
            _that.amount,
            _that.reason,
            _that.description,
            _that.referenceType,
            _that.referenceId,
            _that.paymentMethod,
            _that.createdBy,
            _that.movementDate);
      case CancelCashMovement() when cancel != null:
        return cancel(_that.movementId, _that.reason, _that.cancelledBy);
      case GetNetCashForShift() when getNetCash != null:
        return getNetCash(_that.shiftId);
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
  TResult when<TResult extends Object?>({
    required TResult Function(CashMovementFilter filter) load,
    required TResult Function(CashMovementFilter filter) watch,
    required TResult Function() stopWatching,
    required TResult Function(int id) getById,
    required TResult Function(List<CashMovement> movements) updated,
    required TResult Function(
            int shiftId,
            int registerId,
            String movementNumber,
            String movementType,
            double amount,
            String reason,
            String? description,
            String? referenceType,
            int? referenceId,
            String paymentMethod,
            int? createdBy,
            DateTime? movementDate)
        create,
    required TResult Function(int movementId, String reason, int? cancelledBy)
        cancel,
    required TResult Function(int shiftId) getNetCash,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashMovements():
        return load(_that.filter);
      case WatchCashMovements():
        return watch(_that.filter);
      case StopWatchingCashMovements():
        return stopWatching();
      case GetCashMovementById():
        return getById(_that.id);
      case CashMovementsUpdated():
        return updated(_that.movements);
      case CreateCashMovement():
        return create(
            _that.shiftId,
            _that.registerId,
            _that.movementNumber,
            _that.movementType,
            _that.amount,
            _that.reason,
            _that.description,
            _that.referenceType,
            _that.referenceId,
            _that.paymentMethod,
            _that.createdBy,
            _that.movementDate);
      case CancelCashMovement():
        return cancel(_that.movementId, _that.reason, _that.cancelledBy);
      case GetNetCashForShift():
        return getNetCash(_that.shiftId);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(CashMovementFilter filter)? load,
    TResult? Function(CashMovementFilter filter)? watch,
    TResult? Function()? stopWatching,
    TResult? Function(int id)? getById,
    TResult? Function(List<CashMovement> movements)? updated,
    TResult? Function(
            int shiftId,
            int registerId,
            String movementNumber,
            String movementType,
            double amount,
            String reason,
            String? description,
            String? referenceType,
            int? referenceId,
            String paymentMethod,
            int? createdBy,
            DateTime? movementDate)?
        create,
    TResult? Function(int movementId, String reason, int? cancelledBy)? cancel,
    TResult? Function(int shiftId)? getNetCash,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashMovements() when load != null:
        return load(_that.filter);
      case WatchCashMovements() when watch != null:
        return watch(_that.filter);
      case StopWatchingCashMovements() when stopWatching != null:
        return stopWatching();
      case GetCashMovementById() when getById != null:
        return getById(_that.id);
      case CashMovementsUpdated() when updated != null:
        return updated(_that.movements);
      case CreateCashMovement() when create != null:
        return create(
            _that.shiftId,
            _that.registerId,
            _that.movementNumber,
            _that.movementType,
            _that.amount,
            _that.reason,
            _that.description,
            _that.referenceType,
            _that.referenceId,
            _that.paymentMethod,
            _that.createdBy,
            _that.movementDate);
      case CancelCashMovement() when cancel != null:
        return cancel(_that.movementId, _that.reason, _that.cancelledBy);
      case GetNetCashForShift() when getNetCash != null:
        return getNetCash(_that.shiftId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadCashMovements implements CashMovementsEvent {
  const LoadCashMovements({this.filter = const CashMovementFilter()});

  @JsonKey()
  final CashMovementFilter filter;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCashMovementsCopyWith<LoadCashMovements> get copyWith =>
      _$LoadCashMovementsCopyWithImpl<LoadCashMovements>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCashMovements &&
            const DeepCollectionEquality().equals(other.filter, filter));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(filter));

  @override
  String toString() {
    return 'CashMovementsEvent.load(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $LoadCashMovementsCopyWith<$Res>
    implements $CashMovementsEventCopyWith<$Res> {
  factory $LoadCashMovementsCopyWith(
          LoadCashMovements value, $Res Function(LoadCashMovements) _then) =
      _$LoadCashMovementsCopyWithImpl;
  @useResult
  $Res call({CashMovementFilter filter});
}

/// @nodoc
class _$LoadCashMovementsCopyWithImpl<$Res>
    implements $LoadCashMovementsCopyWith<$Res> {
  _$LoadCashMovementsCopyWithImpl(this._self, this._then);

  final LoadCashMovements _self;
  final $Res Function(LoadCashMovements) _then;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = freezed,
  }) {
    return _then(LoadCashMovements(
      filter: freezed == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as CashMovementFilter,
    ));
  }
}

/// @nodoc

class WatchCashMovements implements CashMovementsEvent {
  const WatchCashMovements({this.filter = const CashMovementFilter()});

  @JsonKey()
  final CashMovementFilter filter;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchCashMovementsCopyWith<WatchCashMovements> get copyWith =>
      _$WatchCashMovementsCopyWithImpl<WatchCashMovements>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchCashMovements &&
            const DeepCollectionEquality().equals(other.filter, filter));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(filter));

  @override
  String toString() {
    return 'CashMovementsEvent.watch(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $WatchCashMovementsCopyWith<$Res>
    implements $CashMovementsEventCopyWith<$Res> {
  factory $WatchCashMovementsCopyWith(
          WatchCashMovements value, $Res Function(WatchCashMovements) _then) =
      _$WatchCashMovementsCopyWithImpl;
  @useResult
  $Res call({CashMovementFilter filter});
}

/// @nodoc
class _$WatchCashMovementsCopyWithImpl<$Res>
    implements $WatchCashMovementsCopyWith<$Res> {
  _$WatchCashMovementsCopyWithImpl(this._self, this._then);

  final WatchCashMovements _self;
  final $Res Function(WatchCashMovements) _then;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = freezed,
  }) {
    return _then(WatchCashMovements(
      filter: freezed == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as CashMovementFilter,
    ));
  }
}

/// @nodoc

class StopWatchingCashMovements implements CashMovementsEvent {
  const StopWatchingCashMovements();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StopWatchingCashMovements);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CashMovementsEvent.stopWatching()';
  }
}

/// @nodoc

class GetCashMovementById implements CashMovementsEvent {
  const GetCashMovementById({required this.id});

  final int id;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetCashMovementByIdCopyWith<GetCashMovementById> get copyWith =>
      _$GetCashMovementByIdCopyWithImpl<GetCashMovementById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetCashMovementById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'CashMovementsEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetCashMovementByIdCopyWith<$Res>
    implements $CashMovementsEventCopyWith<$Res> {
  factory $GetCashMovementByIdCopyWith(
          GetCashMovementById value, $Res Function(GetCashMovementById) _then) =
      _$GetCashMovementByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetCashMovementByIdCopyWithImpl<$Res>
    implements $GetCashMovementByIdCopyWith<$Res> {
  _$GetCashMovementByIdCopyWithImpl(this._self, this._then);

  final GetCashMovementById _self;
  final $Res Function(GetCashMovementById) _then;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetCashMovementById(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CashMovementsUpdated implements CashMovementsEvent {
  const CashMovementsUpdated({required final List<CashMovement> movements})
      : _movements = movements;

  final List<CashMovement> _movements;
  List<CashMovement> get movements {
    if (_movements is EqualUnmodifiableListView) return _movements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_movements);
  }

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashMovementsUpdatedCopyWith<CashMovementsUpdated> get copyWith =>
      _$CashMovementsUpdatedCopyWithImpl<CashMovementsUpdated>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashMovementsUpdated &&
            const DeepCollectionEquality()
                .equals(other._movements, _movements));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_movements));

  @override
  String toString() {
    return 'CashMovementsEvent.updated(movements: $movements)';
  }
}

/// @nodoc
abstract mixin class $CashMovementsUpdatedCopyWith<$Res>
    implements $CashMovementsEventCopyWith<$Res> {
  factory $CashMovementsUpdatedCopyWith(CashMovementsUpdated value,
          $Res Function(CashMovementsUpdated) _then) =
      _$CashMovementsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<CashMovement> movements});
}

/// @nodoc
class _$CashMovementsUpdatedCopyWithImpl<$Res>
    implements $CashMovementsUpdatedCopyWith<$Res> {
  _$CashMovementsUpdatedCopyWithImpl(this._self, this._then);

  final CashMovementsUpdated _self;
  final $Res Function(CashMovementsUpdated) _then;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? movements = null,
  }) {
    return _then(CashMovementsUpdated(
      movements: null == movements
          ? _self._movements
          : movements // ignore: cast_nullable_to_non_nullable
              as List<CashMovement>,
    ));
  }
}

/// @nodoc

class CreateCashMovement implements CashMovementsEvent {
  const CreateCashMovement(
      {required this.shiftId,
      required this.registerId,
      required this.movementNumber,
      required this.movementType,
      required this.amount,
      required this.reason,
      this.description,
      this.referenceType,
      this.referenceId,
      this.paymentMethod = 'cash',
      this.createdBy,
      this.movementDate});

  final int shiftId;
  final int registerId;
  final String movementNumber;
  final String movementType;
  final double amount;
  final String reason;
  final String? description;
  final String? referenceType;
  final int? referenceId;
  @JsonKey()
  final String paymentMethod;
  final int? createdBy;
  final DateTime? movementDate;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateCashMovementCopyWith<CreateCashMovement> get copyWith =>
      _$CreateCashMovementCopyWithImpl<CreateCashMovement>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateCashMovement &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.movementNumber, movementNumber) ||
                other.movementNumber == movementNumber) &&
            (identical(other.movementType, movementType) ||
                other.movementType == movementType) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.referenceType, referenceType) ||
                other.referenceType == referenceType) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.movementDate, movementDate) ||
                other.movementDate == movementDate));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      shiftId,
      registerId,
      movementNumber,
      movementType,
      amount,
      reason,
      description,
      referenceType,
      referenceId,
      paymentMethod,
      createdBy,
      movementDate);

  @override
  String toString() {
    return 'CashMovementsEvent.create(shiftId: $shiftId, registerId: $registerId, movementNumber: $movementNumber, movementType: $movementType, amount: $amount, reason: $reason, description: $description, referenceType: $referenceType, referenceId: $referenceId, paymentMethod: $paymentMethod, createdBy: $createdBy, movementDate: $movementDate)';
  }
}

/// @nodoc
abstract mixin class $CreateCashMovementCopyWith<$Res>
    implements $CashMovementsEventCopyWith<$Res> {
  factory $CreateCashMovementCopyWith(
          CreateCashMovement value, $Res Function(CreateCashMovement) _then) =
      _$CreateCashMovementCopyWithImpl;
  @useResult
  $Res call(
      {int shiftId,
      int registerId,
      String movementNumber,
      String movementType,
      double amount,
      String reason,
      String? description,
      String? referenceType,
      int? referenceId,
      String paymentMethod,
      int? createdBy,
      DateTime? movementDate});
}

/// @nodoc
class _$CreateCashMovementCopyWithImpl<$Res>
    implements $CreateCashMovementCopyWith<$Res> {
  _$CreateCashMovementCopyWithImpl(this._self, this._then);

  final CreateCashMovement _self;
  final $Res Function(CreateCashMovement) _then;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? shiftId = null,
    Object? registerId = null,
    Object? movementNumber = null,
    Object? movementType = null,
    Object? amount = null,
    Object? reason = null,
    Object? description = freezed,
    Object? referenceType = freezed,
    Object? referenceId = freezed,
    Object? paymentMethod = null,
    Object? createdBy = freezed,
    Object? movementDate = freezed,
  }) {
    return _then(CreateCashMovement(
      shiftId: null == shiftId
          ? _self.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int,
      registerId: null == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int,
      movementNumber: null == movementNumber
          ? _self.movementNumber
          : movementNumber // ignore: cast_nullable_to_non_nullable
              as String,
      movementType: null == movementType
          ? _self.movementType
          : movementType // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      reason: null == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      referenceType: freezed == referenceType
          ? _self.referenceType
          : referenceType // ignore: cast_nullable_to_non_nullable
              as String?,
      referenceId: freezed == referenceId
          ? _self.referenceId
          : referenceId // ignore: cast_nullable_to_non_nullable
              as int?,
      paymentMethod: null == paymentMethod
          ? _self.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      movementDate: freezed == movementDate
          ? _self.movementDate
          : movementDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class CancelCashMovement implements CashMovementsEvent {
  const CancelCashMovement(
      {required this.movementId, required this.reason, this.cancelledBy});

  final int movementId;
  final String reason;
  final int? cancelledBy;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelCashMovementCopyWith<CancelCashMovement> get copyWith =>
      _$CancelCashMovementCopyWithImpl<CancelCashMovement>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CancelCashMovement &&
            (identical(other.movementId, movementId) ||
                other.movementId == movementId) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.cancelledBy, cancelledBy) ||
                other.cancelledBy == cancelledBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, movementId, reason, cancelledBy);

  @override
  String toString() {
    return 'CashMovementsEvent.cancel(movementId: $movementId, reason: $reason, cancelledBy: $cancelledBy)';
  }
}

/// @nodoc
abstract mixin class $CancelCashMovementCopyWith<$Res>
    implements $CashMovementsEventCopyWith<$Res> {
  factory $CancelCashMovementCopyWith(
          CancelCashMovement value, $Res Function(CancelCashMovement) _then) =
      _$CancelCashMovementCopyWithImpl;
  @useResult
  $Res call({int movementId, String reason, int? cancelledBy});
}

/// @nodoc
class _$CancelCashMovementCopyWithImpl<$Res>
    implements $CancelCashMovementCopyWith<$Res> {
  _$CancelCashMovementCopyWithImpl(this._self, this._then);

  final CancelCashMovement _self;
  final $Res Function(CancelCashMovement) _then;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? movementId = null,
    Object? reason = null,
    Object? cancelledBy = freezed,
  }) {
    return _then(CancelCashMovement(
      movementId: null == movementId
          ? _self.movementId
          : movementId // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      cancelledBy: freezed == cancelledBy
          ? _self.cancelledBy
          : cancelledBy // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class GetNetCashForShift implements CashMovementsEvent {
  const GetNetCashForShift({required this.shiftId});

  final int shiftId;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetNetCashForShiftCopyWith<GetNetCashForShift> get copyWith =>
      _$GetNetCashForShiftCopyWithImpl<GetNetCashForShift>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetNetCashForShift &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, shiftId);

  @override
  String toString() {
    return 'CashMovementsEvent.getNetCash(shiftId: $shiftId)';
  }
}

/// @nodoc
abstract mixin class $GetNetCashForShiftCopyWith<$Res>
    implements $CashMovementsEventCopyWith<$Res> {
  factory $GetNetCashForShiftCopyWith(
          GetNetCashForShift value, $Res Function(GetNetCashForShift) _then) =
      _$GetNetCashForShiftCopyWithImpl;
  @useResult
  $Res call({int shiftId});
}

/// @nodoc
class _$GetNetCashForShiftCopyWithImpl<$Res>
    implements $GetNetCashForShiftCopyWith<$Res> {
  _$GetNetCashForShiftCopyWithImpl(this._self, this._then);

  final GetNetCashForShift _self;
  final $Res Function(GetNetCashForShift) _then;

  /// Create a copy of CashMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? shiftId = null,
  }) {
    return _then(GetNetCashForShift(
      shiftId: null == shiftId
          ? _self.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
