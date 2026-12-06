// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'accounts_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountsEvent()';
  }
}

/// @nodoc
class $AccountsEventCopyWith<$Res> {
  $AccountsEventCopyWith(AccountsEvent _, $Res Function(AccountsEvent) __);
}

/// Adds pattern-matching-related methods to [AccountsEvent].
extension AccountsEventPatterns on AccountsEvent {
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
    TResult Function(AccountsLoadRequested value)? load,
    TResult Function(AccountsWatchRequested value)? watch,
    TResult Function(AccountGetByIdRequested value)? getById,
    TResult Function(AccountGetByCodeRequested value)? getByCode,
    TResult Function(AccountGetChildrenRequested value)? getChildren,
    TResult Function(AccountGetRootsRequested value)? getRoots,
    TResult Function(AccountGetPostingRequested value)? getPosting,
    TResult Function(AccountsSearchRequested value)? search,
    TResult Function(AccountInsertRequested value)? insert,
    TResult Function(AccountUpdateRequested value)? update,
    TResult Function(AccountDeleteRequested value)? delete,
    TResult Function(AccountsWatchDataReceived value)? watchData,
    TResult Function(AccountsWatchErrorReceived value)? watchError,
    TResult Function(AccountSetActiveRequested value)? setActive,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AccountsLoadRequested() when load != null:
        return load(_that);
      case AccountsWatchRequested() when watch != null:
        return watch(_that);
      case AccountGetByIdRequested() when getById != null:
        return getById(_that);
      case AccountGetByCodeRequested() when getByCode != null:
        return getByCode(_that);
      case AccountGetChildrenRequested() when getChildren != null:
        return getChildren(_that);
      case AccountGetRootsRequested() when getRoots != null:
        return getRoots(_that);
      case AccountGetPostingRequested() when getPosting != null:
        return getPosting(_that);
      case AccountsSearchRequested() when search != null:
        return search(_that);
      case AccountInsertRequested() when insert != null:
        return insert(_that);
      case AccountUpdateRequested() when update != null:
        return update(_that);
      case AccountDeleteRequested() when delete != null:
        return delete(_that);
      case AccountsWatchDataReceived() when watchData != null:
        return watchData(_that);
      case AccountsWatchErrorReceived() when watchError != null:
        return watchError(_that);
      case AccountSetActiveRequested() when setActive != null:
        return setActive(_that);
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
    required TResult Function(AccountsLoadRequested value) load,
    required TResult Function(AccountsWatchRequested value) watch,
    required TResult Function(AccountGetByIdRequested value) getById,
    required TResult Function(AccountGetByCodeRequested value) getByCode,
    required TResult Function(AccountGetChildrenRequested value) getChildren,
    required TResult Function(AccountGetRootsRequested value) getRoots,
    required TResult Function(AccountGetPostingRequested value) getPosting,
    required TResult Function(AccountsSearchRequested value) search,
    required TResult Function(AccountInsertRequested value) insert,
    required TResult Function(AccountUpdateRequested value) update,
    required TResult Function(AccountDeleteRequested value) delete,
    required TResult Function(AccountsWatchDataReceived value) watchData,
    required TResult Function(AccountsWatchErrorReceived value) watchError,
    required TResult Function(AccountSetActiveRequested value) setActive,
  }) {
    final _that = this;
    switch (_that) {
      case AccountsLoadRequested():
        return load(_that);
      case AccountsWatchRequested():
        return watch(_that);
      case AccountGetByIdRequested():
        return getById(_that);
      case AccountGetByCodeRequested():
        return getByCode(_that);
      case AccountGetChildrenRequested():
        return getChildren(_that);
      case AccountGetRootsRequested():
        return getRoots(_that);
      case AccountGetPostingRequested():
        return getPosting(_that);
      case AccountsSearchRequested():
        return search(_that);
      case AccountInsertRequested():
        return insert(_that);
      case AccountUpdateRequested():
        return update(_that);
      case AccountDeleteRequested():
        return delete(_that);
      case AccountsWatchDataReceived():
        return watchData(_that);
      case AccountsWatchErrorReceived():
        return watchError(_that);
      case AccountSetActiveRequested():
        return setActive(_that);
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
    TResult? Function(AccountsLoadRequested value)? load,
    TResult? Function(AccountsWatchRequested value)? watch,
    TResult? Function(AccountGetByIdRequested value)? getById,
    TResult? Function(AccountGetByCodeRequested value)? getByCode,
    TResult? Function(AccountGetChildrenRequested value)? getChildren,
    TResult? Function(AccountGetRootsRequested value)? getRoots,
    TResult? Function(AccountGetPostingRequested value)? getPosting,
    TResult? Function(AccountsSearchRequested value)? search,
    TResult? Function(AccountInsertRequested value)? insert,
    TResult? Function(AccountUpdateRequested value)? update,
    TResult? Function(AccountDeleteRequested value)? delete,
    TResult? Function(AccountsWatchDataReceived value)? watchData,
    TResult? Function(AccountsWatchErrorReceived value)? watchError,
    TResult? Function(AccountSetActiveRequested value)? setActive,
  }) {
    final _that = this;
    switch (_that) {
      case AccountsLoadRequested() when load != null:
        return load(_that);
      case AccountsWatchRequested() when watch != null:
        return watch(_that);
      case AccountGetByIdRequested() when getById != null:
        return getById(_that);
      case AccountGetByCodeRequested() when getByCode != null:
        return getByCode(_that);
      case AccountGetChildrenRequested() when getChildren != null:
        return getChildren(_that);
      case AccountGetRootsRequested() when getRoots != null:
        return getRoots(_that);
      case AccountGetPostingRequested() when getPosting != null:
        return getPosting(_that);
      case AccountsSearchRequested() when search != null:
        return search(_that);
      case AccountInsertRequested() when insert != null:
        return insert(_that);
      case AccountUpdateRequested() when update != null:
        return update(_that);
      case AccountDeleteRequested() when delete != null:
        return delete(_that);
      case AccountsWatchDataReceived() when watchData != null:
        return watchData(_that);
      case AccountsWatchErrorReceived() when watchError != null:
        return watchError(_that);
      case AccountSetActiveRequested() when setActive != null:
        return setActive(_that);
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
    TResult Function()? watch,
    TResult Function(int id)? getById,
    TResult Function(String code)? getByCode,
    TResult Function(int parentId)? getChildren,
    TResult Function()? getRoots,
    TResult Function()? getPosting,
    TResult Function(String query)? search,
    TResult Function(Account account)? insert,
    TResult Function(int id, Account account)? update,
    TResult Function(int id)? delete,
    TResult Function(List<Account> accounts)? watchData,
    TResult Function(String message)? watchError,
    TResult Function(int id, bool active)? setActive,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AccountsLoadRequested() when load != null:
        return load();
      case AccountsWatchRequested() when watch != null:
        return watch();
      case AccountGetByIdRequested() when getById != null:
        return getById(_that.id);
      case AccountGetByCodeRequested() when getByCode != null:
        return getByCode(_that.code);
      case AccountGetChildrenRequested() when getChildren != null:
        return getChildren(_that.parentId);
      case AccountGetRootsRequested() when getRoots != null:
        return getRoots();
      case AccountGetPostingRequested() when getPosting != null:
        return getPosting();
      case AccountsSearchRequested() when search != null:
        return search(_that.query);
      case AccountInsertRequested() when insert != null:
        return insert(_that.account);
      case AccountUpdateRequested() when update != null:
        return update(_that.id, _that.account);
      case AccountDeleteRequested() when delete != null:
        return delete(_that.id);
      case AccountsWatchDataReceived() when watchData != null:
        return watchData(_that.accounts);
      case AccountsWatchErrorReceived() when watchError != null:
        return watchError(_that.message);
      case AccountSetActiveRequested() when setActive != null:
        return setActive(_that.id, _that.active);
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
    required TResult Function() watch,
    required TResult Function(int id) getById,
    required TResult Function(String code) getByCode,
    required TResult Function(int parentId) getChildren,
    required TResult Function() getRoots,
    required TResult Function() getPosting,
    required TResult Function(String query) search,
    required TResult Function(Account account) insert,
    required TResult Function(int id, Account account) update,
    required TResult Function(int id) delete,
    required TResult Function(List<Account> accounts) watchData,
    required TResult Function(String message) watchError,
    required TResult Function(int id, bool active) setActive,
  }) {
    final _that = this;
    switch (_that) {
      case AccountsLoadRequested():
        return load();
      case AccountsWatchRequested():
        return watch();
      case AccountGetByIdRequested():
        return getById(_that.id);
      case AccountGetByCodeRequested():
        return getByCode(_that.code);
      case AccountGetChildrenRequested():
        return getChildren(_that.parentId);
      case AccountGetRootsRequested():
        return getRoots();
      case AccountGetPostingRequested():
        return getPosting();
      case AccountsSearchRequested():
        return search(_that.query);
      case AccountInsertRequested():
        return insert(_that.account);
      case AccountUpdateRequested():
        return update(_that.id, _that.account);
      case AccountDeleteRequested():
        return delete(_that.id);
      case AccountsWatchDataReceived():
        return watchData(_that.accounts);
      case AccountsWatchErrorReceived():
        return watchError(_that.message);
      case AccountSetActiveRequested():
        return setActive(_that.id, _that.active);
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
    TResult? Function()? watch,
    TResult? Function(int id)? getById,
    TResult? Function(String code)? getByCode,
    TResult? Function(int parentId)? getChildren,
    TResult? Function()? getRoots,
    TResult? Function()? getPosting,
    TResult? Function(String query)? search,
    TResult? Function(Account account)? insert,
    TResult? Function(int id, Account account)? update,
    TResult? Function(int id)? delete,
    TResult? Function(List<Account> accounts)? watchData,
    TResult? Function(String message)? watchError,
    TResult? Function(int id, bool active)? setActive,
  }) {
    final _that = this;
    switch (_that) {
      case AccountsLoadRequested() when load != null:
        return load();
      case AccountsWatchRequested() when watch != null:
        return watch();
      case AccountGetByIdRequested() when getById != null:
        return getById(_that.id);
      case AccountGetByCodeRequested() when getByCode != null:
        return getByCode(_that.code);
      case AccountGetChildrenRequested() when getChildren != null:
        return getChildren(_that.parentId);
      case AccountGetRootsRequested() when getRoots != null:
        return getRoots();
      case AccountGetPostingRequested() when getPosting != null:
        return getPosting();
      case AccountsSearchRequested() when search != null:
        return search(_that.query);
      case AccountInsertRequested() when insert != null:
        return insert(_that.account);
      case AccountUpdateRequested() when update != null:
        return update(_that.id, _that.account);
      case AccountDeleteRequested() when delete != null:
        return delete(_that.id);
      case AccountsWatchDataReceived() when watchData != null:
        return watchData(_that.accounts);
      case AccountsWatchErrorReceived() when watchError != null:
        return watchError(_that.message);
      case AccountSetActiveRequested() when setActive != null:
        return setActive(_that.id, _that.active);
      case _:
        return null;
    }
  }
}

/// @nodoc

class AccountsLoadRequested implements AccountsEvent {
  const AccountsLoadRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountsLoadRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountsEvent.load()';
  }
}

/// @nodoc

class AccountsWatchRequested implements AccountsEvent {
  const AccountsWatchRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountsWatchRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountsEvent.watch()';
  }
}

/// @nodoc

class AccountGetByIdRequested implements AccountsEvent {
  const AccountGetByIdRequested(this.id);

  final int id;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountGetByIdRequestedCopyWith<AccountGetByIdRequested> get copyWith =>
      _$AccountGetByIdRequestedCopyWithImpl<AccountGetByIdRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountGetByIdRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'AccountsEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $AccountGetByIdRequestedCopyWith<$Res>
    implements $AccountsEventCopyWith<$Res> {
  factory $AccountGetByIdRequestedCopyWith(AccountGetByIdRequested value,
          $Res Function(AccountGetByIdRequested) _then) =
      _$AccountGetByIdRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$AccountGetByIdRequestedCopyWithImpl<$Res>
    implements $AccountGetByIdRequestedCopyWith<$Res> {
  _$AccountGetByIdRequestedCopyWithImpl(this._self, this._then);

  final AccountGetByIdRequested _self;
  final $Res Function(AccountGetByIdRequested) _then;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(AccountGetByIdRequested(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class AccountGetByCodeRequested implements AccountsEvent {
  const AccountGetByCodeRequested(this.code);

  final String code;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountGetByCodeRequestedCopyWith<AccountGetByCodeRequested> get copyWith =>
      _$AccountGetByCodeRequestedCopyWithImpl<AccountGetByCodeRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountGetByCodeRequested &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @override
  String toString() {
    return 'AccountsEvent.getByCode(code: $code)';
  }
}

/// @nodoc
abstract mixin class $AccountGetByCodeRequestedCopyWith<$Res>
    implements $AccountsEventCopyWith<$Res> {
  factory $AccountGetByCodeRequestedCopyWith(AccountGetByCodeRequested value,
          $Res Function(AccountGetByCodeRequested) _then) =
      _$AccountGetByCodeRequestedCopyWithImpl;
  @useResult
  $Res call({String code});
}

/// @nodoc
class _$AccountGetByCodeRequestedCopyWithImpl<$Res>
    implements $AccountGetByCodeRequestedCopyWith<$Res> {
  _$AccountGetByCodeRequestedCopyWithImpl(this._self, this._then);

  final AccountGetByCodeRequested _self;
  final $Res Function(AccountGetByCodeRequested) _then;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
  }) {
    return _then(AccountGetByCodeRequested(
      null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class AccountGetChildrenRequested implements AccountsEvent {
  const AccountGetChildrenRequested(this.parentId);

  final int parentId;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountGetChildrenRequestedCopyWith<AccountGetChildrenRequested>
      get copyWith => _$AccountGetChildrenRequestedCopyWithImpl<
          AccountGetChildrenRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountGetChildrenRequested &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, parentId);

  @override
  String toString() {
    return 'AccountsEvent.getChildren(parentId: $parentId)';
  }
}

/// @nodoc
abstract mixin class $AccountGetChildrenRequestedCopyWith<$Res>
    implements $AccountsEventCopyWith<$Res> {
  factory $AccountGetChildrenRequestedCopyWith(
          AccountGetChildrenRequested value,
          $Res Function(AccountGetChildrenRequested) _then) =
      _$AccountGetChildrenRequestedCopyWithImpl;
  @useResult
  $Res call({int parentId});
}

/// @nodoc
class _$AccountGetChildrenRequestedCopyWithImpl<$Res>
    implements $AccountGetChildrenRequestedCopyWith<$Res> {
  _$AccountGetChildrenRequestedCopyWithImpl(this._self, this._then);

  final AccountGetChildrenRequested _self;
  final $Res Function(AccountGetChildrenRequested) _then;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? parentId = null,
  }) {
    return _then(AccountGetChildrenRequested(
      null == parentId
          ? _self.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class AccountGetRootsRequested implements AccountsEvent {
  const AccountGetRootsRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountGetRootsRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountsEvent.getRoots()';
  }
}

/// @nodoc

class AccountGetPostingRequested implements AccountsEvent {
  const AccountGetPostingRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountGetPostingRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountsEvent.getPosting()';
  }
}

/// @nodoc

class AccountsSearchRequested implements AccountsEvent {
  const AccountsSearchRequested(this.query);

  final String query;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountsSearchRequestedCopyWith<AccountsSearchRequested> get copyWith =>
      _$AccountsSearchRequestedCopyWithImpl<AccountsSearchRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountsSearchRequested &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  @override
  String toString() {
    return 'AccountsEvent.search(query: $query)';
  }
}

/// @nodoc
abstract mixin class $AccountsSearchRequestedCopyWith<$Res>
    implements $AccountsEventCopyWith<$Res> {
  factory $AccountsSearchRequestedCopyWith(AccountsSearchRequested value,
          $Res Function(AccountsSearchRequested) _then) =
      _$AccountsSearchRequestedCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class _$AccountsSearchRequestedCopyWithImpl<$Res>
    implements $AccountsSearchRequestedCopyWith<$Res> {
  _$AccountsSearchRequestedCopyWithImpl(this._self, this._then);

  final AccountsSearchRequested _self;
  final $Res Function(AccountsSearchRequested) _then;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(AccountsSearchRequested(
      null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class AccountInsertRequested implements AccountsEvent {
  const AccountInsertRequested(this.account);

  final Account account;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountInsertRequestedCopyWith<AccountInsertRequested> get copyWith =>
      _$AccountInsertRequestedCopyWithImpl<AccountInsertRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountInsertRequested &&
            (identical(other.account, account) || other.account == account));
  }

  @override
  int get hashCode => Object.hash(runtimeType, account);

  @override
  String toString() {
    return 'AccountsEvent.insert(account: $account)';
  }
}

/// @nodoc
abstract mixin class $AccountInsertRequestedCopyWith<$Res>
    implements $AccountsEventCopyWith<$Res> {
  factory $AccountInsertRequestedCopyWith(AccountInsertRequested value,
          $Res Function(AccountInsertRequested) _then) =
      _$AccountInsertRequestedCopyWithImpl;
  @useResult
  $Res call({Account account});

  $AccountCopyWith<$Res> get account;
}

/// @nodoc
class _$AccountInsertRequestedCopyWithImpl<$Res>
    implements $AccountInsertRequestedCopyWith<$Res> {
  _$AccountInsertRequestedCopyWithImpl(this._self, this._then);

  final AccountInsertRequested _self;
  final $Res Function(AccountInsertRequested) _then;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? account = null,
  }) {
    return _then(AccountInsertRequested(
      null == account
          ? _self.account
          : account // ignore: cast_nullable_to_non_nullable
              as Account,
    ));
  }

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccountCopyWith<$Res> get account {
    return $AccountCopyWith<$Res>(_self.account, (value) {
      return _then(_self.copyWith(account: value));
    });
  }
}

/// @nodoc

class AccountUpdateRequested implements AccountsEvent {
  const AccountUpdateRequested({required this.id, required this.account});

  final int id;
  final Account account;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountUpdateRequestedCopyWith<AccountUpdateRequested> get copyWith =>
      _$AccountUpdateRequestedCopyWithImpl<AccountUpdateRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountUpdateRequested &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.account, account) || other.account == account));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, account);

  @override
  String toString() {
    return 'AccountsEvent.update(id: $id, account: $account)';
  }
}

/// @nodoc
abstract mixin class $AccountUpdateRequestedCopyWith<$Res>
    implements $AccountsEventCopyWith<$Res> {
  factory $AccountUpdateRequestedCopyWith(AccountUpdateRequested value,
          $Res Function(AccountUpdateRequested) _then) =
      _$AccountUpdateRequestedCopyWithImpl;
  @useResult
  $Res call({int id, Account account});

  $AccountCopyWith<$Res> get account;
}

/// @nodoc
class _$AccountUpdateRequestedCopyWithImpl<$Res>
    implements $AccountUpdateRequestedCopyWith<$Res> {
  _$AccountUpdateRequestedCopyWithImpl(this._self, this._then);

  final AccountUpdateRequested _self;
  final $Res Function(AccountUpdateRequested) _then;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? account = null,
  }) {
    return _then(AccountUpdateRequested(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      account: null == account
          ? _self.account
          : account // ignore: cast_nullable_to_non_nullable
              as Account,
    ));
  }

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccountCopyWith<$Res> get account {
    return $AccountCopyWith<$Res>(_self.account, (value) {
      return _then(_self.copyWith(account: value));
    });
  }
}

/// @nodoc

class AccountDeleteRequested implements AccountsEvent {
  const AccountDeleteRequested(this.id);

  final int id;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountDeleteRequestedCopyWith<AccountDeleteRequested> get copyWith =>
      _$AccountDeleteRequestedCopyWithImpl<AccountDeleteRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountDeleteRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'AccountsEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $AccountDeleteRequestedCopyWith<$Res>
    implements $AccountsEventCopyWith<$Res> {
  factory $AccountDeleteRequestedCopyWith(AccountDeleteRequested value,
          $Res Function(AccountDeleteRequested) _then) =
      _$AccountDeleteRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$AccountDeleteRequestedCopyWithImpl<$Res>
    implements $AccountDeleteRequestedCopyWith<$Res> {
  _$AccountDeleteRequestedCopyWithImpl(this._self, this._then);

  final AccountDeleteRequested _self;
  final $Res Function(AccountDeleteRequested) _then;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(AccountDeleteRequested(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class AccountsWatchDataReceived implements AccountsEvent {
  const AccountsWatchDataReceived(final List<Account> accounts)
      : _accounts = accounts;

  final List<Account> _accounts;
  List<Account> get accounts {
    if (_accounts is EqualUnmodifiableListView) return _accounts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_accounts);
  }

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountsWatchDataReceivedCopyWith<AccountsWatchDataReceived> get copyWith =>
      _$AccountsWatchDataReceivedCopyWithImpl<AccountsWatchDataReceived>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountsWatchDataReceived &&
            const DeepCollectionEquality().equals(other._accounts, _accounts));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_accounts));

  @override
  String toString() {
    return 'AccountsEvent.watchData(accounts: $accounts)';
  }
}

/// @nodoc
abstract mixin class $AccountsWatchDataReceivedCopyWith<$Res>
    implements $AccountsEventCopyWith<$Res> {
  factory $AccountsWatchDataReceivedCopyWith(AccountsWatchDataReceived value,
          $Res Function(AccountsWatchDataReceived) _then) =
      _$AccountsWatchDataReceivedCopyWithImpl;
  @useResult
  $Res call({List<Account> accounts});
}

/// @nodoc
class _$AccountsWatchDataReceivedCopyWithImpl<$Res>
    implements $AccountsWatchDataReceivedCopyWith<$Res> {
  _$AccountsWatchDataReceivedCopyWithImpl(this._self, this._then);

  final AccountsWatchDataReceived _self;
  final $Res Function(AccountsWatchDataReceived) _then;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accounts = null,
  }) {
    return _then(AccountsWatchDataReceived(
      null == accounts
          ? _self._accounts
          : accounts // ignore: cast_nullable_to_non_nullable
              as List<Account>,
    ));
  }
}

/// @nodoc

class AccountsWatchErrorReceived implements AccountsEvent {
  const AccountsWatchErrorReceived(this.message);

  final String message;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountsWatchErrorReceivedCopyWith<AccountsWatchErrorReceived>
      get copyWith =>
          _$AccountsWatchErrorReceivedCopyWithImpl<AccountsWatchErrorReceived>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountsWatchErrorReceived &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AccountsEvent.watchError(message: $message)';
  }
}

/// @nodoc
abstract mixin class $AccountsWatchErrorReceivedCopyWith<$Res>
    implements $AccountsEventCopyWith<$Res> {
  factory $AccountsWatchErrorReceivedCopyWith(AccountsWatchErrorReceived value,
          $Res Function(AccountsWatchErrorReceived) _then) =
      _$AccountsWatchErrorReceivedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$AccountsWatchErrorReceivedCopyWithImpl<$Res>
    implements $AccountsWatchErrorReceivedCopyWith<$Res> {
  _$AccountsWatchErrorReceivedCopyWithImpl(this._self, this._then);

  final AccountsWatchErrorReceived _self;
  final $Res Function(AccountsWatchErrorReceived) _then;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(AccountsWatchErrorReceived(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class AccountSetActiveRequested implements AccountsEvent {
  const AccountSetActiveRequested({required this.id, required this.active});

  final int id;
  final bool active;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountSetActiveRequestedCopyWith<AccountSetActiveRequested> get copyWith =>
      _$AccountSetActiveRequestedCopyWithImpl<AccountSetActiveRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountSetActiveRequested &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.active, active) || other.active == active));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, active);

  @override
  String toString() {
    return 'AccountsEvent.setActive(id: $id, active: $active)';
  }
}

/// @nodoc
abstract mixin class $AccountSetActiveRequestedCopyWith<$Res>
    implements $AccountsEventCopyWith<$Res> {
  factory $AccountSetActiveRequestedCopyWith(AccountSetActiveRequested value,
          $Res Function(AccountSetActiveRequested) _then) =
      _$AccountSetActiveRequestedCopyWithImpl;
  @useResult
  $Res call({int id, bool active});
}

/// @nodoc
class _$AccountSetActiveRequestedCopyWithImpl<$Res>
    implements $AccountSetActiveRequestedCopyWith<$Res> {
  _$AccountSetActiveRequestedCopyWithImpl(this._self, this._then);

  final AccountSetActiveRequested _self;
  final $Res Function(AccountSetActiveRequested) _then;

  /// Create a copy of AccountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? active = null,
  }) {
    return _then(AccountSetActiveRequested(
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

// dart format on
