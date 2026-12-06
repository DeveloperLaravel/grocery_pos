// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'accounts_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountsState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountsState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountsState()';
  }
}

/// @nodoc
class $AccountsStateCopyWith<$Res> {
  $AccountsStateCopyWith(AccountsState _, $Res Function(AccountsState) __);
}

/// Adds pattern-matching-related methods to [AccountsState].
extension AccountsStatePatterns on AccountsState {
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
    TResult Function(AccountsInitial value)? initial,
    TResult Function(AccountsLoading value)? loading,
    TResult Function(AccountsLoaded value)? loaded,
    TResult Function(AccountDetailsLoaded value)? accountLoaded,
    TResult Function(AccountsSuccess value)? success,
    TResult Function(AccountsError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AccountsInitial() when initial != null:
        return initial(_that);
      case AccountsLoading() when loading != null:
        return loading(_that);
      case AccountsLoaded() when loaded != null:
        return loaded(_that);
      case AccountDetailsLoaded() when accountLoaded != null:
        return accountLoaded(_that);
      case AccountsSuccess() when success != null:
        return success(_that);
      case AccountsError() when error != null:
        return error(_that);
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
    required TResult Function(AccountsInitial value) initial,
    required TResult Function(AccountsLoading value) loading,
    required TResult Function(AccountsLoaded value) loaded,
    required TResult Function(AccountDetailsLoaded value) accountLoaded,
    required TResult Function(AccountsSuccess value) success,
    required TResult Function(AccountsError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case AccountsInitial():
        return initial(_that);
      case AccountsLoading():
        return loading(_that);
      case AccountsLoaded():
        return loaded(_that);
      case AccountDetailsLoaded():
        return accountLoaded(_that);
      case AccountsSuccess():
        return success(_that);
      case AccountsError():
        return error(_that);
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
    TResult? Function(AccountsInitial value)? initial,
    TResult? Function(AccountsLoading value)? loading,
    TResult? Function(AccountsLoaded value)? loaded,
    TResult? Function(AccountDetailsLoaded value)? accountLoaded,
    TResult? Function(AccountsSuccess value)? success,
    TResult? Function(AccountsError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case AccountsInitial() when initial != null:
        return initial(_that);
      case AccountsLoading() when loading != null:
        return loading(_that);
      case AccountsLoaded() when loaded != null:
        return loaded(_that);
      case AccountDetailsLoaded() when accountLoaded != null:
        return accountLoaded(_that);
      case AccountsSuccess() when success != null:
        return success(_that);
      case AccountsError() when error != null:
        return error(_that);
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
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Account> accounts)? loaded,
    TResult Function(Account? account)? accountLoaded,
    TResult Function(String message)? success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AccountsInitial() when initial != null:
        return initial();
      case AccountsLoading() when loading != null:
        return loading();
      case AccountsLoaded() when loaded != null:
        return loaded(_that.accounts);
      case AccountDetailsLoaded() when accountLoaded != null:
        return accountLoaded(_that.account);
      case AccountsSuccess() when success != null:
        return success(_that.message);
      case AccountsError() when error != null:
        return error(_that.message);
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
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Account> accounts) loaded,
    required TResult Function(Account? account) accountLoaded,
    required TResult Function(String message) success,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case AccountsInitial():
        return initial();
      case AccountsLoading():
        return loading();
      case AccountsLoaded():
        return loaded(_that.accounts);
      case AccountDetailsLoaded():
        return accountLoaded(_that.account);
      case AccountsSuccess():
        return success(_that.message);
      case AccountsError():
        return error(_that.message);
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
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Account> accounts)? loaded,
    TResult? Function(Account? account)? accountLoaded,
    TResult? Function(String message)? success,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case AccountsInitial() when initial != null:
        return initial();
      case AccountsLoading() when loading != null:
        return loading();
      case AccountsLoaded() when loaded != null:
        return loaded(_that.accounts);
      case AccountDetailsLoaded() when accountLoaded != null:
        return accountLoaded(_that.account);
      case AccountsSuccess() when success != null:
        return success(_that.message);
      case AccountsError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class AccountsInitial implements AccountsState {
  const AccountsInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountsInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountsState.initial()';
  }
}

/// @nodoc

class AccountsLoading implements AccountsState {
  const AccountsLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountsLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountsState.loading()';
  }
}

/// @nodoc

class AccountsLoaded implements AccountsState {
  const AccountsLoaded(final List<Account> accounts) : _accounts = accounts;

  final List<Account> _accounts;
  List<Account> get accounts {
    if (_accounts is EqualUnmodifiableListView) return _accounts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_accounts);
  }

  /// Create a copy of AccountsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountsLoadedCopyWith<AccountsLoaded> get copyWith =>
      _$AccountsLoadedCopyWithImpl<AccountsLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountsLoaded &&
            const DeepCollectionEquality().equals(other._accounts, _accounts));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_accounts));

  @override
  String toString() {
    return 'AccountsState.loaded(accounts: $accounts)';
  }
}

/// @nodoc
abstract mixin class $AccountsLoadedCopyWith<$Res>
    implements $AccountsStateCopyWith<$Res> {
  factory $AccountsLoadedCopyWith(
          AccountsLoaded value, $Res Function(AccountsLoaded) _then) =
      _$AccountsLoadedCopyWithImpl;
  @useResult
  $Res call({List<Account> accounts});
}

/// @nodoc
class _$AccountsLoadedCopyWithImpl<$Res>
    implements $AccountsLoadedCopyWith<$Res> {
  _$AccountsLoadedCopyWithImpl(this._self, this._then);

  final AccountsLoaded _self;
  final $Res Function(AccountsLoaded) _then;

  /// Create a copy of AccountsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accounts = null,
  }) {
    return _then(AccountsLoaded(
      null == accounts
          ? _self._accounts
          : accounts // ignore: cast_nullable_to_non_nullable
              as List<Account>,
    ));
  }
}

/// @nodoc

class AccountDetailsLoaded implements AccountsState {
  const AccountDetailsLoaded(this.account);

  final Account? account;

  /// Create a copy of AccountsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountDetailsLoadedCopyWith<AccountDetailsLoaded> get copyWith =>
      _$AccountDetailsLoadedCopyWithImpl<AccountDetailsLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountDetailsLoaded &&
            (identical(other.account, account) || other.account == account));
  }

  @override
  int get hashCode => Object.hash(runtimeType, account);

  @override
  String toString() {
    return 'AccountsState.accountLoaded(account: $account)';
  }
}

/// @nodoc
abstract mixin class $AccountDetailsLoadedCopyWith<$Res>
    implements $AccountsStateCopyWith<$Res> {
  factory $AccountDetailsLoadedCopyWith(AccountDetailsLoaded value,
          $Res Function(AccountDetailsLoaded) _then) =
      _$AccountDetailsLoadedCopyWithImpl;
  @useResult
  $Res call({Account? account});

  $AccountCopyWith<$Res>? get account;
}

/// @nodoc
class _$AccountDetailsLoadedCopyWithImpl<$Res>
    implements $AccountDetailsLoadedCopyWith<$Res> {
  _$AccountDetailsLoadedCopyWithImpl(this._self, this._then);

  final AccountDetailsLoaded _self;
  final $Res Function(AccountDetailsLoaded) _then;

  /// Create a copy of AccountsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? account = freezed,
  }) {
    return _then(AccountDetailsLoaded(
      freezed == account
          ? _self.account
          : account // ignore: cast_nullable_to_non_nullable
              as Account?,
    ));
  }

  /// Create a copy of AccountsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccountCopyWith<$Res>? get account {
    if (_self.account == null) {
      return null;
    }

    return $AccountCopyWith<$Res>(_self.account!, (value) {
      return _then(_self.copyWith(account: value));
    });
  }
}

/// @nodoc

class AccountsSuccess implements AccountsState {
  const AccountsSuccess({required this.message});

  final String message;

  /// Create a copy of AccountsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountsSuccessCopyWith<AccountsSuccess> get copyWith =>
      _$AccountsSuccessCopyWithImpl<AccountsSuccess>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountsSuccess &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AccountsState.success(message: $message)';
  }
}

/// @nodoc
abstract mixin class $AccountsSuccessCopyWith<$Res>
    implements $AccountsStateCopyWith<$Res> {
  factory $AccountsSuccessCopyWith(
          AccountsSuccess value, $Res Function(AccountsSuccess) _then) =
      _$AccountsSuccessCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$AccountsSuccessCopyWithImpl<$Res>
    implements $AccountsSuccessCopyWith<$Res> {
  _$AccountsSuccessCopyWithImpl(this._self, this._then);

  final AccountsSuccess _self;
  final $Res Function(AccountsSuccess) _then;

  /// Create a copy of AccountsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(AccountsSuccess(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class AccountsError implements AccountsState {
  const AccountsError(this.message);

  final String message;

  /// Create a copy of AccountsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountsErrorCopyWith<AccountsError> get copyWith =>
      _$AccountsErrorCopyWithImpl<AccountsError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountsError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AccountsState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $AccountsErrorCopyWith<$Res>
    implements $AccountsStateCopyWith<$Res> {
  factory $AccountsErrorCopyWith(
          AccountsError value, $Res Function(AccountsError) _then) =
      _$AccountsErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$AccountsErrorCopyWithImpl<$Res>
    implements $AccountsErrorCopyWith<$Res> {
  _$AccountsErrorCopyWithImpl(this._self, this._then);

  final AccountsError _self;
  final $Res Function(AccountsError) _then;

  /// Create a copy of AccountsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(AccountsError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
