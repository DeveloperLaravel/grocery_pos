// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entries_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JournalEntriesState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is JournalEntriesState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'JournalEntriesState()';
  }
}

/// @nodoc
class $JournalEntriesStateCopyWith<$Res> {
  $JournalEntriesStateCopyWith(
      JournalEntriesState _, $Res Function(JournalEntriesState) __);
}

/// Adds pattern-matching-related methods to [JournalEntriesState].
extension JournalEntriesStatePatterns on JournalEntriesState {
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
    TResult Function(JournalEntriesInitial value)? initial,
    TResult Function(JournalEntriesLoading value)? loading,
    TResult Function(JournalEntriesLoaded value)? loaded,
    TResult Function(JournalEntryDetailsLoaded value)? entryLoaded,
    TResult Function(JournalEntriesSuccess value)? success,
    TResult Function(JournalEntriesError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesInitial() when initial != null:
        return initial(_that);
      case JournalEntriesLoading() when loading != null:
        return loading(_that);
      case JournalEntriesLoaded() when loaded != null:
        return loaded(_that);
      case JournalEntryDetailsLoaded() when entryLoaded != null:
        return entryLoaded(_that);
      case JournalEntriesSuccess() when success != null:
        return success(_that);
      case JournalEntriesError() when error != null:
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
    required TResult Function(JournalEntriesInitial value) initial,
    required TResult Function(JournalEntriesLoading value) loading,
    required TResult Function(JournalEntriesLoaded value) loaded,
    required TResult Function(JournalEntryDetailsLoaded value) entryLoaded,
    required TResult Function(JournalEntriesSuccess value) success,
    required TResult Function(JournalEntriesError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesInitial():
        return initial(_that);
      case JournalEntriesLoading():
        return loading(_that);
      case JournalEntriesLoaded():
        return loaded(_that);
      case JournalEntryDetailsLoaded():
        return entryLoaded(_that);
      case JournalEntriesSuccess():
        return success(_that);
      case JournalEntriesError():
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
    TResult? Function(JournalEntriesInitial value)? initial,
    TResult? Function(JournalEntriesLoading value)? loading,
    TResult? Function(JournalEntriesLoaded value)? loaded,
    TResult? Function(JournalEntryDetailsLoaded value)? entryLoaded,
    TResult? Function(JournalEntriesSuccess value)? success,
    TResult? Function(JournalEntriesError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesInitial() when initial != null:
        return initial(_that);
      case JournalEntriesLoading() when loading != null:
        return loading(_that);
      case JournalEntriesLoaded() when loaded != null:
        return loaded(_that);
      case JournalEntryDetailsLoaded() when entryLoaded != null:
        return entryLoaded(_that);
      case JournalEntriesSuccess() when success != null:
        return success(_that);
      case JournalEntriesError() when error != null:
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
    TResult Function(List<JournalEntry> entries)? loaded,
    TResult Function(JournalEntry? entry)? entryLoaded,
    TResult Function(String message)? success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesInitial() when initial != null:
        return initial();
      case JournalEntriesLoading() when loading != null:
        return loading();
      case JournalEntriesLoaded() when loaded != null:
        return loaded(_that.entries);
      case JournalEntryDetailsLoaded() when entryLoaded != null:
        return entryLoaded(_that.entry);
      case JournalEntriesSuccess() when success != null:
        return success(_that.message);
      case JournalEntriesError() when error != null:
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
    required TResult Function(List<JournalEntry> entries) loaded,
    required TResult Function(JournalEntry? entry) entryLoaded,
    required TResult Function(String message) success,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesInitial():
        return initial();
      case JournalEntriesLoading():
        return loading();
      case JournalEntriesLoaded():
        return loaded(_that.entries);
      case JournalEntryDetailsLoaded():
        return entryLoaded(_that.entry);
      case JournalEntriesSuccess():
        return success(_that.message);
      case JournalEntriesError():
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
    TResult? Function(List<JournalEntry> entries)? loaded,
    TResult? Function(JournalEntry? entry)? entryLoaded,
    TResult? Function(String message)? success,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesInitial() when initial != null:
        return initial();
      case JournalEntriesLoading() when loading != null:
        return loading();
      case JournalEntriesLoaded() when loaded != null:
        return loaded(_that.entries);
      case JournalEntryDetailsLoaded() when entryLoaded != null:
        return entryLoaded(_that.entry);
      case JournalEntriesSuccess() when success != null:
        return success(_that.message);
      case JournalEntriesError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class JournalEntriesInitial implements JournalEntriesState {
  const JournalEntriesInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is JournalEntriesInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'JournalEntriesState.initial()';
  }
}

/// @nodoc

class JournalEntriesLoading implements JournalEntriesState {
  const JournalEntriesLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is JournalEntriesLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'JournalEntriesState.loading()';
  }
}

/// @nodoc

class JournalEntriesLoaded implements JournalEntriesState {
  const JournalEntriesLoaded(final List<JournalEntry> entries)
      : _entries = entries;

  final List<JournalEntry> _entries;
  List<JournalEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  /// Create a copy of JournalEntriesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntriesLoadedCopyWith<JournalEntriesLoaded> get copyWith =>
      _$JournalEntriesLoadedCopyWithImpl<JournalEntriesLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntriesLoaded &&
            const DeepCollectionEquality().equals(other._entries, _entries));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_entries));

  @override
  String toString() {
    return 'JournalEntriesState.loaded(entries: $entries)';
  }
}

/// @nodoc
abstract mixin class $JournalEntriesLoadedCopyWith<$Res>
    implements $JournalEntriesStateCopyWith<$Res> {
  factory $JournalEntriesLoadedCopyWith(JournalEntriesLoaded value,
          $Res Function(JournalEntriesLoaded) _then) =
      _$JournalEntriesLoadedCopyWithImpl;
  @useResult
  $Res call({List<JournalEntry> entries});
}

/// @nodoc
class _$JournalEntriesLoadedCopyWithImpl<$Res>
    implements $JournalEntriesLoadedCopyWith<$Res> {
  _$JournalEntriesLoadedCopyWithImpl(this._self, this._then);

  final JournalEntriesLoaded _self;
  final $Res Function(JournalEntriesLoaded) _then;

  /// Create a copy of JournalEntriesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? entries = null,
  }) {
    return _then(JournalEntriesLoaded(
      null == entries
          ? _self._entries
          : entries // ignore: cast_nullable_to_non_nullable
              as List<JournalEntry>,
    ));
  }
}

/// @nodoc

class JournalEntryDetailsLoaded implements JournalEntriesState {
  const JournalEntryDetailsLoaded(this.entry);

  final JournalEntry? entry;

  /// Create a copy of JournalEntriesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryDetailsLoadedCopyWith<JournalEntryDetailsLoaded> get copyWith =>
      _$JournalEntryDetailsLoadedCopyWithImpl<JournalEntryDetailsLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryDetailsLoaded &&
            (identical(other.entry, entry) || other.entry == entry));
  }

  @override
  int get hashCode => Object.hash(runtimeType, entry);

  @override
  String toString() {
    return 'JournalEntriesState.entryLoaded(entry: $entry)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryDetailsLoadedCopyWith<$Res>
    implements $JournalEntriesStateCopyWith<$Res> {
  factory $JournalEntryDetailsLoadedCopyWith(JournalEntryDetailsLoaded value,
          $Res Function(JournalEntryDetailsLoaded) _then) =
      _$JournalEntryDetailsLoadedCopyWithImpl;
  @useResult
  $Res call({JournalEntry? entry});

  $JournalEntryCopyWith<$Res>? get entry;
}

/// @nodoc
class _$JournalEntryDetailsLoadedCopyWithImpl<$Res>
    implements $JournalEntryDetailsLoadedCopyWith<$Res> {
  _$JournalEntryDetailsLoadedCopyWithImpl(this._self, this._then);

  final JournalEntryDetailsLoaded _self;
  final $Res Function(JournalEntryDetailsLoaded) _then;

  /// Create a copy of JournalEntriesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? entry = freezed,
  }) {
    return _then(JournalEntryDetailsLoaded(
      freezed == entry
          ? _self.entry
          : entry // ignore: cast_nullable_to_non_nullable
              as JournalEntry?,
    ));
  }

  /// Create a copy of JournalEntriesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $JournalEntryCopyWith<$Res>? get entry {
    if (_self.entry == null) {
      return null;
    }

    return $JournalEntryCopyWith<$Res>(_self.entry!, (value) {
      return _then(_self.copyWith(entry: value));
    });
  }
}

/// @nodoc

class JournalEntriesSuccess implements JournalEntriesState {
  const JournalEntriesSuccess({required this.message});

  final String message;

  /// Create a copy of JournalEntriesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntriesSuccessCopyWith<JournalEntriesSuccess> get copyWith =>
      _$JournalEntriesSuccessCopyWithImpl<JournalEntriesSuccess>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntriesSuccess &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'JournalEntriesState.success(message: $message)';
  }
}

/// @nodoc
abstract mixin class $JournalEntriesSuccessCopyWith<$Res>
    implements $JournalEntriesStateCopyWith<$Res> {
  factory $JournalEntriesSuccessCopyWith(JournalEntriesSuccess value,
          $Res Function(JournalEntriesSuccess) _then) =
      _$JournalEntriesSuccessCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$JournalEntriesSuccessCopyWithImpl<$Res>
    implements $JournalEntriesSuccessCopyWith<$Res> {
  _$JournalEntriesSuccessCopyWithImpl(this._self, this._then);

  final JournalEntriesSuccess _self;
  final $Res Function(JournalEntriesSuccess) _then;

  /// Create a copy of JournalEntriesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(JournalEntriesSuccess(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class JournalEntriesError implements JournalEntriesState {
  const JournalEntriesError(this.message);

  final String message;

  /// Create a copy of JournalEntriesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntriesErrorCopyWith<JournalEntriesError> get copyWith =>
      _$JournalEntriesErrorCopyWithImpl<JournalEntriesError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntriesError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'JournalEntriesState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $JournalEntriesErrorCopyWith<$Res>
    implements $JournalEntriesStateCopyWith<$Res> {
  factory $JournalEntriesErrorCopyWith(
          JournalEntriesError value, $Res Function(JournalEntriesError) _then) =
      _$JournalEntriesErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$JournalEntriesErrorCopyWithImpl<$Res>
    implements $JournalEntriesErrorCopyWith<$Res> {
  _$JournalEntriesErrorCopyWithImpl(this._self, this._then);

  final JournalEntriesError _self;
  final $Res Function(JournalEntriesError) _then;

  /// Create a copy of JournalEntriesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(JournalEntriesError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
