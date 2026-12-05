// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'taxes_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaxEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TaxEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TaxEvent()';
  }
}

/// @nodoc
class $TaxEventCopyWith<$Res> {
  $TaxEventCopyWith(TaxEvent _, $Res Function(TaxEvent) __);
}

/// Adds pattern-matching-related methods to [TaxEvent].
extension TaxEventPatterns on TaxEvent {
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
    TResult Function(_LoadAll value)? loadAll,
    TResult Function(_WatchAll value)? watchAll,
    TResult Function(_LoadActive value)? loadActive,
    TResult Function(_WatchActive value)? watchActive,
    TResult Function(_GetById value)? getById,
    TResult Function(_GetByCode value)? getByCode,
    TResult Function(_GetDefault value)? getDefault,
    TResult Function(_Search value)? search,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_SetActive value)? setActive,
    TResult Function(_Delete value)? delete,
    TResult Function(_ClearMessages value)? clearMessages,
    TResult Function(_StreamUpdated value)? streamUpdated,
    TResult Function(_StreamFailed value)? streamFailed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LoadAll() when loadAll != null:
        return loadAll(_that);
      case _WatchAll() when watchAll != null:
        return watchAll(_that);
      case _LoadActive() when loadActive != null:
        return loadActive(_that);
      case _WatchActive() when watchActive != null:
        return watchActive(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _GetByCode() when getByCode != null:
        return getByCode(_that);
      case _GetDefault() when getDefault != null:
        return getDefault(_that);
      case _Search() when search != null:
        return search(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _SetActive() when setActive != null:
        return setActive(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _ClearMessages() when clearMessages != null:
        return clearMessages(_that);
      case _StreamUpdated() when streamUpdated != null:
        return streamUpdated(_that);
      case _StreamFailed() when streamFailed != null:
        return streamFailed(_that);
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
    required TResult Function(_LoadAll value) loadAll,
    required TResult Function(_WatchAll value) watchAll,
    required TResult Function(_LoadActive value) loadActive,
    required TResult Function(_WatchActive value) watchActive,
    required TResult Function(_GetById value) getById,
    required TResult Function(_GetByCode value) getByCode,
    required TResult Function(_GetDefault value) getDefault,
    required TResult Function(_Search value) search,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_SetActive value) setActive,
    required TResult Function(_Delete value) delete,
    required TResult Function(_ClearMessages value) clearMessages,
    required TResult Function(_StreamUpdated value) streamUpdated,
    required TResult Function(_StreamFailed value) streamFailed,
  }) {
    final _that = this;
    switch (_that) {
      case _LoadAll():
        return loadAll(_that);
      case _WatchAll():
        return watchAll(_that);
      case _LoadActive():
        return loadActive(_that);
      case _WatchActive():
        return watchActive(_that);
      case _GetById():
        return getById(_that);
      case _GetByCode():
        return getByCode(_that);
      case _GetDefault():
        return getDefault(_that);
      case _Search():
        return search(_that);
      case _Create():
        return create(_that);
      case _Update():
        return update(_that);
      case _SetActive():
        return setActive(_that);
      case _Delete():
        return delete(_that);
      case _ClearMessages():
        return clearMessages(_that);
      case _StreamUpdated():
        return streamUpdated(_that);
      case _StreamFailed():
        return streamFailed(_that);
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
    TResult? Function(_LoadAll value)? loadAll,
    TResult? Function(_WatchAll value)? watchAll,
    TResult? Function(_LoadActive value)? loadActive,
    TResult? Function(_WatchActive value)? watchActive,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_GetByCode value)? getByCode,
    TResult? Function(_GetDefault value)? getDefault,
    TResult? Function(_Search value)? search,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_SetActive value)? setActive,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_ClearMessages value)? clearMessages,
    TResult? Function(_StreamUpdated value)? streamUpdated,
    TResult? Function(_StreamFailed value)? streamFailed,
  }) {
    final _that = this;
    switch (_that) {
      case _LoadAll() when loadAll != null:
        return loadAll(_that);
      case _WatchAll() when watchAll != null:
        return watchAll(_that);
      case _LoadActive() when loadActive != null:
        return loadActive(_that);
      case _WatchActive() when watchActive != null:
        return watchActive(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _GetByCode() when getByCode != null:
        return getByCode(_that);
      case _GetDefault() when getDefault != null:
        return getDefault(_that);
      case _Search() when search != null:
        return search(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _SetActive() when setActive != null:
        return setActive(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _ClearMessages() when clearMessages != null:
        return clearMessages(_that);
      case _StreamUpdated() when streamUpdated != null:
        return streamUpdated(_that);
      case _StreamFailed() when streamFailed != null:
        return streamFailed(_that);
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
    TResult Function()? loadAll,
    TResult Function()? watchAll,
    TResult Function()? loadActive,
    TResult Function()? watchActive,
    TResult Function(int id)? getById,
    TResult Function(String code)? getByCode,
    TResult Function()? getDefault,
    TResult Function(String query)? search,
    TResult Function(Tax tax)? create,
    TResult Function(int id, Tax tax)? update,
    TResult Function(int id, bool active)? setActive,
    TResult Function(int id)? delete,
    TResult Function()? clearMessages,
    TResult Function(List<Tax> taxes)? streamUpdated,
    TResult Function(String message)? streamFailed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LoadAll() when loadAll != null:
        return loadAll();
      case _WatchAll() when watchAll != null:
        return watchAll();
      case _LoadActive() when loadActive != null:
        return loadActive();
      case _WatchActive() when watchActive != null:
        return watchActive();
      case _GetById() when getById != null:
        return getById(_that.id);
      case _GetByCode() when getByCode != null:
        return getByCode(_that.code);
      case _GetDefault() when getDefault != null:
        return getDefault();
      case _Search() when search != null:
        return search(_that.query);
      case _Create() when create != null:
        return create(_that.tax);
      case _Update() when update != null:
        return update(_that.id, _that.tax);
      case _SetActive() when setActive != null:
        return setActive(_that.id, _that.active);
      case _Delete() when delete != null:
        return delete(_that.id);
      case _ClearMessages() when clearMessages != null:
        return clearMessages();
      case _StreamUpdated() when streamUpdated != null:
        return streamUpdated(_that.taxes);
      case _StreamFailed() when streamFailed != null:
        return streamFailed(_that.message);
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
    required TResult Function() loadAll,
    required TResult Function() watchAll,
    required TResult Function() loadActive,
    required TResult Function() watchActive,
    required TResult Function(int id) getById,
    required TResult Function(String code) getByCode,
    required TResult Function() getDefault,
    required TResult Function(String query) search,
    required TResult Function(Tax tax) create,
    required TResult Function(int id, Tax tax) update,
    required TResult Function(int id, bool active) setActive,
    required TResult Function(int id) delete,
    required TResult Function() clearMessages,
    required TResult Function(List<Tax> taxes) streamUpdated,
    required TResult Function(String message) streamFailed,
  }) {
    final _that = this;
    switch (_that) {
      case _LoadAll():
        return loadAll();
      case _WatchAll():
        return watchAll();
      case _LoadActive():
        return loadActive();
      case _WatchActive():
        return watchActive();
      case _GetById():
        return getById(_that.id);
      case _GetByCode():
        return getByCode(_that.code);
      case _GetDefault():
        return getDefault();
      case _Search():
        return search(_that.query);
      case _Create():
        return create(_that.tax);
      case _Update():
        return update(_that.id, _that.tax);
      case _SetActive():
        return setActive(_that.id, _that.active);
      case _Delete():
        return delete(_that.id);
      case _ClearMessages():
        return clearMessages();
      case _StreamUpdated():
        return streamUpdated(_that.taxes);
      case _StreamFailed():
        return streamFailed(_that.message);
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
    TResult? Function()? loadAll,
    TResult? Function()? watchAll,
    TResult? Function()? loadActive,
    TResult? Function()? watchActive,
    TResult? Function(int id)? getById,
    TResult? Function(String code)? getByCode,
    TResult? Function()? getDefault,
    TResult? Function(String query)? search,
    TResult? Function(Tax tax)? create,
    TResult? Function(int id, Tax tax)? update,
    TResult? Function(int id, bool active)? setActive,
    TResult? Function(int id)? delete,
    TResult? Function()? clearMessages,
    TResult? Function(List<Tax> taxes)? streamUpdated,
    TResult? Function(String message)? streamFailed,
  }) {
    final _that = this;
    switch (_that) {
      case _LoadAll() when loadAll != null:
        return loadAll();
      case _WatchAll() when watchAll != null:
        return watchAll();
      case _LoadActive() when loadActive != null:
        return loadActive();
      case _WatchActive() when watchActive != null:
        return watchActive();
      case _GetById() when getById != null:
        return getById(_that.id);
      case _GetByCode() when getByCode != null:
        return getByCode(_that.code);
      case _GetDefault() when getDefault != null:
        return getDefault();
      case _Search() when search != null:
        return search(_that.query);
      case _Create() when create != null:
        return create(_that.tax);
      case _Update() when update != null:
        return update(_that.id, _that.tax);
      case _SetActive() when setActive != null:
        return setActive(_that.id, _that.active);
      case _Delete() when delete != null:
        return delete(_that.id);
      case _ClearMessages() when clearMessages != null:
        return clearMessages();
      case _StreamUpdated() when streamUpdated != null:
        return streamUpdated(_that.taxes);
      case _StreamFailed() when streamFailed != null:
        return streamFailed(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _LoadAll implements TaxEvent {
  const _LoadAll();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _LoadAll);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TaxEvent.loadAll()';
  }
}

/// @nodoc

class _WatchAll implements TaxEvent {
  const _WatchAll();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _WatchAll);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TaxEvent.watchAll()';
  }
}

/// @nodoc

class _LoadActive implements TaxEvent {
  const _LoadActive();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _LoadActive);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TaxEvent.loadActive()';
  }
}

/// @nodoc

class _WatchActive implements TaxEvent {
  const _WatchActive();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _WatchActive);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TaxEvent.watchActive()';
  }
}

/// @nodoc

class _GetById implements TaxEvent {
  const _GetById(this.id);

  final int id;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetByIdCopyWith<_GetById> get copyWith =>
      __$GetByIdCopyWithImpl<_GetById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'TaxEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class _$GetByIdCopyWith<$Res>
    implements $TaxEventCopyWith<$Res> {
  factory _$GetByIdCopyWith(_GetById value, $Res Function(_GetById) _then) =
      __$GetByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$GetByIdCopyWithImpl<$Res> implements _$GetByIdCopyWith<$Res> {
  __$GetByIdCopyWithImpl(this._self, this._then);

  final _GetById _self;
  final $Res Function(_GetById) _then;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(_GetById(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _GetByCode implements TaxEvent {
  const _GetByCode(this.code);

  final String code;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetByCodeCopyWith<_GetByCode> get copyWith =>
      __$GetByCodeCopyWithImpl<_GetByCode>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetByCode &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @override
  String toString() {
    return 'TaxEvent.getByCode(code: $code)';
  }
}

/// @nodoc
abstract mixin class _$GetByCodeCopyWith<$Res>
    implements $TaxEventCopyWith<$Res> {
  factory _$GetByCodeCopyWith(
          _GetByCode value, $Res Function(_GetByCode) _then) =
      __$GetByCodeCopyWithImpl;
  @useResult
  $Res call({String code});
}

/// @nodoc
class __$GetByCodeCopyWithImpl<$Res> implements _$GetByCodeCopyWith<$Res> {
  __$GetByCodeCopyWithImpl(this._self, this._then);

  final _GetByCode _self;
  final $Res Function(_GetByCode) _then;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
  }) {
    return _then(_GetByCode(
      null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _GetDefault implements TaxEvent {
  const _GetDefault();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _GetDefault);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TaxEvent.getDefault()';
  }
}

/// @nodoc

class _Search implements TaxEvent {
  const _Search(this.query);

  final String query;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SearchCopyWith<_Search> get copyWith =>
      __$SearchCopyWithImpl<_Search>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Search &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  @override
  String toString() {
    return 'TaxEvent.search(query: $query)';
  }
}

/// @nodoc
abstract mixin class _$SearchCopyWith<$Res> implements $TaxEventCopyWith<$Res> {
  factory _$SearchCopyWith(_Search value, $Res Function(_Search) _then) =
      __$SearchCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class __$SearchCopyWithImpl<$Res> implements _$SearchCopyWith<$Res> {
  __$SearchCopyWithImpl(this._self, this._then);

  final _Search _self;
  final $Res Function(_Search) _then;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(_Search(
      null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _Create implements TaxEvent {
  const _Create(this.tax);

  final Tax tax;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateCopyWith<_Create> get copyWith =>
      __$CreateCopyWithImpl<_Create>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Create &&
            (identical(other.tax, tax) || other.tax == tax));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tax);

  @override
  String toString() {
    return 'TaxEvent.create(tax: $tax)';
  }
}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res> implements $TaxEventCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) =
      __$CreateCopyWithImpl;
  @useResult
  $Res call({Tax tax});

  $TaxCopyWith<$Res> get tax;
}

/// @nodoc
class __$CreateCopyWithImpl<$Res> implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tax = null,
  }) {
    return _then(_Create(
      null == tax
          ? _self.tax
          : tax // ignore: cast_nullable_to_non_nullable
              as Tax,
    ));
  }

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaxCopyWith<$Res> get tax {
    return $TaxCopyWith<$Res>(_self.tax, (value) {
      return _then(_self.copyWith(tax: value));
    });
  }
}

/// @nodoc

class _Update implements TaxEvent {
  const _Update({required this.id, required this.tax});

  final int id;
  final Tax tax;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdateCopyWith<_Update> get copyWith =>
      __$UpdateCopyWithImpl<_Update>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Update &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tax, tax) || other.tax == tax));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, tax);

  @override
  String toString() {
    return 'TaxEvent.update(id: $id, tax: $tax)';
  }
}

/// @nodoc
abstract mixin class _$UpdateCopyWith<$Res> implements $TaxEventCopyWith<$Res> {
  factory _$UpdateCopyWith(_Update value, $Res Function(_Update) _then) =
      __$UpdateCopyWithImpl;
  @useResult
  $Res call({int id, Tax tax});

  $TaxCopyWith<$Res> get tax;
}

/// @nodoc
class __$UpdateCopyWithImpl<$Res> implements _$UpdateCopyWith<$Res> {
  __$UpdateCopyWithImpl(this._self, this._then);

  final _Update _self;
  final $Res Function(_Update) _then;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? tax = null,
  }) {
    return _then(_Update(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      tax: null == tax
          ? _self.tax
          : tax // ignore: cast_nullable_to_non_nullable
              as Tax,
    ));
  }

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaxCopyWith<$Res> get tax {
    return $TaxCopyWith<$Res>(_self.tax, (value) {
      return _then(_self.copyWith(tax: value));
    });
  }
}

/// @nodoc

class _SetActive implements TaxEvent {
  const _SetActive({required this.id, required this.active});

  final int id;
  final bool active;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SetActiveCopyWith<_SetActive> get copyWith =>
      __$SetActiveCopyWithImpl<_SetActive>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SetActive &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.active, active) || other.active == active));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, active);

  @override
  String toString() {
    return 'TaxEvent.setActive(id: $id, active: $active)';
  }
}

/// @nodoc
abstract mixin class _$SetActiveCopyWith<$Res>
    implements $TaxEventCopyWith<$Res> {
  factory _$SetActiveCopyWith(
          _SetActive value, $Res Function(_SetActive) _then) =
      __$SetActiveCopyWithImpl;
  @useResult
  $Res call({int id, bool active});
}

/// @nodoc
class __$SetActiveCopyWithImpl<$Res> implements _$SetActiveCopyWith<$Res> {
  __$SetActiveCopyWithImpl(this._self, this._then);

  final _SetActive _self;
  final $Res Function(_SetActive) _then;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? active = null,
  }) {
    return _then(_SetActive(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      active: null == active
          ? _self.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _Delete implements TaxEvent {
  const _Delete(this.id);

  final int id;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeleteCopyWith<_Delete> get copyWith =>
      __$DeleteCopyWithImpl<_Delete>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Delete &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'TaxEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res> implements $TaxEventCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) =
      __$DeleteCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$DeleteCopyWithImpl<$Res> implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(_Delete(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _ClearMessages implements TaxEvent {
  const _ClearMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _ClearMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TaxEvent.clearMessages()';
  }
}

/// @nodoc

class _StreamUpdated implements TaxEvent {
  const _StreamUpdated(final List<Tax> taxes) : _taxes = taxes;

  final List<Tax> _taxes;
  List<Tax> get taxes {
    if (_taxes is EqualUnmodifiableListView) return _taxes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_taxes);
  }

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StreamUpdatedCopyWith<_StreamUpdated> get copyWith =>
      __$StreamUpdatedCopyWithImpl<_StreamUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StreamUpdated &&
            const DeepCollectionEquality().equals(other._taxes, _taxes));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_taxes));

  @override
  String toString() {
    return 'TaxEvent.streamUpdated(taxes: $taxes)';
  }
}

/// @nodoc
abstract mixin class _$StreamUpdatedCopyWith<$Res>
    implements $TaxEventCopyWith<$Res> {
  factory _$StreamUpdatedCopyWith(
          _StreamUpdated value, $Res Function(_StreamUpdated) _then) =
      __$StreamUpdatedCopyWithImpl;
  @useResult
  $Res call({List<Tax> taxes});
}

/// @nodoc
class __$StreamUpdatedCopyWithImpl<$Res>
    implements _$StreamUpdatedCopyWith<$Res> {
  __$StreamUpdatedCopyWithImpl(this._self, this._then);

  final _StreamUpdated _self;
  final $Res Function(_StreamUpdated) _then;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? taxes = null,
  }) {
    return _then(_StreamUpdated(
      null == taxes
          ? _self._taxes
          : taxes // ignore: cast_nullable_to_non_nullable
              as List<Tax>,
    ));
  }
}

/// @nodoc

class _StreamFailed implements TaxEvent {
  const _StreamFailed(this.message);

  final String message;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StreamFailedCopyWith<_StreamFailed> get copyWith =>
      __$StreamFailedCopyWithImpl<_StreamFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StreamFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'TaxEvent.streamFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$StreamFailedCopyWith<$Res>
    implements $TaxEventCopyWith<$Res> {
  factory _$StreamFailedCopyWith(
          _StreamFailed value, $Res Function(_StreamFailed) _then) =
      __$StreamFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$StreamFailedCopyWithImpl<$Res>
    implements _$StreamFailedCopyWith<$Res> {
  __$StreamFailedCopyWithImpl(this._self, this._then);

  final _StreamFailed _self;
  final $Res Function(_StreamFailed) _then;

  /// Create a copy of TaxEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(_StreamFailed(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
