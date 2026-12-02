// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_registers_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashRegistersEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CashRegistersEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CashRegistersEvent()';
  }
}

/// @nodoc
class $CashRegistersEventCopyWith<$Res> {
  $CashRegistersEventCopyWith(
      CashRegistersEvent _, $Res Function(CashRegistersEvent) __);
}

/// Adds pattern-matching-related methods to [CashRegistersEvent].
extension CashRegistersEventPatterns on CashRegistersEvent {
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
    TResult Function(LoadCashRegisters value)? load,
    TResult Function(RegistersUpdated value)? registersUpdated,
    TResult Function(WatchRegistersFailed value)? watchFailed,
    TResult Function(WatchCashRegisters value)? watch,
    TResult Function(GetCashRegisterById value)? getById,
    TResult Function(CreateCashRegister value)? create,
    TResult Function(UpdateCashRegister value)? update,
    TResult Function(SetCashRegisterActive value)? setActive,
    TResult Function(SetDefaultCashRegister value)? setDefault,
    TResult Function(DeleteCashRegister value)? delete,
    TResult Function(StopWatchingCashRegisters value)? stopWatching,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashRegisters() when load != null:
        return load(_that);
      case RegistersUpdated() when registersUpdated != null:
        return registersUpdated(_that);
      case WatchRegistersFailed() when watchFailed != null:
        return watchFailed(_that);
      case WatchCashRegisters() when watch != null:
        return watch(_that);
      case GetCashRegisterById() when getById != null:
        return getById(_that);
      case CreateCashRegister() when create != null:
        return create(_that);
      case UpdateCashRegister() when update != null:
        return update(_that);
      case SetCashRegisterActive() when setActive != null:
        return setActive(_that);
      case SetDefaultCashRegister() when setDefault != null:
        return setDefault(_that);
      case DeleteCashRegister() when delete != null:
        return delete(_that);
      case StopWatchingCashRegisters() when stopWatching != null:
        return stopWatching(_that);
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
    required TResult Function(LoadCashRegisters value) load,
    required TResult Function(RegistersUpdated value) registersUpdated,
    required TResult Function(WatchRegistersFailed value) watchFailed,
    required TResult Function(WatchCashRegisters value) watch,
    required TResult Function(GetCashRegisterById value) getById,
    required TResult Function(CreateCashRegister value) create,
    required TResult Function(UpdateCashRegister value) update,
    required TResult Function(SetCashRegisterActive value) setActive,
    required TResult Function(SetDefaultCashRegister value) setDefault,
    required TResult Function(DeleteCashRegister value) delete,
    required TResult Function(StopWatchingCashRegisters value) stopWatching,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashRegisters():
        return load(_that);
      case RegistersUpdated():
        return registersUpdated(_that);
      case WatchRegistersFailed():
        return watchFailed(_that);
      case WatchCashRegisters():
        return watch(_that);
      case GetCashRegisterById():
        return getById(_that);
      case CreateCashRegister():
        return create(_that);
      case UpdateCashRegister():
        return update(_that);
      case SetCashRegisterActive():
        return setActive(_that);
      case SetDefaultCashRegister():
        return setDefault(_that);
      case DeleteCashRegister():
        return delete(_that);
      case StopWatchingCashRegisters():
        return stopWatching(_that);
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
    TResult? Function(LoadCashRegisters value)? load,
    TResult? Function(RegistersUpdated value)? registersUpdated,
    TResult? Function(WatchRegistersFailed value)? watchFailed,
    TResult? Function(WatchCashRegisters value)? watch,
    TResult? Function(GetCashRegisterById value)? getById,
    TResult? Function(CreateCashRegister value)? create,
    TResult? Function(UpdateCashRegister value)? update,
    TResult? Function(SetCashRegisterActive value)? setActive,
    TResult? Function(SetDefaultCashRegister value)? setDefault,
    TResult? Function(DeleteCashRegister value)? delete,
    TResult? Function(StopWatchingCashRegisters value)? stopWatching,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashRegisters() when load != null:
        return load(_that);
      case RegistersUpdated() when registersUpdated != null:
        return registersUpdated(_that);
      case WatchRegistersFailed() when watchFailed != null:
        return watchFailed(_that);
      case WatchCashRegisters() when watch != null:
        return watch(_that);
      case GetCashRegisterById() when getById != null:
        return getById(_that);
      case CreateCashRegister() when create != null:
        return create(_that);
      case UpdateCashRegister() when update != null:
        return update(_that);
      case SetCashRegisterActive() when setActive != null:
        return setActive(_that);
      case SetDefaultCashRegister() when setDefault != null:
        return setDefault(_that);
      case DeleteCashRegister() when delete != null:
        return delete(_that);
      case StopWatchingCashRegisters() when stopWatching != null:
        return stopWatching(_that);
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
    TResult Function(int? storeId, int? terminalId, bool activeOnly)? load,
    TResult Function(List<CashRegister> registers)? registersUpdated,
    TResult Function(String message)? watchFailed,
    TResult Function(int? storeId, int? terminalId, bool activeOnly)? watch,
    TResult Function(int id)? getById,
    TResult Function(CashRegister register)? create,
    TResult Function(CashRegister register)? update,
    TResult Function(int id, bool isActive)? setActive,
    TResult Function(int terminalId, int registerId)? setDefault,
    TResult Function(int id)? delete,
    TResult Function()? stopWatching,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashRegisters() when load != null:
        return load(_that.storeId, _that.terminalId, _that.activeOnly);
      case RegistersUpdated() when registersUpdated != null:
        return registersUpdated(_that.registers);
      case WatchRegistersFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case WatchCashRegisters() when watch != null:
        return watch(_that.storeId, _that.terminalId, _that.activeOnly);
      case GetCashRegisterById() when getById != null:
        return getById(_that.id);
      case CreateCashRegister() when create != null:
        return create(_that.register);
      case UpdateCashRegister() when update != null:
        return update(_that.register);
      case SetCashRegisterActive() when setActive != null:
        return setActive(_that.id, _that.isActive);
      case SetDefaultCashRegister() when setDefault != null:
        return setDefault(_that.terminalId, _that.registerId);
      case DeleteCashRegister() when delete != null:
        return delete(_that.id);
      case StopWatchingCashRegisters() when stopWatching != null:
        return stopWatching();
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
    required TResult Function(int? storeId, int? terminalId, bool activeOnly)
        load,
    required TResult Function(List<CashRegister> registers) registersUpdated,
    required TResult Function(String message) watchFailed,
    required TResult Function(int? storeId, int? terminalId, bool activeOnly)
        watch,
    required TResult Function(int id) getById,
    required TResult Function(CashRegister register) create,
    required TResult Function(CashRegister register) update,
    required TResult Function(int id, bool isActive) setActive,
    required TResult Function(int terminalId, int registerId) setDefault,
    required TResult Function(int id) delete,
    required TResult Function() stopWatching,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashRegisters():
        return load(_that.storeId, _that.terminalId, _that.activeOnly);
      case RegistersUpdated():
        return registersUpdated(_that.registers);
      case WatchRegistersFailed():
        return watchFailed(_that.message);
      case WatchCashRegisters():
        return watch(_that.storeId, _that.terminalId, _that.activeOnly);
      case GetCashRegisterById():
        return getById(_that.id);
      case CreateCashRegister():
        return create(_that.register);
      case UpdateCashRegister():
        return update(_that.register);
      case SetCashRegisterActive():
        return setActive(_that.id, _that.isActive);
      case SetDefaultCashRegister():
        return setDefault(_that.terminalId, _that.registerId);
      case DeleteCashRegister():
        return delete(_that.id);
      case StopWatchingCashRegisters():
        return stopWatching();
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
    TResult? Function(int? storeId, int? terminalId, bool activeOnly)? load,
    TResult? Function(List<CashRegister> registers)? registersUpdated,
    TResult? Function(String message)? watchFailed,
    TResult? Function(int? storeId, int? terminalId, bool activeOnly)? watch,
    TResult? Function(int id)? getById,
    TResult? Function(CashRegister register)? create,
    TResult? Function(CashRegister register)? update,
    TResult? Function(int id, bool isActive)? setActive,
    TResult? Function(int terminalId, int registerId)? setDefault,
    TResult? Function(int id)? delete,
    TResult? Function()? stopWatching,
  }) {
    final _that = this;
    switch (_that) {
      case LoadCashRegisters() when load != null:
        return load(_that.storeId, _that.terminalId, _that.activeOnly);
      case RegistersUpdated() when registersUpdated != null:
        return registersUpdated(_that.registers);
      case WatchRegistersFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case WatchCashRegisters() when watch != null:
        return watch(_that.storeId, _that.terminalId, _that.activeOnly);
      case GetCashRegisterById() when getById != null:
        return getById(_that.id);
      case CreateCashRegister() when create != null:
        return create(_that.register);
      case UpdateCashRegister() when update != null:
        return update(_that.register);
      case SetCashRegisterActive() when setActive != null:
        return setActive(_that.id, _that.isActive);
      case SetDefaultCashRegister() when setDefault != null:
        return setDefault(_that.terminalId, _that.registerId);
      case DeleteCashRegister() when delete != null:
        return delete(_that.id);
      case StopWatchingCashRegisters() when stopWatching != null:
        return stopWatching();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadCashRegisters implements CashRegistersEvent {
  const LoadCashRegisters(
      {this.storeId, this.terminalId, this.activeOnly = false});

  final int? storeId;
  final int? terminalId;
  @JsonKey()
  final bool activeOnly;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCashRegistersCopyWith<LoadCashRegisters> get copyWith =>
      _$LoadCashRegistersCopyWithImpl<LoadCashRegisters>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCashRegisters &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, terminalId, activeOnly);

  @override
  String toString() {
    return 'CashRegistersEvent.load(storeId: $storeId, terminalId: $terminalId, activeOnly: $activeOnly)';
  }
}

/// @nodoc
abstract mixin class $LoadCashRegistersCopyWith<$Res>
    implements $CashRegistersEventCopyWith<$Res> {
  factory $LoadCashRegistersCopyWith(
          LoadCashRegisters value, $Res Function(LoadCashRegisters) _then) =
      _$LoadCashRegistersCopyWithImpl;
  @useResult
  $Res call({int? storeId, int? terminalId, bool activeOnly});
}

/// @nodoc
class _$LoadCashRegistersCopyWithImpl<$Res>
    implements $LoadCashRegistersCopyWith<$Res> {
  _$LoadCashRegistersCopyWithImpl(this._self, this._then);

  final LoadCashRegisters _self;
  final $Res Function(LoadCashRegisters) _then;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = freezed,
    Object? terminalId = freezed,
    Object? activeOnly = null,
  }) {
    return _then(LoadCashRegisters(
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
      terminalId: freezed == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int?,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class RegistersUpdated implements CashRegistersEvent {
  const RegistersUpdated({required final List<CashRegister> registers})
      : _registers = registers;

  final List<CashRegister> _registers;
  List<CashRegister> get registers {
    if (_registers is EqualUnmodifiableListView) return _registers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_registers);
  }

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RegistersUpdatedCopyWith<RegistersUpdated> get copyWith =>
      _$RegistersUpdatedCopyWithImpl<RegistersUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RegistersUpdated &&
            const DeepCollectionEquality()
                .equals(other._registers, _registers));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_registers));

  @override
  String toString() {
    return 'CashRegistersEvent.registersUpdated(registers: $registers)';
  }
}

/// @nodoc
abstract mixin class $RegistersUpdatedCopyWith<$Res>
    implements $CashRegistersEventCopyWith<$Res> {
  factory $RegistersUpdatedCopyWith(
          RegistersUpdated value, $Res Function(RegistersUpdated) _then) =
      _$RegistersUpdatedCopyWithImpl;
  @useResult
  $Res call({List<CashRegister> registers});
}

/// @nodoc
class _$RegistersUpdatedCopyWithImpl<$Res>
    implements $RegistersUpdatedCopyWith<$Res> {
  _$RegistersUpdatedCopyWithImpl(this._self, this._then);

  final RegistersUpdated _self;
  final $Res Function(RegistersUpdated) _then;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? registers = null,
  }) {
    return _then(RegistersUpdated(
      registers: null == registers
          ? _self._registers
          : registers // ignore: cast_nullable_to_non_nullable
              as List<CashRegister>,
    ));
  }
}

/// @nodoc

class WatchRegistersFailed implements CashRegistersEvent {
  const WatchRegistersFailed({required this.message});

  final String message;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchRegistersFailedCopyWith<WatchRegistersFailed> get copyWith =>
      _$WatchRegistersFailedCopyWithImpl<WatchRegistersFailed>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchRegistersFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CashRegistersEvent.watchFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $WatchRegistersFailedCopyWith<$Res>
    implements $CashRegistersEventCopyWith<$Res> {
  factory $WatchRegistersFailedCopyWith(WatchRegistersFailed value,
          $Res Function(WatchRegistersFailed) _then) =
      _$WatchRegistersFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$WatchRegistersFailedCopyWithImpl<$Res>
    implements $WatchRegistersFailedCopyWith<$Res> {
  _$WatchRegistersFailedCopyWithImpl(this._self, this._then);

  final WatchRegistersFailed _self;
  final $Res Function(WatchRegistersFailed) _then;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(WatchRegistersFailed(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class WatchCashRegisters implements CashRegistersEvent {
  const WatchCashRegisters(
      {this.storeId, this.terminalId, this.activeOnly = false});

  final int? storeId;
  final int? terminalId;
  @JsonKey()
  final bool activeOnly;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchCashRegistersCopyWith<WatchCashRegisters> get copyWith =>
      _$WatchCashRegistersCopyWithImpl<WatchCashRegisters>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchCashRegisters &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, terminalId, activeOnly);

  @override
  String toString() {
    return 'CashRegistersEvent.watch(storeId: $storeId, terminalId: $terminalId, activeOnly: $activeOnly)';
  }
}

/// @nodoc
abstract mixin class $WatchCashRegistersCopyWith<$Res>
    implements $CashRegistersEventCopyWith<$Res> {
  factory $WatchCashRegistersCopyWith(
          WatchCashRegisters value, $Res Function(WatchCashRegisters) _then) =
      _$WatchCashRegistersCopyWithImpl;
  @useResult
  $Res call({int? storeId, int? terminalId, bool activeOnly});
}

/// @nodoc
class _$WatchCashRegistersCopyWithImpl<$Res>
    implements $WatchCashRegistersCopyWith<$Res> {
  _$WatchCashRegistersCopyWithImpl(this._self, this._then);

  final WatchCashRegisters _self;
  final $Res Function(WatchCashRegisters) _then;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = freezed,
    Object? terminalId = freezed,
    Object? activeOnly = null,
  }) {
    return _then(WatchCashRegisters(
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
      terminalId: freezed == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int?,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class GetCashRegisterById implements CashRegistersEvent {
  const GetCashRegisterById({required this.id});

  final int id;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetCashRegisterByIdCopyWith<GetCashRegisterById> get copyWith =>
      _$GetCashRegisterByIdCopyWithImpl<GetCashRegisterById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetCashRegisterById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'CashRegistersEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetCashRegisterByIdCopyWith<$Res>
    implements $CashRegistersEventCopyWith<$Res> {
  factory $GetCashRegisterByIdCopyWith(
          GetCashRegisterById value, $Res Function(GetCashRegisterById) _then) =
      _$GetCashRegisterByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetCashRegisterByIdCopyWithImpl<$Res>
    implements $GetCashRegisterByIdCopyWith<$Res> {
  _$GetCashRegisterByIdCopyWithImpl(this._self, this._then);

  final GetCashRegisterById _self;
  final $Res Function(GetCashRegisterById) _then;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetCashRegisterById(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CreateCashRegister implements CashRegistersEvent {
  const CreateCashRegister({required this.register});

  final CashRegister register;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateCashRegisterCopyWith<CreateCashRegister> get copyWith =>
      _$CreateCashRegisterCopyWithImpl<CreateCashRegister>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateCashRegister &&
            (identical(other.register, register) ||
                other.register == register));
  }

  @override
  int get hashCode => Object.hash(runtimeType, register);

  @override
  String toString() {
    return 'CashRegistersEvent.create(register: $register)';
  }
}

/// @nodoc
abstract mixin class $CreateCashRegisterCopyWith<$Res>
    implements $CashRegistersEventCopyWith<$Res> {
  factory $CreateCashRegisterCopyWith(
          CreateCashRegister value, $Res Function(CreateCashRegister) _then) =
      _$CreateCashRegisterCopyWithImpl;
  @useResult
  $Res call({CashRegister register});

  $CashRegisterCopyWith<$Res> get register;
}

/// @nodoc
class _$CreateCashRegisterCopyWithImpl<$Res>
    implements $CreateCashRegisterCopyWith<$Res> {
  _$CreateCashRegisterCopyWithImpl(this._self, this._then);

  final CreateCashRegister _self;
  final $Res Function(CreateCashRegister) _then;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? register = null,
  }) {
    return _then(CreateCashRegister(
      register: null == register
          ? _self.register
          : register // ignore: cast_nullable_to_non_nullable
              as CashRegister,
    ));
  }

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashRegisterCopyWith<$Res> get register {
    return $CashRegisterCopyWith<$Res>(_self.register, (value) {
      return _then(_self.copyWith(register: value));
    });
  }
}

/// @nodoc

class UpdateCashRegister implements CashRegistersEvent {
  const UpdateCashRegister({required this.register});

  final CashRegister register;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateCashRegisterCopyWith<UpdateCashRegister> get copyWith =>
      _$UpdateCashRegisterCopyWithImpl<UpdateCashRegister>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCashRegister &&
            (identical(other.register, register) ||
                other.register == register));
  }

  @override
  int get hashCode => Object.hash(runtimeType, register);

  @override
  String toString() {
    return 'CashRegistersEvent.update(register: $register)';
  }
}

/// @nodoc
abstract mixin class $UpdateCashRegisterCopyWith<$Res>
    implements $CashRegistersEventCopyWith<$Res> {
  factory $UpdateCashRegisterCopyWith(
          UpdateCashRegister value, $Res Function(UpdateCashRegister) _then) =
      _$UpdateCashRegisterCopyWithImpl;
  @useResult
  $Res call({CashRegister register});

  $CashRegisterCopyWith<$Res> get register;
}

/// @nodoc
class _$UpdateCashRegisterCopyWithImpl<$Res>
    implements $UpdateCashRegisterCopyWith<$Res> {
  _$UpdateCashRegisterCopyWithImpl(this._self, this._then);

  final UpdateCashRegister _self;
  final $Res Function(UpdateCashRegister) _then;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? register = null,
  }) {
    return _then(UpdateCashRegister(
      register: null == register
          ? _self.register
          : register // ignore: cast_nullable_to_non_nullable
              as CashRegister,
    ));
  }

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashRegisterCopyWith<$Res> get register {
    return $CashRegisterCopyWith<$Res>(_self.register, (value) {
      return _then(_self.copyWith(register: value));
    });
  }
}

/// @nodoc

class SetCashRegisterActive implements CashRegistersEvent {
  const SetCashRegisterActive({required this.id, required this.isActive});

  final int id;
  final bool isActive;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetCashRegisterActiveCopyWith<SetCashRegisterActive> get copyWith =>
      _$SetCashRegisterActiveCopyWithImpl<SetCashRegisterActive>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetCashRegisterActive &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, isActive);

  @override
  String toString() {
    return 'CashRegistersEvent.setActive(id: $id, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $SetCashRegisterActiveCopyWith<$Res>
    implements $CashRegistersEventCopyWith<$Res> {
  factory $SetCashRegisterActiveCopyWith(SetCashRegisterActive value,
          $Res Function(SetCashRegisterActive) _then) =
      _$SetCashRegisterActiveCopyWithImpl;
  @useResult
  $Res call({int id, bool isActive});
}

/// @nodoc
class _$SetCashRegisterActiveCopyWithImpl<$Res>
    implements $SetCashRegisterActiveCopyWith<$Res> {
  _$SetCashRegisterActiveCopyWithImpl(this._self, this._then);

  final SetCashRegisterActive _self;
  final $Res Function(SetCashRegisterActive) _then;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? isActive = null,
  }) {
    return _then(SetCashRegisterActive(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class SetDefaultCashRegister implements CashRegistersEvent {
  const SetDefaultCashRegister(
      {required this.terminalId, required this.registerId});

  final int terminalId;
  final int registerId;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetDefaultCashRegisterCopyWith<SetDefaultCashRegister> get copyWith =>
      _$SetDefaultCashRegisterCopyWithImpl<SetDefaultCashRegister>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetDefaultCashRegister &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, terminalId, registerId);

  @override
  String toString() {
    return 'CashRegistersEvent.setDefault(terminalId: $terminalId, registerId: $registerId)';
  }
}

/// @nodoc
abstract mixin class $SetDefaultCashRegisterCopyWith<$Res>
    implements $CashRegistersEventCopyWith<$Res> {
  factory $SetDefaultCashRegisterCopyWith(SetDefaultCashRegister value,
          $Res Function(SetDefaultCashRegister) _then) =
      _$SetDefaultCashRegisterCopyWithImpl;
  @useResult
  $Res call({int terminalId, int registerId});
}

/// @nodoc
class _$SetDefaultCashRegisterCopyWithImpl<$Res>
    implements $SetDefaultCashRegisterCopyWith<$Res> {
  _$SetDefaultCashRegisterCopyWithImpl(this._self, this._then);

  final SetDefaultCashRegister _self;
  final $Res Function(SetDefaultCashRegister) _then;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? terminalId = null,
    Object? registerId = null,
  }) {
    return _then(SetDefaultCashRegister(
      terminalId: null == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int,
      registerId: null == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeleteCashRegister implements CashRegistersEvent {
  const DeleteCashRegister({required this.id});

  final int id;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteCashRegisterCopyWith<DeleteCashRegister> get copyWith =>
      _$DeleteCashRegisterCopyWithImpl<DeleteCashRegister>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteCashRegister &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'CashRegistersEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeleteCashRegisterCopyWith<$Res>
    implements $CashRegistersEventCopyWith<$Res> {
  factory $DeleteCashRegisterCopyWith(
          DeleteCashRegister value, $Res Function(DeleteCashRegister) _then) =
      _$DeleteCashRegisterCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteCashRegisterCopyWithImpl<$Res>
    implements $DeleteCashRegisterCopyWith<$Res> {
  _$DeleteCashRegisterCopyWithImpl(this._self, this._then);

  final DeleteCashRegister _self;
  final $Res Function(DeleteCashRegister) _then;

  /// Create a copy of CashRegistersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeleteCashRegister(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class StopWatchingCashRegisters implements CashRegistersEvent {
  const StopWatchingCashRegisters();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StopWatchingCashRegisters);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CashRegistersEvent.stopWatching()';
  }
}

// dart format on
