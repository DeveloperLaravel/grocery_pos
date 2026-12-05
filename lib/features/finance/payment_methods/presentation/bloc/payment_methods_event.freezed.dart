// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_methods_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentMethodsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PaymentMethodsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PaymentMethodsEvent()';
  }
}

/// @nodoc
class $PaymentMethodsEventCopyWith<$Res> {
  $PaymentMethodsEventCopyWith(
      PaymentMethodsEvent _, $Res Function(PaymentMethodsEvent) __);
}

/// Adds pattern-matching-related methods to [PaymentMethodsEvent].
extension PaymentMethodsEventPatterns on PaymentMethodsEvent {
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
    TResult Function(LoadPaymentMethods value)? load,
    TResult Function(LoadPaymentMethodById value)? loadById,
    TResult Function(LoadDefaultPaymentMethod value)? loadDefault,
    TResult Function(WatchAllPaymentMethodsEvent value)? watchAll,
    TResult Function(WatchActivePaymentMethodsEvent value)? watchActive,
    TResult Function(WatchPaymentMethodsResultEvent value)? watchResult,
    TResult Function(CreatePaymentMethodEvent value)? create,
    TResult Function(UpdatePaymentMethodEvent value)? update,
    TResult Function(SearchPaymentMethodsEvent value)? search,
    TResult Function(SetDefaultPaymentMethodEvent value)? setDefault,
    TResult Function(ActivatePaymentMethodEvent value)? activate,
    TResult Function(DeactivatePaymentMethodEvent value)? deactivate,
    TResult Function(DeletePaymentMethodEvent value)? delete,
    TResult Function(CheckPaymentMethodCodeEvent value)? checkCode,
    TResult Function(CountPaymentMethodsEvent value)? count,
    TResult Function(ResetPaymentMethodsMessageEvent value)? resetMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadPaymentMethods() when load != null:
        return load(_that);
      case LoadPaymentMethodById() when loadById != null:
        return loadById(_that);
      case LoadDefaultPaymentMethod() when loadDefault != null:
        return loadDefault(_that);
      case WatchAllPaymentMethodsEvent() when watchAll != null:
        return watchAll(_that);
      case WatchActivePaymentMethodsEvent() when watchActive != null:
        return watchActive(_that);
      case WatchPaymentMethodsResultEvent() when watchResult != null:
        return watchResult(_that);
      case CreatePaymentMethodEvent() when create != null:
        return create(_that);
      case UpdatePaymentMethodEvent() when update != null:
        return update(_that);
      case SearchPaymentMethodsEvent() when search != null:
        return search(_that);
      case SetDefaultPaymentMethodEvent() when setDefault != null:
        return setDefault(_that);
      case ActivatePaymentMethodEvent() when activate != null:
        return activate(_that);
      case DeactivatePaymentMethodEvent() when deactivate != null:
        return deactivate(_that);
      case DeletePaymentMethodEvent() when delete != null:
        return delete(_that);
      case CheckPaymentMethodCodeEvent() when checkCode != null:
        return checkCode(_that);
      case CountPaymentMethodsEvent() when count != null:
        return count(_that);
      case ResetPaymentMethodsMessageEvent() when resetMessage != null:
        return resetMessage(_that);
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
    required TResult Function(LoadPaymentMethods value) load,
    required TResult Function(LoadPaymentMethodById value) loadById,
    required TResult Function(LoadDefaultPaymentMethod value) loadDefault,
    required TResult Function(WatchAllPaymentMethodsEvent value) watchAll,
    required TResult Function(WatchActivePaymentMethodsEvent value) watchActive,
    required TResult Function(WatchPaymentMethodsResultEvent value) watchResult,
    required TResult Function(CreatePaymentMethodEvent value) create,
    required TResult Function(UpdatePaymentMethodEvent value) update,
    required TResult Function(SearchPaymentMethodsEvent value) search,
    required TResult Function(SetDefaultPaymentMethodEvent value) setDefault,
    required TResult Function(ActivatePaymentMethodEvent value) activate,
    required TResult Function(DeactivatePaymentMethodEvent value) deactivate,
    required TResult Function(DeletePaymentMethodEvent value) delete,
    required TResult Function(CheckPaymentMethodCodeEvent value) checkCode,
    required TResult Function(CountPaymentMethodsEvent value) count,
    required TResult Function(ResetPaymentMethodsMessageEvent value)
        resetMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPaymentMethods():
        return load(_that);
      case LoadPaymentMethodById():
        return loadById(_that);
      case LoadDefaultPaymentMethod():
        return loadDefault(_that);
      case WatchAllPaymentMethodsEvent():
        return watchAll(_that);
      case WatchActivePaymentMethodsEvent():
        return watchActive(_that);
      case WatchPaymentMethodsResultEvent():
        return watchResult(_that);
      case CreatePaymentMethodEvent():
        return create(_that);
      case UpdatePaymentMethodEvent():
        return update(_that);
      case SearchPaymentMethodsEvent():
        return search(_that);
      case SetDefaultPaymentMethodEvent():
        return setDefault(_that);
      case ActivatePaymentMethodEvent():
        return activate(_that);
      case DeactivatePaymentMethodEvent():
        return deactivate(_that);
      case DeletePaymentMethodEvent():
        return delete(_that);
      case CheckPaymentMethodCodeEvent():
        return checkCode(_that);
      case CountPaymentMethodsEvent():
        return count(_that);
      case ResetPaymentMethodsMessageEvent():
        return resetMessage(_that);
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
    TResult? Function(LoadPaymentMethods value)? load,
    TResult? Function(LoadPaymentMethodById value)? loadById,
    TResult? Function(LoadDefaultPaymentMethod value)? loadDefault,
    TResult? Function(WatchAllPaymentMethodsEvent value)? watchAll,
    TResult? Function(WatchActivePaymentMethodsEvent value)? watchActive,
    TResult? Function(WatchPaymentMethodsResultEvent value)? watchResult,
    TResult? Function(CreatePaymentMethodEvent value)? create,
    TResult? Function(UpdatePaymentMethodEvent value)? update,
    TResult? Function(SearchPaymentMethodsEvent value)? search,
    TResult? Function(SetDefaultPaymentMethodEvent value)? setDefault,
    TResult? Function(ActivatePaymentMethodEvent value)? activate,
    TResult? Function(DeactivatePaymentMethodEvent value)? deactivate,
    TResult? Function(DeletePaymentMethodEvent value)? delete,
    TResult? Function(CheckPaymentMethodCodeEvent value)? checkCode,
    TResult? Function(CountPaymentMethodsEvent value)? count,
    TResult? Function(ResetPaymentMethodsMessageEvent value)? resetMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPaymentMethods() when load != null:
        return load(_that);
      case LoadPaymentMethodById() when loadById != null:
        return loadById(_that);
      case LoadDefaultPaymentMethod() when loadDefault != null:
        return loadDefault(_that);
      case WatchAllPaymentMethodsEvent() when watchAll != null:
        return watchAll(_that);
      case WatchActivePaymentMethodsEvent() when watchActive != null:
        return watchActive(_that);
      case WatchPaymentMethodsResultEvent() when watchResult != null:
        return watchResult(_that);
      case CreatePaymentMethodEvent() when create != null:
        return create(_that);
      case UpdatePaymentMethodEvent() when update != null:
        return update(_that);
      case SearchPaymentMethodsEvent() when search != null:
        return search(_that);
      case SetDefaultPaymentMethodEvent() when setDefault != null:
        return setDefault(_that);
      case ActivatePaymentMethodEvent() when activate != null:
        return activate(_that);
      case DeactivatePaymentMethodEvent() when deactivate != null:
        return deactivate(_that);
      case DeletePaymentMethodEvent() when delete != null:
        return delete(_that);
      case CheckPaymentMethodCodeEvent() when checkCode != null:
        return checkCode(_that);
      case CountPaymentMethodsEvent() when count != null:
        return count(_that);
      case ResetPaymentMethodsMessageEvent() when resetMessage != null:
        return resetMessage(_that);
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
    TResult Function()? load,
    TResult Function(int id)? loadById,
    TResult Function()? loadDefault,
    TResult Function()? watchAll,
    TResult Function()? watchActive,
    TResult Function(Either<String, List<PaymentMethod>> result)? watchResult,
    TResult Function(PaymentMethod method)? create,
    TResult Function(PaymentMethod method)? update,
    TResult Function(String query)? search,
    TResult Function(int id)? setDefault,
    TResult Function(int id)? activate,
    TResult Function(int id)? deactivate,
    TResult Function(int id)? delete,
    TResult Function(String code, int? excludeId)? checkCode,
    TResult Function()? count,
    TResult Function()? resetMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadPaymentMethods() when load != null:
        return load();
      case LoadPaymentMethodById() when loadById != null:
        return loadById(_that.id);
      case LoadDefaultPaymentMethod() when loadDefault != null:
        return loadDefault();
      case WatchAllPaymentMethodsEvent() when watchAll != null:
        return watchAll();
      case WatchActivePaymentMethodsEvent() when watchActive != null:
        return watchActive();
      case WatchPaymentMethodsResultEvent() when watchResult != null:
        return watchResult(_that.result);
      case CreatePaymentMethodEvent() when create != null:
        return create(_that.method);
      case UpdatePaymentMethodEvent() when update != null:
        return update(_that.method);
      case SearchPaymentMethodsEvent() when search != null:
        return search(_that.query);
      case SetDefaultPaymentMethodEvent() when setDefault != null:
        return setDefault(_that.id);
      case ActivatePaymentMethodEvent() when activate != null:
        return activate(_that.id);
      case DeactivatePaymentMethodEvent() when deactivate != null:
        return deactivate(_that.id);
      case DeletePaymentMethodEvent() when delete != null:
        return delete(_that.id);
      case CheckPaymentMethodCodeEvent() when checkCode != null:
        return checkCode(_that.code, _that.excludeId);
      case CountPaymentMethodsEvent() when count != null:
        return count();
      case ResetPaymentMethodsMessageEvent() when resetMessage != null:
        return resetMessage();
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
    required TResult Function() load,
    required TResult Function(int id) loadById,
    required TResult Function() loadDefault,
    required TResult Function() watchAll,
    required TResult Function() watchActive,
    required TResult Function(Either<String, List<PaymentMethod>> result)
        watchResult,
    required TResult Function(PaymentMethod method) create,
    required TResult Function(PaymentMethod method) update,
    required TResult Function(String query) search,
    required TResult Function(int id) setDefault,
    required TResult Function(int id) activate,
    required TResult Function(int id) deactivate,
    required TResult Function(int id) delete,
    required TResult Function(String code, int? excludeId) checkCode,
    required TResult Function() count,
    required TResult Function() resetMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPaymentMethods():
        return load();
      case LoadPaymentMethodById():
        return loadById(_that.id);
      case LoadDefaultPaymentMethod():
        return loadDefault();
      case WatchAllPaymentMethodsEvent():
        return watchAll();
      case WatchActivePaymentMethodsEvent():
        return watchActive();
      case WatchPaymentMethodsResultEvent():
        return watchResult(_that.result);
      case CreatePaymentMethodEvent():
        return create(_that.method);
      case UpdatePaymentMethodEvent():
        return update(_that.method);
      case SearchPaymentMethodsEvent():
        return search(_that.query);
      case SetDefaultPaymentMethodEvent():
        return setDefault(_that.id);
      case ActivatePaymentMethodEvent():
        return activate(_that.id);
      case DeactivatePaymentMethodEvent():
        return deactivate(_that.id);
      case DeletePaymentMethodEvent():
        return delete(_that.id);
      case CheckPaymentMethodCodeEvent():
        return checkCode(_that.code, _that.excludeId);
      case CountPaymentMethodsEvent():
        return count();
      case ResetPaymentMethodsMessageEvent():
        return resetMessage();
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
    TResult? Function()? load,
    TResult? Function(int id)? loadById,
    TResult? Function()? loadDefault,
    TResult? Function()? watchAll,
    TResult? Function()? watchActive,
    TResult? Function(Either<String, List<PaymentMethod>> result)? watchResult,
    TResult? Function(PaymentMethod method)? create,
    TResult? Function(PaymentMethod method)? update,
    TResult? Function(String query)? search,
    TResult? Function(int id)? setDefault,
    TResult? Function(int id)? activate,
    TResult? Function(int id)? deactivate,
    TResult? Function(int id)? delete,
    TResult? Function(String code, int? excludeId)? checkCode,
    TResult? Function()? count,
    TResult? Function()? resetMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadPaymentMethods() when load != null:
        return load();
      case LoadPaymentMethodById() when loadById != null:
        return loadById(_that.id);
      case LoadDefaultPaymentMethod() when loadDefault != null:
        return loadDefault();
      case WatchAllPaymentMethodsEvent() when watchAll != null:
        return watchAll();
      case WatchActivePaymentMethodsEvent() when watchActive != null:
        return watchActive();
      case WatchPaymentMethodsResultEvent() when watchResult != null:
        return watchResult(_that.result);
      case CreatePaymentMethodEvent() when create != null:
        return create(_that.method);
      case UpdatePaymentMethodEvent() when update != null:
        return update(_that.method);
      case SearchPaymentMethodsEvent() when search != null:
        return search(_that.query);
      case SetDefaultPaymentMethodEvent() when setDefault != null:
        return setDefault(_that.id);
      case ActivatePaymentMethodEvent() when activate != null:
        return activate(_that.id);
      case DeactivatePaymentMethodEvent() when deactivate != null:
        return deactivate(_that.id);
      case DeletePaymentMethodEvent() when delete != null:
        return delete(_that.id);
      case CheckPaymentMethodCodeEvent() when checkCode != null:
        return checkCode(_that.code, _that.excludeId);
      case CountPaymentMethodsEvent() when count != null:
        return count();
      case ResetPaymentMethodsMessageEvent() when resetMessage != null:
        return resetMessage();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadPaymentMethods implements PaymentMethodsEvent {
  const LoadPaymentMethods();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadPaymentMethods);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PaymentMethodsEvent.load()';
  }
}

/// @nodoc

class LoadPaymentMethodById implements PaymentMethodsEvent {
  const LoadPaymentMethodById(this.id);

  final int id;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadPaymentMethodByIdCopyWith<LoadPaymentMethodById> get copyWith =>
      _$LoadPaymentMethodByIdCopyWithImpl<LoadPaymentMethodById>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadPaymentMethodById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PaymentMethodsEvent.loadById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadPaymentMethodByIdCopyWith<$Res>
    implements $PaymentMethodsEventCopyWith<$Res> {
  factory $LoadPaymentMethodByIdCopyWith(LoadPaymentMethodById value,
          $Res Function(LoadPaymentMethodById) _then) =
      _$LoadPaymentMethodByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadPaymentMethodByIdCopyWithImpl<$Res>
    implements $LoadPaymentMethodByIdCopyWith<$Res> {
  _$LoadPaymentMethodByIdCopyWithImpl(this._self, this._then);

  final LoadPaymentMethodById _self;
  final $Res Function(LoadPaymentMethodById) _then;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadPaymentMethodById(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadDefaultPaymentMethod implements PaymentMethodsEvent {
  const LoadDefaultPaymentMethod();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadDefaultPaymentMethod);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PaymentMethodsEvent.loadDefault()';
  }
}

/// @nodoc

class WatchAllPaymentMethodsEvent implements PaymentMethodsEvent {
  const WatchAllPaymentMethodsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchAllPaymentMethodsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PaymentMethodsEvent.watchAll()';
  }
}

/// @nodoc

class WatchActivePaymentMethodsEvent implements PaymentMethodsEvent {
  const WatchActivePaymentMethodsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchActivePaymentMethodsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PaymentMethodsEvent.watchActive()';
  }
}

/// @nodoc

class WatchPaymentMethodsResultEvent implements PaymentMethodsEvent {
  const WatchPaymentMethodsResultEvent(this.result);

  final Either<String, List<PaymentMethod>> result;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchPaymentMethodsResultEventCopyWith<WatchPaymentMethodsResultEvent>
      get copyWith => _$WatchPaymentMethodsResultEventCopyWithImpl<
          WatchPaymentMethodsResultEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchPaymentMethodsResultEvent &&
            (identical(other.result, result) || other.result == result));
  }

  @override
  int get hashCode => Object.hash(runtimeType, result);

  @override
  String toString() {
    return 'PaymentMethodsEvent.watchResult(result: $result)';
  }
}

/// @nodoc
abstract mixin class $WatchPaymentMethodsResultEventCopyWith<$Res>
    implements $PaymentMethodsEventCopyWith<$Res> {
  factory $WatchPaymentMethodsResultEventCopyWith(
          WatchPaymentMethodsResultEvent value,
          $Res Function(WatchPaymentMethodsResultEvent) _then) =
      _$WatchPaymentMethodsResultEventCopyWithImpl;
  @useResult
  $Res call({Either<String, List<PaymentMethod>> result});
}

/// @nodoc
class _$WatchPaymentMethodsResultEventCopyWithImpl<$Res>
    implements $WatchPaymentMethodsResultEventCopyWith<$Res> {
  _$WatchPaymentMethodsResultEventCopyWithImpl(this._self, this._then);

  final WatchPaymentMethodsResultEvent _self;
  final $Res Function(WatchPaymentMethodsResultEvent) _then;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? result = null,
  }) {
    return _then(WatchPaymentMethodsResultEvent(
      null == result
          ? _self.result
          : result // ignore: cast_nullable_to_non_nullable
              as Either<String, List<PaymentMethod>>,
    ));
  }
}

/// @nodoc

class CreatePaymentMethodEvent implements PaymentMethodsEvent {
  const CreatePaymentMethodEvent(this.method);

  final PaymentMethod method;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreatePaymentMethodEventCopyWith<CreatePaymentMethodEvent> get copyWith =>
      _$CreatePaymentMethodEventCopyWithImpl<CreatePaymentMethodEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreatePaymentMethodEvent &&
            (identical(other.method, method) || other.method == method));
  }

  @override
  int get hashCode => Object.hash(runtimeType, method);

  @override
  String toString() {
    return 'PaymentMethodsEvent.create(method: $method)';
  }
}

/// @nodoc
abstract mixin class $CreatePaymentMethodEventCopyWith<$Res>
    implements $PaymentMethodsEventCopyWith<$Res> {
  factory $CreatePaymentMethodEventCopyWith(CreatePaymentMethodEvent value,
          $Res Function(CreatePaymentMethodEvent) _then) =
      _$CreatePaymentMethodEventCopyWithImpl;
  @useResult
  $Res call({PaymentMethod method});

  $PaymentMethodCopyWith<$Res> get method;
}

/// @nodoc
class _$CreatePaymentMethodEventCopyWithImpl<$Res>
    implements $CreatePaymentMethodEventCopyWith<$Res> {
  _$CreatePaymentMethodEventCopyWithImpl(this._self, this._then);

  final CreatePaymentMethodEvent _self;
  final $Res Function(CreatePaymentMethodEvent) _then;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? method = null,
  }) {
    return _then(CreatePaymentMethodEvent(
      null == method
          ? _self.method
          : method // ignore: cast_nullable_to_non_nullable
              as PaymentMethod,
    ));
  }

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentMethodCopyWith<$Res> get method {
    return $PaymentMethodCopyWith<$Res>(_self.method, (value) {
      return _then(_self.copyWith(method: value));
    });
  }
}

/// @nodoc

class UpdatePaymentMethodEvent implements PaymentMethodsEvent {
  const UpdatePaymentMethodEvent(this.method);

  final PaymentMethod method;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePaymentMethodEventCopyWith<UpdatePaymentMethodEvent> get copyWith =>
      _$UpdatePaymentMethodEventCopyWithImpl<UpdatePaymentMethodEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePaymentMethodEvent &&
            (identical(other.method, method) || other.method == method));
  }

  @override
  int get hashCode => Object.hash(runtimeType, method);

  @override
  String toString() {
    return 'PaymentMethodsEvent.update(method: $method)';
  }
}

/// @nodoc
abstract mixin class $UpdatePaymentMethodEventCopyWith<$Res>
    implements $PaymentMethodsEventCopyWith<$Res> {
  factory $UpdatePaymentMethodEventCopyWith(UpdatePaymentMethodEvent value,
          $Res Function(UpdatePaymentMethodEvent) _then) =
      _$UpdatePaymentMethodEventCopyWithImpl;
  @useResult
  $Res call({PaymentMethod method});

  $PaymentMethodCopyWith<$Res> get method;
}

/// @nodoc
class _$UpdatePaymentMethodEventCopyWithImpl<$Res>
    implements $UpdatePaymentMethodEventCopyWith<$Res> {
  _$UpdatePaymentMethodEventCopyWithImpl(this._self, this._then);

  final UpdatePaymentMethodEvent _self;
  final $Res Function(UpdatePaymentMethodEvent) _then;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? method = null,
  }) {
    return _then(UpdatePaymentMethodEvent(
      null == method
          ? _self.method
          : method // ignore: cast_nullable_to_non_nullable
              as PaymentMethod,
    ));
  }

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentMethodCopyWith<$Res> get method {
    return $PaymentMethodCopyWith<$Res>(_self.method, (value) {
      return _then(_self.copyWith(method: value));
    });
  }
}

/// @nodoc

class SearchPaymentMethodsEvent implements PaymentMethodsEvent {
  const SearchPaymentMethodsEvent(this.query);

  final String query;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchPaymentMethodsEventCopyWith<SearchPaymentMethodsEvent> get copyWith =>
      _$SearchPaymentMethodsEventCopyWithImpl<SearchPaymentMethodsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchPaymentMethodsEvent &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  @override
  String toString() {
    return 'PaymentMethodsEvent.search(query: $query)';
  }
}

/// @nodoc
abstract mixin class $SearchPaymentMethodsEventCopyWith<$Res>
    implements $PaymentMethodsEventCopyWith<$Res> {
  factory $SearchPaymentMethodsEventCopyWith(SearchPaymentMethodsEvent value,
          $Res Function(SearchPaymentMethodsEvent) _then) =
      _$SearchPaymentMethodsEventCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class _$SearchPaymentMethodsEventCopyWithImpl<$Res>
    implements $SearchPaymentMethodsEventCopyWith<$Res> {
  _$SearchPaymentMethodsEventCopyWithImpl(this._self, this._then);

  final SearchPaymentMethodsEvent _self;
  final $Res Function(SearchPaymentMethodsEvent) _then;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(SearchPaymentMethodsEvent(
      null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SetDefaultPaymentMethodEvent implements PaymentMethodsEvent {
  const SetDefaultPaymentMethodEvent(this.id);

  final int id;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetDefaultPaymentMethodEventCopyWith<SetDefaultPaymentMethodEvent>
      get copyWith => _$SetDefaultPaymentMethodEventCopyWithImpl<
          SetDefaultPaymentMethodEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetDefaultPaymentMethodEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PaymentMethodsEvent.setDefault(id: $id)';
  }
}

/// @nodoc
abstract mixin class $SetDefaultPaymentMethodEventCopyWith<$Res>
    implements $PaymentMethodsEventCopyWith<$Res> {
  factory $SetDefaultPaymentMethodEventCopyWith(
          SetDefaultPaymentMethodEvent value,
          $Res Function(SetDefaultPaymentMethodEvent) _then) =
      _$SetDefaultPaymentMethodEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$SetDefaultPaymentMethodEventCopyWithImpl<$Res>
    implements $SetDefaultPaymentMethodEventCopyWith<$Res> {
  _$SetDefaultPaymentMethodEventCopyWithImpl(this._self, this._then);

  final SetDefaultPaymentMethodEvent _self;
  final $Res Function(SetDefaultPaymentMethodEvent) _then;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(SetDefaultPaymentMethodEvent(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ActivatePaymentMethodEvent implements PaymentMethodsEvent {
  const ActivatePaymentMethodEvent(this.id);

  final int id;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivatePaymentMethodEventCopyWith<ActivatePaymentMethodEvent>
      get copyWith =>
          _$ActivatePaymentMethodEventCopyWithImpl<ActivatePaymentMethodEvent>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivatePaymentMethodEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PaymentMethodsEvent.activate(id: $id)';
  }
}

/// @nodoc
abstract mixin class $ActivatePaymentMethodEventCopyWith<$Res>
    implements $PaymentMethodsEventCopyWith<$Res> {
  factory $ActivatePaymentMethodEventCopyWith(ActivatePaymentMethodEvent value,
          $Res Function(ActivatePaymentMethodEvent) _then) =
      _$ActivatePaymentMethodEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$ActivatePaymentMethodEventCopyWithImpl<$Res>
    implements $ActivatePaymentMethodEventCopyWith<$Res> {
  _$ActivatePaymentMethodEventCopyWithImpl(this._self, this._then);

  final ActivatePaymentMethodEvent _self;
  final $Res Function(ActivatePaymentMethodEvent) _then;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(ActivatePaymentMethodEvent(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeactivatePaymentMethodEvent implements PaymentMethodsEvent {
  const DeactivatePaymentMethodEvent(this.id);

  final int id;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeactivatePaymentMethodEventCopyWith<DeactivatePaymentMethodEvent>
      get copyWith => _$DeactivatePaymentMethodEventCopyWithImpl<
          DeactivatePaymentMethodEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeactivatePaymentMethodEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PaymentMethodsEvent.deactivate(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeactivatePaymentMethodEventCopyWith<$Res>
    implements $PaymentMethodsEventCopyWith<$Res> {
  factory $DeactivatePaymentMethodEventCopyWith(
          DeactivatePaymentMethodEvent value,
          $Res Function(DeactivatePaymentMethodEvent) _then) =
      _$DeactivatePaymentMethodEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeactivatePaymentMethodEventCopyWithImpl<$Res>
    implements $DeactivatePaymentMethodEventCopyWith<$Res> {
  _$DeactivatePaymentMethodEventCopyWithImpl(this._self, this._then);

  final DeactivatePaymentMethodEvent _self;
  final $Res Function(DeactivatePaymentMethodEvent) _then;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeactivatePaymentMethodEvent(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeletePaymentMethodEvent implements PaymentMethodsEvent {
  const DeletePaymentMethodEvent(this.id);

  final int id;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeletePaymentMethodEventCopyWith<DeletePaymentMethodEvent> get copyWith =>
      _$DeletePaymentMethodEventCopyWithImpl<DeletePaymentMethodEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeletePaymentMethodEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PaymentMethodsEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeletePaymentMethodEventCopyWith<$Res>
    implements $PaymentMethodsEventCopyWith<$Res> {
  factory $DeletePaymentMethodEventCopyWith(DeletePaymentMethodEvent value,
          $Res Function(DeletePaymentMethodEvent) _then) =
      _$DeletePaymentMethodEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeletePaymentMethodEventCopyWithImpl<$Res>
    implements $DeletePaymentMethodEventCopyWith<$Res> {
  _$DeletePaymentMethodEventCopyWithImpl(this._self, this._then);

  final DeletePaymentMethodEvent _self;
  final $Res Function(DeletePaymentMethodEvent) _then;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeletePaymentMethodEvent(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CheckPaymentMethodCodeEvent implements PaymentMethodsEvent {
  const CheckPaymentMethodCodeEvent({required this.code, this.excludeId});

  final String code;
  final int? excludeId;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckPaymentMethodCodeEventCopyWith<CheckPaymentMethodCodeEvent>
      get copyWith => _$CheckPaymentMethodCodeEventCopyWithImpl<
          CheckPaymentMethodCodeEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckPaymentMethodCodeEvent &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.excludeId, excludeId) ||
                other.excludeId == excludeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, excludeId);

  @override
  String toString() {
    return 'PaymentMethodsEvent.checkCode(code: $code, excludeId: $excludeId)';
  }
}

/// @nodoc
abstract mixin class $CheckPaymentMethodCodeEventCopyWith<$Res>
    implements $PaymentMethodsEventCopyWith<$Res> {
  factory $CheckPaymentMethodCodeEventCopyWith(
          CheckPaymentMethodCodeEvent value,
          $Res Function(CheckPaymentMethodCodeEvent) _then) =
      _$CheckPaymentMethodCodeEventCopyWithImpl;
  @useResult
  $Res call({String code, int? excludeId});
}

/// @nodoc
class _$CheckPaymentMethodCodeEventCopyWithImpl<$Res>
    implements $CheckPaymentMethodCodeEventCopyWith<$Res> {
  _$CheckPaymentMethodCodeEventCopyWithImpl(this._self, this._then);

  final CheckPaymentMethodCodeEvent _self;
  final $Res Function(CheckPaymentMethodCodeEvent) _then;

  /// Create a copy of PaymentMethodsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
    Object? excludeId = freezed,
  }) {
    return _then(CheckPaymentMethodCodeEvent(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      excludeId: freezed == excludeId
          ? _self.excludeId
          : excludeId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class CountPaymentMethodsEvent implements PaymentMethodsEvent {
  const CountPaymentMethodsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CountPaymentMethodsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PaymentMethodsEvent.count()';
  }
}

/// @nodoc

class ResetPaymentMethodsMessageEvent implements PaymentMethodsEvent {
  const ResetPaymentMethodsMessageEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ResetPaymentMethodsMessageEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PaymentMethodsEvent.resetMessage()';
  }
}

// dart format on
