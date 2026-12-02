// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cashier_shifts_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashierShiftsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CashierShiftsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CashierShiftsEvent()';
  }
}

/// @nodoc
class $CashierShiftsEventCopyWith<$Res> {
  $CashierShiftsEventCopyWith(
      CashierShiftsEvent _, $Res Function(CashierShiftsEvent) __);
}

/// Adds pattern-matching-related methods to [CashierShiftsEvent].
extension CashierShiftsEventPatterns on CashierShiftsEvent {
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
    TResult Function(LoadCashierShifts value)? load,
    TResult Function(WatchCashierShifts value)? watch,
    TResult Function(StopWatchingCashierShifts value)? stopWatching,
    TResult Function(GetCashierShiftByIdEvent value)? getById,
    TResult Function(GetOpenShiftForRegisterEvent value)? getOpenForRegister,
    TResult Function(OpenCashierShiftEvent value)? open,
    TResult Function(CloseCashierShiftEvent value)? close,
    TResult Function(CancelCashierShiftEvent value)? cancel,
    TResult Function(CashierShiftsUpdated value)? updated,
    TResult Function(CashierShiftsWatchFailed value)? watchFailed,
    TResult Function(ClearCashierShiftsMessage value)? clearMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashierShifts() when load != null:
        return load(_that);
      case WatchCashierShifts() when watch != null:
        return watch(_that);
      case StopWatchingCashierShifts() when stopWatching != null:
        return stopWatching(_that);
      case GetCashierShiftByIdEvent() when getById != null:
        return getById(_that);
      case GetOpenShiftForRegisterEvent() when getOpenForRegister != null:
        return getOpenForRegister(_that);
      case OpenCashierShiftEvent() when open != null:
        return open(_that);
      case CloseCashierShiftEvent() when close != null:
        return close(_that);
      case CancelCashierShiftEvent() when cancel != null:
        return cancel(_that);
      case CashierShiftsUpdated() when updated != null:
        return updated(_that);
      case CashierShiftsWatchFailed() when watchFailed != null:
        return watchFailed(_that);
      case ClearCashierShiftsMessage() when clearMessage != null:
        return clearMessage(_that);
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
    required TResult Function(LoadCashierShifts value) load,
    required TResult Function(WatchCashierShifts value) watch,
    required TResult Function(StopWatchingCashierShifts value) stopWatching,
    required TResult Function(GetCashierShiftByIdEvent value) getById,
    required TResult Function(GetOpenShiftForRegisterEvent value)
        getOpenForRegister,
    required TResult Function(OpenCashierShiftEvent value) open,
    required TResult Function(CloseCashierShiftEvent value) close,
    required TResult Function(CancelCashierShiftEvent value) cancel,
    required TResult Function(CashierShiftsUpdated value) updated,
    required TResult Function(CashierShiftsWatchFailed value) watchFailed,
    required TResult Function(ClearCashierShiftsMessage value) clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashierShifts():
        return load(_that);
      case WatchCashierShifts():
        return watch(_that);
      case StopWatchingCashierShifts():
        return stopWatching(_that);
      case GetCashierShiftByIdEvent():
        return getById(_that);
      case GetOpenShiftForRegisterEvent():
        return getOpenForRegister(_that);
      case OpenCashierShiftEvent():
        return open(_that);
      case CloseCashierShiftEvent():
        return close(_that);
      case CancelCashierShiftEvent():
        return cancel(_that);
      case CashierShiftsUpdated():
        return updated(_that);
      case CashierShiftsWatchFailed():
        return watchFailed(_that);
      case ClearCashierShiftsMessage():
        return clearMessage(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadCashierShifts value)? load,
    TResult? Function(WatchCashierShifts value)? watch,
    TResult? Function(StopWatchingCashierShifts value)? stopWatching,
    TResult? Function(GetCashierShiftByIdEvent value)? getById,
    TResult? Function(GetOpenShiftForRegisterEvent value)? getOpenForRegister,
    TResult? Function(OpenCashierShiftEvent value)? open,
    TResult? Function(CloseCashierShiftEvent value)? close,
    TResult? Function(CancelCashierShiftEvent value)? cancel,
    TResult? Function(CashierShiftsUpdated value)? updated,
    TResult? Function(CashierShiftsWatchFailed value)? watchFailed,
    TResult? Function(ClearCashierShiftsMessage value)? clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashierShifts() when load != null:
        return load(_that);
      case WatchCashierShifts() when watch != null:
        return watch(_that);
      case StopWatchingCashierShifts() when stopWatching != null:
        return stopWatching(_that);
      case GetCashierShiftByIdEvent() when getById != null:
        return getById(_that);
      case GetOpenShiftForRegisterEvent() when getOpenForRegister != null:
        return getOpenForRegister(_that);
      case OpenCashierShiftEvent() when open != null:
        return open(_that);
      case CloseCashierShiftEvent() when close != null:
        return close(_that);
      case CancelCashierShiftEvent() when cancel != null:
        return cancel(_that);
      case CashierShiftsUpdated() when updated != null:
        return updated(_that);
      case CashierShiftsWatchFailed() when watchFailed != null:
        return watchFailed(_that);
      case ClearCashierShiftsMessage() when clearMessage != null:
        return clearMessage(_that);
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
    TResult Function(CashierShiftFilter filter)? load,
    TResult Function(CashierShiftFilter filter)? watch,
    TResult Function()? stopWatching,
    TResult Function(int id)? getById,
    TResult Function(int registerId)? getOpenForRegister,
    TResult Function(
            int registerId,
            int terminalId,
            int cashierId,
            String shiftNumber,
            double openingCash,
            int? openedBy,
            String? openingNote)?
        open,
    TResult Function(int shiftId, double countedCash, int? closedBy,
            String? closingNote)?
        close,
    TResult Function(int shiftId, String reason)? cancel,
    TResult Function(List<CashierShift> shifts)? updated,
    TResult Function(String message)? watchFailed,
    TResult Function()? clearMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashierShifts() when load != null:
        return load(_that.filter);
      case WatchCashierShifts() when watch != null:
        return watch(_that.filter);
      case StopWatchingCashierShifts() when stopWatching != null:
        return stopWatching();
      case GetCashierShiftByIdEvent() when getById != null:
        return getById(_that.id);
      case GetOpenShiftForRegisterEvent() when getOpenForRegister != null:
        return getOpenForRegister(_that.registerId);
      case OpenCashierShiftEvent() when open != null:
        return open(
            _that.registerId,
            _that.terminalId,
            _that.cashierId,
            _that.shiftNumber,
            _that.openingCash,
            _that.openedBy,
            _that.openingNote);
      case CloseCashierShiftEvent() when close != null:
        return close(_that.shiftId, _that.countedCash, _that.closedBy,
            _that.closingNote);
      case CancelCashierShiftEvent() when cancel != null:
        return cancel(_that.shiftId, _that.reason);
      case CashierShiftsUpdated() when updated != null:
        return updated(_that.shifts);
      case CashierShiftsWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case ClearCashierShiftsMessage() when clearMessage != null:
        return clearMessage();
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
    required TResult Function(CashierShiftFilter filter) load,
    required TResult Function(CashierShiftFilter filter) watch,
    required TResult Function() stopWatching,
    required TResult Function(int id) getById,
    required TResult Function(int registerId) getOpenForRegister,
    required TResult Function(
            int registerId,
            int terminalId,
            int cashierId,
            String shiftNumber,
            double openingCash,
            int? openedBy,
            String? openingNote)
        open,
    required TResult Function(
            int shiftId, double countedCash, int? closedBy, String? closingNote)
        close,
    required TResult Function(int shiftId, String reason) cancel,
    required TResult Function(List<CashierShift> shifts) updated,
    required TResult Function(String message) watchFailed,
    required TResult Function() clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashierShifts():
        return load(_that.filter);
      case WatchCashierShifts():
        return watch(_that.filter);
      case StopWatchingCashierShifts():
        return stopWatching();
      case GetCashierShiftByIdEvent():
        return getById(_that.id);
      case GetOpenShiftForRegisterEvent():
        return getOpenForRegister(_that.registerId);
      case OpenCashierShiftEvent():
        return open(
            _that.registerId,
            _that.terminalId,
            _that.cashierId,
            _that.shiftNumber,
            _that.openingCash,
            _that.openedBy,
            _that.openingNote);
      case CloseCashierShiftEvent():
        return close(_that.shiftId, _that.countedCash, _that.closedBy,
            _that.closingNote);
      case CancelCashierShiftEvent():
        return cancel(_that.shiftId, _that.reason);
      case CashierShiftsUpdated():
        return updated(_that.shifts);
      case CashierShiftsWatchFailed():
        return watchFailed(_that.message);
      case ClearCashierShiftsMessage():
        return clearMessage();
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(CashierShiftFilter filter)? load,
    TResult? Function(CashierShiftFilter filter)? watch,
    TResult? Function()? stopWatching,
    TResult? Function(int id)? getById,
    TResult? Function(int registerId)? getOpenForRegister,
    TResult? Function(
            int registerId,
            int terminalId,
            int cashierId,
            String shiftNumber,
            double openingCash,
            int? openedBy,
            String? openingNote)?
        open,
    TResult? Function(int shiftId, double countedCash, int? closedBy,
            String? closingNote)?
        close,
    TResult? Function(int shiftId, String reason)? cancel,
    TResult? Function(List<CashierShift> shifts)? updated,
    TResult? Function(String message)? watchFailed,
    TResult? Function()? clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashierShifts() when load != null:
        return load(_that.filter);
      case WatchCashierShifts() when watch != null:
        return watch(_that.filter);
      case StopWatchingCashierShifts() when stopWatching != null:
        return stopWatching();
      case GetCashierShiftByIdEvent() when getById != null:
        return getById(_that.id);
      case GetOpenShiftForRegisterEvent() when getOpenForRegister != null:
        return getOpenForRegister(_that.registerId);
      case OpenCashierShiftEvent() when open != null:
        return open(
            _that.registerId,
            _that.terminalId,
            _that.cashierId,
            _that.shiftNumber,
            _that.openingCash,
            _that.openedBy,
            _that.openingNote);
      case CloseCashierShiftEvent() when close != null:
        return close(_that.shiftId, _that.countedCash, _that.closedBy,
            _that.closingNote);
      case CancelCashierShiftEvent() when cancel != null:
        return cancel(_that.shiftId, _that.reason);
      case CashierShiftsUpdated() when updated != null:
        return updated(_that.shifts);
      case CashierShiftsWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case ClearCashierShiftsMessage() when clearMessage != null:
        return clearMessage();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadCashierShifts implements CashierShiftsEvent {
  const LoadCashierShifts({this.filter = const CashierShiftFilter()});

  @JsonKey()
  final CashierShiftFilter filter;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCashierShiftsCopyWith<LoadCashierShifts> get copyWith =>
      _$LoadCashierShiftsCopyWithImpl<LoadCashierShifts>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCashierShifts &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, filter);

  @override
  String toString() {
    return 'CashierShiftsEvent.load(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $LoadCashierShiftsCopyWith<$Res>
    implements $CashierShiftsEventCopyWith<$Res> {
  factory $LoadCashierShiftsCopyWith(
          LoadCashierShifts value, $Res Function(LoadCashierShifts) _then) =
      _$LoadCashierShiftsCopyWithImpl;
  @useResult
  $Res call({CashierShiftFilter filter});

  $CashierShiftFilterCopyWith<$Res> get filter;
}

/// @nodoc
class _$LoadCashierShiftsCopyWithImpl<$Res>
    implements $LoadCashierShiftsCopyWith<$Res> {
  _$LoadCashierShiftsCopyWithImpl(this._self, this._then);

  final LoadCashierShifts _self;
  final $Res Function(LoadCashierShifts) _then;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = null,
  }) {
    return _then(LoadCashierShifts(
      filter: null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as CashierShiftFilter,
    ));
  }

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashierShiftFilterCopyWith<$Res> get filter {
    return $CashierShiftFilterCopyWith<$Res>(_self.filter, (value) {
      return _then(_self.copyWith(filter: value));
    });
  }
}

/// @nodoc

class WatchCashierShifts implements CashierShiftsEvent {
  const WatchCashierShifts({this.filter = const CashierShiftFilter()});

  @JsonKey()
  final CashierShiftFilter filter;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchCashierShiftsCopyWith<WatchCashierShifts> get copyWith =>
      _$WatchCashierShiftsCopyWithImpl<WatchCashierShifts>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchCashierShifts &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, filter);

  @override
  String toString() {
    return 'CashierShiftsEvent.watch(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $WatchCashierShiftsCopyWith<$Res>
    implements $CashierShiftsEventCopyWith<$Res> {
  factory $WatchCashierShiftsCopyWith(
          WatchCashierShifts value, $Res Function(WatchCashierShifts) _then) =
      _$WatchCashierShiftsCopyWithImpl;
  @useResult
  $Res call({CashierShiftFilter filter});

  $CashierShiftFilterCopyWith<$Res> get filter;
}

/// @nodoc
class _$WatchCashierShiftsCopyWithImpl<$Res>
    implements $WatchCashierShiftsCopyWith<$Res> {
  _$WatchCashierShiftsCopyWithImpl(this._self, this._then);

  final WatchCashierShifts _self;
  final $Res Function(WatchCashierShifts) _then;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = null,
  }) {
    return _then(WatchCashierShifts(
      filter: null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as CashierShiftFilter,
    ));
  }

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashierShiftFilterCopyWith<$Res> get filter {
    return $CashierShiftFilterCopyWith<$Res>(_self.filter, (value) {
      return _then(_self.copyWith(filter: value));
    });
  }
}

/// @nodoc

class StopWatchingCashierShifts implements CashierShiftsEvent {
  const StopWatchingCashierShifts();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StopWatchingCashierShifts);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CashierShiftsEvent.stopWatching()';
  }
}

/// @nodoc

class GetCashierShiftByIdEvent implements CashierShiftsEvent {
  const GetCashierShiftByIdEvent({required this.id});

  final int id;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetCashierShiftByIdEventCopyWith<GetCashierShiftByIdEvent> get copyWith =>
      _$GetCashierShiftByIdEventCopyWithImpl<GetCashierShiftByIdEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetCashierShiftByIdEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'CashierShiftsEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetCashierShiftByIdEventCopyWith<$Res>
    implements $CashierShiftsEventCopyWith<$Res> {
  factory $GetCashierShiftByIdEventCopyWith(GetCashierShiftByIdEvent value,
          $Res Function(GetCashierShiftByIdEvent) _then) =
      _$GetCashierShiftByIdEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetCashierShiftByIdEventCopyWithImpl<$Res>
    implements $GetCashierShiftByIdEventCopyWith<$Res> {
  _$GetCashierShiftByIdEventCopyWithImpl(this._self, this._then);

  final GetCashierShiftByIdEvent _self;
  final $Res Function(GetCashierShiftByIdEvent) _then;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetCashierShiftByIdEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetOpenShiftForRegisterEvent implements CashierShiftsEvent {
  const GetOpenShiftForRegisterEvent({required this.registerId});

  final int registerId;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetOpenShiftForRegisterEventCopyWith<GetOpenShiftForRegisterEvent>
      get copyWith => _$GetOpenShiftForRegisterEventCopyWithImpl<
          GetOpenShiftForRegisterEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetOpenShiftForRegisterEvent &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, registerId);

  @override
  String toString() {
    return 'CashierShiftsEvent.getOpenForRegister(registerId: $registerId)';
  }
}

/// @nodoc
abstract mixin class $GetOpenShiftForRegisterEventCopyWith<$Res>
    implements $CashierShiftsEventCopyWith<$Res> {
  factory $GetOpenShiftForRegisterEventCopyWith(
          GetOpenShiftForRegisterEvent value,
          $Res Function(GetOpenShiftForRegisterEvent) _then) =
      _$GetOpenShiftForRegisterEventCopyWithImpl;
  @useResult
  $Res call({int registerId});
}

/// @nodoc
class _$GetOpenShiftForRegisterEventCopyWithImpl<$Res>
    implements $GetOpenShiftForRegisterEventCopyWith<$Res> {
  _$GetOpenShiftForRegisterEventCopyWithImpl(this._self, this._then);

  final GetOpenShiftForRegisterEvent _self;
  final $Res Function(GetOpenShiftForRegisterEvent) _then;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? registerId = null,
  }) {
    return _then(GetOpenShiftForRegisterEvent(
      registerId: null == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class OpenCashierShiftEvent implements CashierShiftsEvent {
  const OpenCashierShiftEvent(
      {required this.registerId,
      required this.terminalId,
      required this.cashierId,
      required this.shiftNumber,
      required this.openingCash,
      this.openedBy,
      this.openingNote});

  final int registerId;
  final int terminalId;
  final int cashierId;
  final String shiftNumber;
  final double openingCash;
  final int? openedBy;
  final String? openingNote;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OpenCashierShiftEventCopyWith<OpenCashierShiftEvent> get copyWith =>
      _$OpenCashierShiftEventCopyWithImpl<OpenCashierShiftEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OpenCashierShiftEvent &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId) &&
            (identical(other.shiftNumber, shiftNumber) ||
                other.shiftNumber == shiftNumber) &&
            (identical(other.openingCash, openingCash) ||
                other.openingCash == openingCash) &&
            (identical(other.openedBy, openedBy) ||
                other.openedBy == openedBy) &&
            (identical(other.openingNote, openingNote) ||
                other.openingNote == openingNote));
  }

  @override
  int get hashCode => Object.hash(runtimeType, registerId, terminalId,
      cashierId, shiftNumber, openingCash, openedBy, openingNote);

  @override
  String toString() {
    return 'CashierShiftsEvent.open(registerId: $registerId, terminalId: $terminalId, cashierId: $cashierId, shiftNumber: $shiftNumber, openingCash: $openingCash, openedBy: $openedBy, openingNote: $openingNote)';
  }
}

/// @nodoc
abstract mixin class $OpenCashierShiftEventCopyWith<$Res>
    implements $CashierShiftsEventCopyWith<$Res> {
  factory $OpenCashierShiftEventCopyWith(OpenCashierShiftEvent value,
          $Res Function(OpenCashierShiftEvent) _then) =
      _$OpenCashierShiftEventCopyWithImpl;
  @useResult
  $Res call(
      {int registerId,
      int terminalId,
      int cashierId,
      String shiftNumber,
      double openingCash,
      int? openedBy,
      String? openingNote});
}

/// @nodoc
class _$OpenCashierShiftEventCopyWithImpl<$Res>
    implements $OpenCashierShiftEventCopyWith<$Res> {
  _$OpenCashierShiftEventCopyWithImpl(this._self, this._then);

  final OpenCashierShiftEvent _self;
  final $Res Function(OpenCashierShiftEvent) _then;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? registerId = null,
    Object? terminalId = null,
    Object? cashierId = null,
    Object? shiftNumber = null,
    Object? openingCash = null,
    Object? openedBy = freezed,
    Object? openingNote = freezed,
  }) {
    return _then(OpenCashierShiftEvent(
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
      openingCash: null == openingCash
          ? _self.openingCash
          : openingCash // ignore: cast_nullable_to_non_nullable
              as double,
      openedBy: freezed == openedBy
          ? _self.openedBy
          : openedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      openingNote: freezed == openingNote
          ? _self.openingNote
          : openingNote // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class CloseCashierShiftEvent implements CashierShiftsEvent {
  const CloseCashierShiftEvent(
      {required this.shiftId,
      required this.countedCash,
      this.closedBy,
      this.closingNote});

  final int shiftId;
  final double countedCash;
  final int? closedBy;
  final String? closingNote;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CloseCashierShiftEventCopyWith<CloseCashierShiftEvent> get copyWith =>
      _$CloseCashierShiftEventCopyWithImpl<CloseCashierShiftEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CloseCashierShiftEvent &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            (identical(other.countedCash, countedCash) ||
                other.countedCash == countedCash) &&
            (identical(other.closedBy, closedBy) ||
                other.closedBy == closedBy) &&
            (identical(other.closingNote, closingNote) ||
                other.closingNote == closingNote));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, shiftId, countedCash, closedBy, closingNote);

  @override
  String toString() {
    return 'CashierShiftsEvent.close(shiftId: $shiftId, countedCash: $countedCash, closedBy: $closedBy, closingNote: $closingNote)';
  }
}

/// @nodoc
abstract mixin class $CloseCashierShiftEventCopyWith<$Res>
    implements $CashierShiftsEventCopyWith<$Res> {
  factory $CloseCashierShiftEventCopyWith(CloseCashierShiftEvent value,
          $Res Function(CloseCashierShiftEvent) _then) =
      _$CloseCashierShiftEventCopyWithImpl;
  @useResult
  $Res call(
      {int shiftId, double countedCash, int? closedBy, String? closingNote});
}

/// @nodoc
class _$CloseCashierShiftEventCopyWithImpl<$Res>
    implements $CloseCashierShiftEventCopyWith<$Res> {
  _$CloseCashierShiftEventCopyWithImpl(this._self, this._then);

  final CloseCashierShiftEvent _self;
  final $Res Function(CloseCashierShiftEvent) _then;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? shiftId = null,
    Object? countedCash = null,
    Object? closedBy = freezed,
    Object? closingNote = freezed,
  }) {
    return _then(CloseCashierShiftEvent(
      shiftId: null == shiftId
          ? _self.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int,
      countedCash: null == countedCash
          ? _self.countedCash
          : countedCash // ignore: cast_nullable_to_non_nullable
              as double,
      closedBy: freezed == closedBy
          ? _self.closedBy
          : closedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      closingNote: freezed == closingNote
          ? _self.closingNote
          : closingNote // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class CancelCashierShiftEvent implements CashierShiftsEvent {
  const CancelCashierShiftEvent({required this.shiftId, required this.reason});

  final int shiftId;
  final String reason;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelCashierShiftEventCopyWith<CancelCashierShiftEvent> get copyWith =>
      _$CancelCashierShiftEventCopyWithImpl<CancelCashierShiftEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CancelCashierShiftEvent &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, shiftId, reason);

  @override
  String toString() {
    return 'CashierShiftsEvent.cancel(shiftId: $shiftId, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $CancelCashierShiftEventCopyWith<$Res>
    implements $CashierShiftsEventCopyWith<$Res> {
  factory $CancelCashierShiftEventCopyWith(CancelCashierShiftEvent value,
          $Res Function(CancelCashierShiftEvent) _then) =
      _$CancelCashierShiftEventCopyWithImpl;
  @useResult
  $Res call({int shiftId, String reason});
}

/// @nodoc
class _$CancelCashierShiftEventCopyWithImpl<$Res>
    implements $CancelCashierShiftEventCopyWith<$Res> {
  _$CancelCashierShiftEventCopyWithImpl(this._self, this._then);

  final CancelCashierShiftEvent _self;
  final $Res Function(CancelCashierShiftEvent) _then;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? shiftId = null,
    Object? reason = null,
  }) {
    return _then(CancelCashierShiftEvent(
      shiftId: null == shiftId
          ? _self.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CashierShiftsUpdated implements CashierShiftsEvent {
  const CashierShiftsUpdated({required final List<CashierShift> shifts})
      : _shifts = shifts;

  final List<CashierShift> _shifts;
  List<CashierShift> get shifts {
    if (_shifts is EqualUnmodifiableListView) return _shifts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_shifts);
  }

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashierShiftsUpdatedCopyWith<CashierShiftsUpdated> get copyWith =>
      _$CashierShiftsUpdatedCopyWithImpl<CashierShiftsUpdated>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashierShiftsUpdated &&
            const DeepCollectionEquality().equals(other._shifts, _shifts));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_shifts));

  @override
  String toString() {
    return 'CashierShiftsEvent.updated(shifts: $shifts)';
  }
}

/// @nodoc
abstract mixin class $CashierShiftsUpdatedCopyWith<$Res>
    implements $CashierShiftsEventCopyWith<$Res> {
  factory $CashierShiftsUpdatedCopyWith(CashierShiftsUpdated value,
          $Res Function(CashierShiftsUpdated) _then) =
      _$CashierShiftsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<CashierShift> shifts});
}

/// @nodoc
class _$CashierShiftsUpdatedCopyWithImpl<$Res>
    implements $CashierShiftsUpdatedCopyWith<$Res> {
  _$CashierShiftsUpdatedCopyWithImpl(this._self, this._then);

  final CashierShiftsUpdated _self;
  final $Res Function(CashierShiftsUpdated) _then;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? shifts = null,
  }) {
    return _then(CashierShiftsUpdated(
      shifts: null == shifts
          ? _self._shifts
          : shifts // ignore: cast_nullable_to_non_nullable
              as List<CashierShift>,
    ));
  }
}

/// @nodoc

class CashierShiftsWatchFailed implements CashierShiftsEvent {
  const CashierShiftsWatchFailed({required this.message});

  final String message;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashierShiftsWatchFailedCopyWith<CashierShiftsWatchFailed> get copyWith =>
      _$CashierShiftsWatchFailedCopyWithImpl<CashierShiftsWatchFailed>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashierShiftsWatchFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CashierShiftsEvent.watchFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CashierShiftsWatchFailedCopyWith<$Res>
    implements $CashierShiftsEventCopyWith<$Res> {
  factory $CashierShiftsWatchFailedCopyWith(CashierShiftsWatchFailed value,
          $Res Function(CashierShiftsWatchFailed) _then) =
      _$CashierShiftsWatchFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CashierShiftsWatchFailedCopyWithImpl<$Res>
    implements $CashierShiftsWatchFailedCopyWith<$Res> {
  _$CashierShiftsWatchFailedCopyWithImpl(this._self, this._then);

  final CashierShiftsWatchFailed _self;
  final $Res Function(CashierShiftsWatchFailed) _then;

  /// Create a copy of CashierShiftsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CashierShiftsWatchFailed(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ClearCashierShiftsMessage implements CashierShiftsEvent {
  const ClearCashierShiftsMessage();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClearCashierShiftsMessage);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CashierShiftsEvent.clearMessage()';
  }
}

// dart format on
