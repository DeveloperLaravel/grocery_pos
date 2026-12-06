// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entries_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JournalEntriesEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is JournalEntriesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'JournalEntriesEvent()';
  }
}

/// @nodoc
class $JournalEntriesEventCopyWith<$Res> {
  $JournalEntriesEventCopyWith(
      JournalEntriesEvent _, $Res Function(JournalEntriesEvent) __);
}

/// Adds pattern-matching-related methods to [JournalEntriesEvent].
extension JournalEntriesEventPatterns on JournalEntriesEvent {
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
    TResult Function(JournalEntriesLoadRequested value)? load,
    TResult Function(JournalEntriesWatchRequested value)? watch,
    TResult Function(JournalEntriesWatchDataReceived value)? watchData,
    TResult Function(JournalEntriesWatchErrorReceived value)? watchError,
    TResult Function(JournalEntryGetByIdRequested value)? getById,
    TResult Function(JournalEntryGetByNumberRequested value)? getByNumber,
    TResult Function(JournalEntriesGetByStatusRequested value)? getByStatus,
    TResult Function(JournalEntriesGetByDateRangeRequested value)?
        getByDateRange,
    TResult Function(JournalEntryInsertRequested value)? insert,
    TResult Function(JournalEntryUpdateRequested value)? update,
    TResult Function(JournalEntryDeleteDraftRequested value)? deleteDraft,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesLoadRequested() when load != null:
        return load(_that);
      case JournalEntriesWatchRequested() when watch != null:
        return watch(_that);
      case JournalEntriesWatchDataReceived() when watchData != null:
        return watchData(_that);
      case JournalEntriesWatchErrorReceived() when watchError != null:
        return watchError(_that);
      case JournalEntryGetByIdRequested() when getById != null:
        return getById(_that);
      case JournalEntryGetByNumberRequested() when getByNumber != null:
        return getByNumber(_that);
      case JournalEntriesGetByStatusRequested() when getByStatus != null:
        return getByStatus(_that);
      case JournalEntriesGetByDateRangeRequested() when getByDateRange != null:
        return getByDateRange(_that);
      case JournalEntryInsertRequested() when insert != null:
        return insert(_that);
      case JournalEntryUpdateRequested() when update != null:
        return update(_that);
      case JournalEntryDeleteDraftRequested() when deleteDraft != null:
        return deleteDraft(_that);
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
    required TResult Function(JournalEntriesLoadRequested value) load,
    required TResult Function(JournalEntriesWatchRequested value) watch,
    required TResult Function(JournalEntriesWatchDataReceived value) watchData,
    required TResult Function(JournalEntriesWatchErrorReceived value)
        watchError,
    required TResult Function(JournalEntryGetByIdRequested value) getById,
    required TResult Function(JournalEntryGetByNumberRequested value)
        getByNumber,
    required TResult Function(JournalEntriesGetByStatusRequested value)
        getByStatus,
    required TResult Function(JournalEntriesGetByDateRangeRequested value)
        getByDateRange,
    required TResult Function(JournalEntryInsertRequested value) insert,
    required TResult Function(JournalEntryUpdateRequested value) update,
    required TResult Function(JournalEntryDeleteDraftRequested value)
        deleteDraft,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesLoadRequested():
        return load(_that);
      case JournalEntriesWatchRequested():
        return watch(_that);
      case JournalEntriesWatchDataReceived():
        return watchData(_that);
      case JournalEntriesWatchErrorReceived():
        return watchError(_that);
      case JournalEntryGetByIdRequested():
        return getById(_that);
      case JournalEntryGetByNumberRequested():
        return getByNumber(_that);
      case JournalEntriesGetByStatusRequested():
        return getByStatus(_that);
      case JournalEntriesGetByDateRangeRequested():
        return getByDateRange(_that);
      case JournalEntryInsertRequested():
        return insert(_that);
      case JournalEntryUpdateRequested():
        return update(_that);
      case JournalEntryDeleteDraftRequested():
        return deleteDraft(_that);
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
    TResult? Function(JournalEntriesLoadRequested value)? load,
    TResult? Function(JournalEntriesWatchRequested value)? watch,
    TResult? Function(JournalEntriesWatchDataReceived value)? watchData,
    TResult? Function(JournalEntriesWatchErrorReceived value)? watchError,
    TResult? Function(JournalEntryGetByIdRequested value)? getById,
    TResult? Function(JournalEntryGetByNumberRequested value)? getByNumber,
    TResult? Function(JournalEntriesGetByStatusRequested value)? getByStatus,
    TResult? Function(JournalEntriesGetByDateRangeRequested value)?
        getByDateRange,
    TResult? Function(JournalEntryInsertRequested value)? insert,
    TResult? Function(JournalEntryUpdateRequested value)? update,
    TResult? Function(JournalEntryDeleteDraftRequested value)? deleteDraft,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesLoadRequested() when load != null:
        return load(_that);
      case JournalEntriesWatchRequested() when watch != null:
        return watch(_that);
      case JournalEntriesWatchDataReceived() when watchData != null:
        return watchData(_that);
      case JournalEntriesWatchErrorReceived() when watchError != null:
        return watchError(_that);
      case JournalEntryGetByIdRequested() when getById != null:
        return getById(_that);
      case JournalEntryGetByNumberRequested() when getByNumber != null:
        return getByNumber(_that);
      case JournalEntriesGetByStatusRequested() when getByStatus != null:
        return getByStatus(_that);
      case JournalEntriesGetByDateRangeRequested() when getByDateRange != null:
        return getByDateRange(_that);
      case JournalEntryInsertRequested() when insert != null:
        return insert(_that);
      case JournalEntryUpdateRequested() when update != null:
        return update(_that);
      case JournalEntryDeleteDraftRequested() when deleteDraft != null:
        return deleteDraft(_that);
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
    TResult Function(List<JournalEntry> entries)? watchData,
    TResult Function(String message)? watchError,
    TResult Function(int id)? getById,
    TResult Function(String number)? getByNumber,
    TResult Function(String status)? getByStatus,
    TResult Function(DateTime from, DateTime to)? getByDateRange,
    TResult Function(JournalEntry entry)? insert,
    TResult Function(int id, JournalEntry entry)? update,
    TResult Function(int id)? deleteDraft,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesLoadRequested() when load != null:
        return load();
      case JournalEntriesWatchRequested() when watch != null:
        return watch();
      case JournalEntriesWatchDataReceived() when watchData != null:
        return watchData(_that.entries);
      case JournalEntriesWatchErrorReceived() when watchError != null:
        return watchError(_that.message);
      case JournalEntryGetByIdRequested() when getById != null:
        return getById(_that.id);
      case JournalEntryGetByNumberRequested() when getByNumber != null:
        return getByNumber(_that.number);
      case JournalEntriesGetByStatusRequested() when getByStatus != null:
        return getByStatus(_that.status);
      case JournalEntriesGetByDateRangeRequested() when getByDateRange != null:
        return getByDateRange(_that.from, _that.to);
      case JournalEntryInsertRequested() when insert != null:
        return insert(_that.entry);
      case JournalEntryUpdateRequested() when update != null:
        return update(_that.id, _that.entry);
      case JournalEntryDeleteDraftRequested() when deleteDraft != null:
        return deleteDraft(_that.id);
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
    required TResult Function(List<JournalEntry> entries) watchData,
    required TResult Function(String message) watchError,
    required TResult Function(int id) getById,
    required TResult Function(String number) getByNumber,
    required TResult Function(String status) getByStatus,
    required TResult Function(DateTime from, DateTime to) getByDateRange,
    required TResult Function(JournalEntry entry) insert,
    required TResult Function(int id, JournalEntry entry) update,
    required TResult Function(int id) deleteDraft,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesLoadRequested():
        return load();
      case JournalEntriesWatchRequested():
        return watch();
      case JournalEntriesWatchDataReceived():
        return watchData(_that.entries);
      case JournalEntriesWatchErrorReceived():
        return watchError(_that.message);
      case JournalEntryGetByIdRequested():
        return getById(_that.id);
      case JournalEntryGetByNumberRequested():
        return getByNumber(_that.number);
      case JournalEntriesGetByStatusRequested():
        return getByStatus(_that.status);
      case JournalEntriesGetByDateRangeRequested():
        return getByDateRange(_that.from, _that.to);
      case JournalEntryInsertRequested():
        return insert(_that.entry);
      case JournalEntryUpdateRequested():
        return update(_that.id, _that.entry);
      case JournalEntryDeleteDraftRequested():
        return deleteDraft(_that.id);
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
    TResult? Function(List<JournalEntry> entries)? watchData,
    TResult? Function(String message)? watchError,
    TResult? Function(int id)? getById,
    TResult? Function(String number)? getByNumber,
    TResult? Function(String status)? getByStatus,
    TResult? Function(DateTime from, DateTime to)? getByDateRange,
    TResult? Function(JournalEntry entry)? insert,
    TResult? Function(int id, JournalEntry entry)? update,
    TResult? Function(int id)? deleteDraft,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntriesLoadRequested() when load != null:
        return load();
      case JournalEntriesWatchRequested() when watch != null:
        return watch();
      case JournalEntriesWatchDataReceived() when watchData != null:
        return watchData(_that.entries);
      case JournalEntriesWatchErrorReceived() when watchError != null:
        return watchError(_that.message);
      case JournalEntryGetByIdRequested() when getById != null:
        return getById(_that.id);
      case JournalEntryGetByNumberRequested() when getByNumber != null:
        return getByNumber(_that.number);
      case JournalEntriesGetByStatusRequested() when getByStatus != null:
        return getByStatus(_that.status);
      case JournalEntriesGetByDateRangeRequested() when getByDateRange != null:
        return getByDateRange(_that.from, _that.to);
      case JournalEntryInsertRequested() when insert != null:
        return insert(_that.entry);
      case JournalEntryUpdateRequested() when update != null:
        return update(_that.id, _that.entry);
      case JournalEntryDeleteDraftRequested() when deleteDraft != null:
        return deleteDraft(_that.id);
      case _:
        return null;
    }
  }
}

/// @nodoc

class JournalEntriesLoadRequested implements JournalEntriesEvent {
  const JournalEntriesLoadRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntriesLoadRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'JournalEntriesEvent.load()';
  }
}

/// @nodoc

class JournalEntriesWatchRequested implements JournalEntriesEvent {
  const JournalEntriesWatchRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntriesWatchRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'JournalEntriesEvent.watch()';
  }
}

/// @nodoc

class JournalEntriesWatchDataReceived implements JournalEntriesEvent {
  const JournalEntriesWatchDataReceived(final List<JournalEntry> entries)
      : _entries = entries;

  final List<JournalEntry> _entries;
  List<JournalEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntriesWatchDataReceivedCopyWith<JournalEntriesWatchDataReceived>
      get copyWith => _$JournalEntriesWatchDataReceivedCopyWithImpl<
          JournalEntriesWatchDataReceived>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntriesWatchDataReceived &&
            const DeepCollectionEquality().equals(other._entries, _entries));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_entries));

  @override
  String toString() {
    return 'JournalEntriesEvent.watchData(entries: $entries)';
  }
}

/// @nodoc
abstract mixin class $JournalEntriesWatchDataReceivedCopyWith<$Res>
    implements $JournalEntriesEventCopyWith<$Res> {
  factory $JournalEntriesWatchDataReceivedCopyWith(
          JournalEntriesWatchDataReceived value,
          $Res Function(JournalEntriesWatchDataReceived) _then) =
      _$JournalEntriesWatchDataReceivedCopyWithImpl;
  @useResult
  $Res call({List<JournalEntry> entries});
}

/// @nodoc
class _$JournalEntriesWatchDataReceivedCopyWithImpl<$Res>
    implements $JournalEntriesWatchDataReceivedCopyWith<$Res> {
  _$JournalEntriesWatchDataReceivedCopyWithImpl(this._self, this._then);

  final JournalEntriesWatchDataReceived _self;
  final $Res Function(JournalEntriesWatchDataReceived) _then;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? entries = null,
  }) {
    return _then(JournalEntriesWatchDataReceived(
      null == entries
          ? _self._entries
          : entries // ignore: cast_nullable_to_non_nullable
              as List<JournalEntry>,
    ));
  }
}

/// @nodoc

class JournalEntriesWatchErrorReceived implements JournalEntriesEvent {
  const JournalEntriesWatchErrorReceived(this.message);

  final String message;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntriesWatchErrorReceivedCopyWith<JournalEntriesWatchErrorReceived>
      get copyWith => _$JournalEntriesWatchErrorReceivedCopyWithImpl<
          JournalEntriesWatchErrorReceived>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntriesWatchErrorReceived &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'JournalEntriesEvent.watchError(message: $message)';
  }
}

/// @nodoc
abstract mixin class $JournalEntriesWatchErrorReceivedCopyWith<$Res>
    implements $JournalEntriesEventCopyWith<$Res> {
  factory $JournalEntriesWatchErrorReceivedCopyWith(
          JournalEntriesWatchErrorReceived value,
          $Res Function(JournalEntriesWatchErrorReceived) _then) =
      _$JournalEntriesWatchErrorReceivedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$JournalEntriesWatchErrorReceivedCopyWithImpl<$Res>
    implements $JournalEntriesWatchErrorReceivedCopyWith<$Res> {
  _$JournalEntriesWatchErrorReceivedCopyWithImpl(this._self, this._then);

  final JournalEntriesWatchErrorReceived _self;
  final $Res Function(JournalEntriesWatchErrorReceived) _then;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(JournalEntriesWatchErrorReceived(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class JournalEntryGetByIdRequested implements JournalEntriesEvent {
  const JournalEntryGetByIdRequested(this.id);

  final int id;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryGetByIdRequestedCopyWith<JournalEntryGetByIdRequested>
      get copyWith => _$JournalEntryGetByIdRequestedCopyWithImpl<
          JournalEntryGetByIdRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryGetByIdRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'JournalEntriesEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryGetByIdRequestedCopyWith<$Res>
    implements $JournalEntriesEventCopyWith<$Res> {
  factory $JournalEntryGetByIdRequestedCopyWith(
          JournalEntryGetByIdRequested value,
          $Res Function(JournalEntryGetByIdRequested) _then) =
      _$JournalEntryGetByIdRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$JournalEntryGetByIdRequestedCopyWithImpl<$Res>
    implements $JournalEntryGetByIdRequestedCopyWith<$Res> {
  _$JournalEntryGetByIdRequestedCopyWithImpl(this._self, this._then);

  final JournalEntryGetByIdRequested _self;
  final $Res Function(JournalEntryGetByIdRequested) _then;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(JournalEntryGetByIdRequested(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class JournalEntryGetByNumberRequested implements JournalEntriesEvent {
  const JournalEntryGetByNumberRequested(this.number);

  final String number;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryGetByNumberRequestedCopyWith<JournalEntryGetByNumberRequested>
      get copyWith => _$JournalEntryGetByNumberRequestedCopyWithImpl<
          JournalEntryGetByNumberRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryGetByNumberRequested &&
            (identical(other.number, number) || other.number == number));
  }

  @override
  int get hashCode => Object.hash(runtimeType, number);

  @override
  String toString() {
    return 'JournalEntriesEvent.getByNumber(number: $number)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryGetByNumberRequestedCopyWith<$Res>
    implements $JournalEntriesEventCopyWith<$Res> {
  factory $JournalEntryGetByNumberRequestedCopyWith(
          JournalEntryGetByNumberRequested value,
          $Res Function(JournalEntryGetByNumberRequested) _then) =
      _$JournalEntryGetByNumberRequestedCopyWithImpl;
  @useResult
  $Res call({String number});
}

/// @nodoc
class _$JournalEntryGetByNumberRequestedCopyWithImpl<$Res>
    implements $JournalEntryGetByNumberRequestedCopyWith<$Res> {
  _$JournalEntryGetByNumberRequestedCopyWithImpl(this._self, this._then);

  final JournalEntryGetByNumberRequested _self;
  final $Res Function(JournalEntryGetByNumberRequested) _then;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? number = null,
  }) {
    return _then(JournalEntryGetByNumberRequested(
      null == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class JournalEntriesGetByStatusRequested implements JournalEntriesEvent {
  const JournalEntriesGetByStatusRequested(this.status);

  final String status;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntriesGetByStatusRequestedCopyWith<
          JournalEntriesGetByStatusRequested>
      get copyWith => _$JournalEntriesGetByStatusRequestedCopyWithImpl<
          JournalEntriesGetByStatusRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntriesGetByStatusRequested &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  @override
  String toString() {
    return 'JournalEntriesEvent.getByStatus(status: $status)';
  }
}

/// @nodoc
abstract mixin class $JournalEntriesGetByStatusRequestedCopyWith<$Res>
    implements $JournalEntriesEventCopyWith<$Res> {
  factory $JournalEntriesGetByStatusRequestedCopyWith(
          JournalEntriesGetByStatusRequested value,
          $Res Function(JournalEntriesGetByStatusRequested) _then) =
      _$JournalEntriesGetByStatusRequestedCopyWithImpl;
  @useResult
  $Res call({String status});
}

/// @nodoc
class _$JournalEntriesGetByStatusRequestedCopyWithImpl<$Res>
    implements $JournalEntriesGetByStatusRequestedCopyWith<$Res> {
  _$JournalEntriesGetByStatusRequestedCopyWithImpl(this._self, this._then);

  final JournalEntriesGetByStatusRequested _self;
  final $Res Function(JournalEntriesGetByStatusRequested) _then;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
  }) {
    return _then(JournalEntriesGetByStatusRequested(
      null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class JournalEntriesGetByDateRangeRequested implements JournalEntriesEvent {
  const JournalEntriesGetByDateRangeRequested(
      {required this.from, required this.to});

  final DateTime from;
  final DateTime to;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntriesGetByDateRangeRequestedCopyWith<
          JournalEntriesGetByDateRangeRequested>
      get copyWith => _$JournalEntriesGetByDateRangeRequestedCopyWithImpl<
          JournalEntriesGetByDateRangeRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntriesGetByDateRangeRequested &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(runtimeType, from, to);

  @override
  String toString() {
    return 'JournalEntriesEvent.getByDateRange(from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class $JournalEntriesGetByDateRangeRequestedCopyWith<$Res>
    implements $JournalEntriesEventCopyWith<$Res> {
  factory $JournalEntriesGetByDateRangeRequestedCopyWith(
          JournalEntriesGetByDateRangeRequested value,
          $Res Function(JournalEntriesGetByDateRangeRequested) _then) =
      _$JournalEntriesGetByDateRangeRequestedCopyWithImpl;
  @useResult
  $Res call({DateTime from, DateTime to});
}

/// @nodoc
class _$JournalEntriesGetByDateRangeRequestedCopyWithImpl<$Res>
    implements $JournalEntriesGetByDateRangeRequestedCopyWith<$Res> {
  _$JournalEntriesGetByDateRangeRequestedCopyWithImpl(this._self, this._then);

  final JournalEntriesGetByDateRangeRequested _self;
  final $Res Function(JournalEntriesGetByDateRangeRequested) _then;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? from = null,
    Object? to = null,
  }) {
    return _then(JournalEntriesGetByDateRangeRequested(
      from: null == from
          ? _self.from
          : from // ignore: cast_nullable_to_non_nullable
              as DateTime,
      to: null == to
          ? _self.to
          : to // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class JournalEntryInsertRequested implements JournalEntriesEvent {
  const JournalEntryInsertRequested(this.entry);

  final JournalEntry entry;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryInsertRequestedCopyWith<JournalEntryInsertRequested>
      get copyWith => _$JournalEntryInsertRequestedCopyWithImpl<
          JournalEntryInsertRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryInsertRequested &&
            (identical(other.entry, entry) || other.entry == entry));
  }

  @override
  int get hashCode => Object.hash(runtimeType, entry);

  @override
  String toString() {
    return 'JournalEntriesEvent.insert(entry: $entry)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryInsertRequestedCopyWith<$Res>
    implements $JournalEntriesEventCopyWith<$Res> {
  factory $JournalEntryInsertRequestedCopyWith(
          JournalEntryInsertRequested value,
          $Res Function(JournalEntryInsertRequested) _then) =
      _$JournalEntryInsertRequestedCopyWithImpl;
  @useResult
  $Res call({JournalEntry entry});

  $JournalEntryCopyWith<$Res> get entry;
}

/// @nodoc
class _$JournalEntryInsertRequestedCopyWithImpl<$Res>
    implements $JournalEntryInsertRequestedCopyWith<$Res> {
  _$JournalEntryInsertRequestedCopyWithImpl(this._self, this._then);

  final JournalEntryInsertRequested _self;
  final $Res Function(JournalEntryInsertRequested) _then;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? entry = null,
  }) {
    return _then(JournalEntryInsertRequested(
      null == entry
          ? _self.entry
          : entry // ignore: cast_nullable_to_non_nullable
              as JournalEntry,
    ));
  }

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $JournalEntryCopyWith<$Res> get entry {
    return $JournalEntryCopyWith<$Res>(_self.entry, (value) {
      return _then(_self.copyWith(entry: value));
    });
  }
}

/// @nodoc

class JournalEntryUpdateRequested implements JournalEntriesEvent {
  const JournalEntryUpdateRequested({required this.id, required this.entry});

  final int id;
  final JournalEntry entry;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryUpdateRequestedCopyWith<JournalEntryUpdateRequested>
      get copyWith => _$JournalEntryUpdateRequestedCopyWithImpl<
          JournalEntryUpdateRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryUpdateRequested &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entry, entry) || other.entry == entry));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, entry);

  @override
  String toString() {
    return 'JournalEntriesEvent.update(id: $id, entry: $entry)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryUpdateRequestedCopyWith<$Res>
    implements $JournalEntriesEventCopyWith<$Res> {
  factory $JournalEntryUpdateRequestedCopyWith(
          JournalEntryUpdateRequested value,
          $Res Function(JournalEntryUpdateRequested) _then) =
      _$JournalEntryUpdateRequestedCopyWithImpl;
  @useResult
  $Res call({int id, JournalEntry entry});

  $JournalEntryCopyWith<$Res> get entry;
}

/// @nodoc
class _$JournalEntryUpdateRequestedCopyWithImpl<$Res>
    implements $JournalEntryUpdateRequestedCopyWith<$Res> {
  _$JournalEntryUpdateRequestedCopyWithImpl(this._self, this._then);

  final JournalEntryUpdateRequested _self;
  final $Res Function(JournalEntryUpdateRequested) _then;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? entry = null,
  }) {
    return _then(JournalEntryUpdateRequested(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      entry: null == entry
          ? _self.entry
          : entry // ignore: cast_nullable_to_non_nullable
              as JournalEntry,
    ));
  }

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $JournalEntryCopyWith<$Res> get entry {
    return $JournalEntryCopyWith<$Res>(_self.entry, (value) {
      return _then(_self.copyWith(entry: value));
    });
  }
}

/// @nodoc

class JournalEntryDeleteDraftRequested implements JournalEntriesEvent {
  const JournalEntryDeleteDraftRequested(this.id);

  final int id;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryDeleteDraftRequestedCopyWith<JournalEntryDeleteDraftRequested>
      get copyWith => _$JournalEntryDeleteDraftRequestedCopyWithImpl<
          JournalEntryDeleteDraftRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryDeleteDraftRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'JournalEntriesEvent.deleteDraft(id: $id)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryDeleteDraftRequestedCopyWith<$Res>
    implements $JournalEntriesEventCopyWith<$Res> {
  factory $JournalEntryDeleteDraftRequestedCopyWith(
          JournalEntryDeleteDraftRequested value,
          $Res Function(JournalEntryDeleteDraftRequested) _then) =
      _$JournalEntryDeleteDraftRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$JournalEntryDeleteDraftRequestedCopyWithImpl<$Res>
    implements $JournalEntryDeleteDraftRequestedCopyWith<$Res> {
  _$JournalEntryDeleteDraftRequestedCopyWithImpl(this._self, this._then);

  final JournalEntryDeleteDraftRequested _self;
  final $Res Function(JournalEntryDeleteDraftRequested) _then;

  /// Create a copy of JournalEntriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(JournalEntryDeleteDraftRequested(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
