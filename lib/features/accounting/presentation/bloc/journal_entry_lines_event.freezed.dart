// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entry_lines_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JournalEntryLinesEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is JournalEntryLinesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'JournalEntryLinesEvent()';
  }
}

/// @nodoc
class $JournalEntryLinesEventCopyWith<$Res> {
  $JournalEntryLinesEventCopyWith(
      JournalEntryLinesEvent _, $Res Function(JournalEntryLinesEvent) __);
}

/// Adds pattern-matching-related methods to [JournalEntryLinesEvent].
extension JournalEntryLinesEventPatterns on JournalEntryLinesEvent {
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
    TResult Function(JournalEntryLinesLoadRequested value)? load,
    TResult Function(JournalEntryLinesWatchRequested value)? watch,
    TResult Function(JournalEntryLinesWatchDataReceived value)? watchData,
    TResult Function(JournalEntryLinesWatchErrorReceived value)? watchError,
    TResult Function(JournalEntryLineInsertRequested value)? insert,
    TResult Function(JournalEntryLinesInsertMultipleRequested value)?
        insertMultiple,
    TResult Function(JournalEntryLinesDeleteRequested value)? delete,
    TResult Function(JournalEntryLinesGetTotalDebitRequested value)?
        getTotalDebit,
    TResult Function(JournalEntryLinesGetTotalCreditRequested value)?
        getTotalCredit,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesLoadRequested() when load != null:
        return load(_that);
      case JournalEntryLinesWatchRequested() when watch != null:
        return watch(_that);
      case JournalEntryLinesWatchDataReceived() when watchData != null:
        return watchData(_that);
      case JournalEntryLinesWatchErrorReceived() when watchError != null:
        return watchError(_that);
      case JournalEntryLineInsertRequested() when insert != null:
        return insert(_that);
      case JournalEntryLinesInsertMultipleRequested()
          when insertMultiple != null:
        return insertMultiple(_that);
      case JournalEntryLinesDeleteRequested() when delete != null:
        return delete(_that);
      case JournalEntryLinesGetTotalDebitRequested() when getTotalDebit != null:
        return getTotalDebit(_that);
      case JournalEntryLinesGetTotalCreditRequested()
          when getTotalCredit != null:
        return getTotalCredit(_that);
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
    required TResult Function(JournalEntryLinesLoadRequested value) load,
    required TResult Function(JournalEntryLinesWatchRequested value) watch,
    required TResult Function(JournalEntryLinesWatchDataReceived value)
        watchData,
    required TResult Function(JournalEntryLinesWatchErrorReceived value)
        watchError,
    required TResult Function(JournalEntryLineInsertRequested value) insert,
    required TResult Function(JournalEntryLinesInsertMultipleRequested value)
        insertMultiple,
    required TResult Function(JournalEntryLinesDeleteRequested value) delete,
    required TResult Function(JournalEntryLinesGetTotalDebitRequested value)
        getTotalDebit,
    required TResult Function(JournalEntryLinesGetTotalCreditRequested value)
        getTotalCredit,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesLoadRequested():
        return load(_that);
      case JournalEntryLinesWatchRequested():
        return watch(_that);
      case JournalEntryLinesWatchDataReceived():
        return watchData(_that);
      case JournalEntryLinesWatchErrorReceived():
        return watchError(_that);
      case JournalEntryLineInsertRequested():
        return insert(_that);
      case JournalEntryLinesInsertMultipleRequested():
        return insertMultiple(_that);
      case JournalEntryLinesDeleteRequested():
        return delete(_that);
      case JournalEntryLinesGetTotalDebitRequested():
        return getTotalDebit(_that);
      case JournalEntryLinesGetTotalCreditRequested():
        return getTotalCredit(_that);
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
    TResult? Function(JournalEntryLinesLoadRequested value)? load,
    TResult? Function(JournalEntryLinesWatchRequested value)? watch,
    TResult? Function(JournalEntryLinesWatchDataReceived value)? watchData,
    TResult? Function(JournalEntryLinesWatchErrorReceived value)? watchError,
    TResult? Function(JournalEntryLineInsertRequested value)? insert,
    TResult? Function(JournalEntryLinesInsertMultipleRequested value)?
        insertMultiple,
    TResult? Function(JournalEntryLinesDeleteRequested value)? delete,
    TResult? Function(JournalEntryLinesGetTotalDebitRequested value)?
        getTotalDebit,
    TResult? Function(JournalEntryLinesGetTotalCreditRequested value)?
        getTotalCredit,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesLoadRequested() when load != null:
        return load(_that);
      case JournalEntryLinesWatchRequested() when watch != null:
        return watch(_that);
      case JournalEntryLinesWatchDataReceived() when watchData != null:
        return watchData(_that);
      case JournalEntryLinesWatchErrorReceived() when watchError != null:
        return watchError(_that);
      case JournalEntryLineInsertRequested() when insert != null:
        return insert(_that);
      case JournalEntryLinesInsertMultipleRequested()
          when insertMultiple != null:
        return insertMultiple(_that);
      case JournalEntryLinesDeleteRequested() when delete != null:
        return delete(_that);
      case JournalEntryLinesGetTotalDebitRequested() when getTotalDebit != null:
        return getTotalDebit(_that);
      case JournalEntryLinesGetTotalCreditRequested()
          when getTotalCredit != null:
        return getTotalCredit(_that);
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
    TResult Function(int entryId)? load,
    TResult Function(int entryId)? watch,
    TResult Function(List<JournalEntryLine> lines)? watchData,
    TResult Function(String message)? watchError,
    TResult Function(JournalEntryLine line)? insert,
    TResult Function(List<JournalEntryLine> lines)? insertMultiple,
    TResult Function(int entryId)? delete,
    TResult Function(int entryId)? getTotalDebit,
    TResult Function(int entryId)? getTotalCredit,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesLoadRequested() when load != null:
        return load(_that.entryId);
      case JournalEntryLinesWatchRequested() when watch != null:
        return watch(_that.entryId);
      case JournalEntryLinesWatchDataReceived() when watchData != null:
        return watchData(_that.lines);
      case JournalEntryLinesWatchErrorReceived() when watchError != null:
        return watchError(_that.message);
      case JournalEntryLineInsertRequested() when insert != null:
        return insert(_that.line);
      case JournalEntryLinesInsertMultipleRequested()
          when insertMultiple != null:
        return insertMultiple(_that.lines);
      case JournalEntryLinesDeleteRequested() when delete != null:
        return delete(_that.entryId);
      case JournalEntryLinesGetTotalDebitRequested() when getTotalDebit != null:
        return getTotalDebit(_that.entryId);
      case JournalEntryLinesGetTotalCreditRequested()
          when getTotalCredit != null:
        return getTotalCredit(_that.entryId);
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
    required TResult Function(int entryId) load,
    required TResult Function(int entryId) watch,
    required TResult Function(List<JournalEntryLine> lines) watchData,
    required TResult Function(String message) watchError,
    required TResult Function(JournalEntryLine line) insert,
    required TResult Function(List<JournalEntryLine> lines) insertMultiple,
    required TResult Function(int entryId) delete,
    required TResult Function(int entryId) getTotalDebit,
    required TResult Function(int entryId) getTotalCredit,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesLoadRequested():
        return load(_that.entryId);
      case JournalEntryLinesWatchRequested():
        return watch(_that.entryId);
      case JournalEntryLinesWatchDataReceived():
        return watchData(_that.lines);
      case JournalEntryLinesWatchErrorReceived():
        return watchError(_that.message);
      case JournalEntryLineInsertRequested():
        return insert(_that.line);
      case JournalEntryLinesInsertMultipleRequested():
        return insertMultiple(_that.lines);
      case JournalEntryLinesDeleteRequested():
        return delete(_that.entryId);
      case JournalEntryLinesGetTotalDebitRequested():
        return getTotalDebit(_that.entryId);
      case JournalEntryLinesGetTotalCreditRequested():
        return getTotalCredit(_that.entryId);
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
    TResult? Function(int entryId)? load,
    TResult? Function(int entryId)? watch,
    TResult? Function(List<JournalEntryLine> lines)? watchData,
    TResult? Function(String message)? watchError,
    TResult? Function(JournalEntryLine line)? insert,
    TResult? Function(List<JournalEntryLine> lines)? insertMultiple,
    TResult? Function(int entryId)? delete,
    TResult? Function(int entryId)? getTotalDebit,
    TResult? Function(int entryId)? getTotalCredit,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesLoadRequested() when load != null:
        return load(_that.entryId);
      case JournalEntryLinesWatchRequested() when watch != null:
        return watch(_that.entryId);
      case JournalEntryLinesWatchDataReceived() when watchData != null:
        return watchData(_that.lines);
      case JournalEntryLinesWatchErrorReceived() when watchError != null:
        return watchError(_that.message);
      case JournalEntryLineInsertRequested() when insert != null:
        return insert(_that.line);
      case JournalEntryLinesInsertMultipleRequested()
          when insertMultiple != null:
        return insertMultiple(_that.lines);
      case JournalEntryLinesDeleteRequested() when delete != null:
        return delete(_that.entryId);
      case JournalEntryLinesGetTotalDebitRequested() when getTotalDebit != null:
        return getTotalDebit(_that.entryId);
      case JournalEntryLinesGetTotalCreditRequested()
          when getTotalCredit != null:
        return getTotalCredit(_that.entryId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class JournalEntryLinesLoadRequested implements JournalEntryLinesEvent {
  const JournalEntryLinesLoadRequested(this.entryId);

  final int entryId;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesLoadRequestedCopyWith<JournalEntryLinesLoadRequested>
      get copyWith => _$JournalEntryLinesLoadRequestedCopyWithImpl<
          JournalEntryLinesLoadRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesLoadRequested &&
            (identical(other.entryId, entryId) || other.entryId == entryId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, entryId);

  @override
  String toString() {
    return 'JournalEntryLinesEvent.load(entryId: $entryId)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesLoadRequestedCopyWith<$Res>
    implements $JournalEntryLinesEventCopyWith<$Res> {
  factory $JournalEntryLinesLoadRequestedCopyWith(
          JournalEntryLinesLoadRequested value,
          $Res Function(JournalEntryLinesLoadRequested) _then) =
      _$JournalEntryLinesLoadRequestedCopyWithImpl;
  @useResult
  $Res call({int entryId});
}

/// @nodoc
class _$JournalEntryLinesLoadRequestedCopyWithImpl<$Res>
    implements $JournalEntryLinesLoadRequestedCopyWith<$Res> {
  _$JournalEntryLinesLoadRequestedCopyWithImpl(this._self, this._then);

  final JournalEntryLinesLoadRequested _self;
  final $Res Function(JournalEntryLinesLoadRequested) _then;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? entryId = null,
  }) {
    return _then(JournalEntryLinesLoadRequested(
      null == entryId
          ? _self.entryId
          : entryId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class JournalEntryLinesWatchRequested implements JournalEntryLinesEvent {
  const JournalEntryLinesWatchRequested(this.entryId);

  final int entryId;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesWatchRequestedCopyWith<JournalEntryLinesWatchRequested>
      get copyWith => _$JournalEntryLinesWatchRequestedCopyWithImpl<
          JournalEntryLinesWatchRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesWatchRequested &&
            (identical(other.entryId, entryId) || other.entryId == entryId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, entryId);

  @override
  String toString() {
    return 'JournalEntryLinesEvent.watch(entryId: $entryId)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesWatchRequestedCopyWith<$Res>
    implements $JournalEntryLinesEventCopyWith<$Res> {
  factory $JournalEntryLinesWatchRequestedCopyWith(
          JournalEntryLinesWatchRequested value,
          $Res Function(JournalEntryLinesWatchRequested) _then) =
      _$JournalEntryLinesWatchRequestedCopyWithImpl;
  @useResult
  $Res call({int entryId});
}

/// @nodoc
class _$JournalEntryLinesWatchRequestedCopyWithImpl<$Res>
    implements $JournalEntryLinesWatchRequestedCopyWith<$Res> {
  _$JournalEntryLinesWatchRequestedCopyWithImpl(this._self, this._then);

  final JournalEntryLinesWatchRequested _self;
  final $Res Function(JournalEntryLinesWatchRequested) _then;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? entryId = null,
  }) {
    return _then(JournalEntryLinesWatchRequested(
      null == entryId
          ? _self.entryId
          : entryId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class JournalEntryLinesWatchDataReceived implements JournalEntryLinesEvent {
  const JournalEntryLinesWatchDataReceived(final List<JournalEntryLine> lines)
      : _lines = lines;

  final List<JournalEntryLine> _lines;
  List<JournalEntryLine> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesWatchDataReceivedCopyWith<
          JournalEntryLinesWatchDataReceived>
      get copyWith => _$JournalEntryLinesWatchDataReceivedCopyWithImpl<
          JournalEntryLinesWatchDataReceived>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesWatchDataReceived &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_lines));

  @override
  String toString() {
    return 'JournalEntryLinesEvent.watchData(lines: $lines)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesWatchDataReceivedCopyWith<$Res>
    implements $JournalEntryLinesEventCopyWith<$Res> {
  factory $JournalEntryLinesWatchDataReceivedCopyWith(
          JournalEntryLinesWatchDataReceived value,
          $Res Function(JournalEntryLinesWatchDataReceived) _then) =
      _$JournalEntryLinesWatchDataReceivedCopyWithImpl;
  @useResult
  $Res call({List<JournalEntryLine> lines});
}

/// @nodoc
class _$JournalEntryLinesWatchDataReceivedCopyWithImpl<$Res>
    implements $JournalEntryLinesWatchDataReceivedCopyWith<$Res> {
  _$JournalEntryLinesWatchDataReceivedCopyWithImpl(this._self, this._then);

  final JournalEntryLinesWatchDataReceived _self;
  final $Res Function(JournalEntryLinesWatchDataReceived) _then;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lines = null,
  }) {
    return _then(JournalEntryLinesWatchDataReceived(
      null == lines
          ? _self._lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<JournalEntryLine>,
    ));
  }
}

/// @nodoc

class JournalEntryLinesWatchErrorReceived implements JournalEntryLinesEvent {
  const JournalEntryLinesWatchErrorReceived(this.message);

  final String message;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesWatchErrorReceivedCopyWith<
          JournalEntryLinesWatchErrorReceived>
      get copyWith => _$JournalEntryLinesWatchErrorReceivedCopyWithImpl<
          JournalEntryLinesWatchErrorReceived>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesWatchErrorReceived &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'JournalEntryLinesEvent.watchError(message: $message)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesWatchErrorReceivedCopyWith<$Res>
    implements $JournalEntryLinesEventCopyWith<$Res> {
  factory $JournalEntryLinesWatchErrorReceivedCopyWith(
          JournalEntryLinesWatchErrorReceived value,
          $Res Function(JournalEntryLinesWatchErrorReceived) _then) =
      _$JournalEntryLinesWatchErrorReceivedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$JournalEntryLinesWatchErrorReceivedCopyWithImpl<$Res>
    implements $JournalEntryLinesWatchErrorReceivedCopyWith<$Res> {
  _$JournalEntryLinesWatchErrorReceivedCopyWithImpl(this._self, this._then);

  final JournalEntryLinesWatchErrorReceived _self;
  final $Res Function(JournalEntryLinesWatchErrorReceived) _then;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(JournalEntryLinesWatchErrorReceived(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class JournalEntryLineInsertRequested implements JournalEntryLinesEvent {
  const JournalEntryLineInsertRequested(this.line);

  final JournalEntryLine line;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLineInsertRequestedCopyWith<JournalEntryLineInsertRequested>
      get copyWith => _$JournalEntryLineInsertRequestedCopyWithImpl<
          JournalEntryLineInsertRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLineInsertRequested &&
            (identical(other.line, line) || other.line == line));
  }

  @override
  int get hashCode => Object.hash(runtimeType, line);

  @override
  String toString() {
    return 'JournalEntryLinesEvent.insert(line: $line)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLineInsertRequestedCopyWith<$Res>
    implements $JournalEntryLinesEventCopyWith<$Res> {
  factory $JournalEntryLineInsertRequestedCopyWith(
          JournalEntryLineInsertRequested value,
          $Res Function(JournalEntryLineInsertRequested) _then) =
      _$JournalEntryLineInsertRequestedCopyWithImpl;
  @useResult
  $Res call({JournalEntryLine line});

  $JournalEntryLineCopyWith<$Res> get line;
}

/// @nodoc
class _$JournalEntryLineInsertRequestedCopyWithImpl<$Res>
    implements $JournalEntryLineInsertRequestedCopyWith<$Res> {
  _$JournalEntryLineInsertRequestedCopyWithImpl(this._self, this._then);

  final JournalEntryLineInsertRequested _self;
  final $Res Function(JournalEntryLineInsertRequested) _then;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? line = null,
  }) {
    return _then(JournalEntryLineInsertRequested(
      null == line
          ? _self.line
          : line // ignore: cast_nullable_to_non_nullable
              as JournalEntryLine,
    ));
  }

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $JournalEntryLineCopyWith<$Res> get line {
    return $JournalEntryLineCopyWith<$Res>(_self.line, (value) {
      return _then(_self.copyWith(line: value));
    });
  }
}

/// @nodoc

class JournalEntryLinesInsertMultipleRequested
    implements JournalEntryLinesEvent {
  const JournalEntryLinesInsertMultipleRequested(
      final List<JournalEntryLine> lines)
      : _lines = lines;

  final List<JournalEntryLine> _lines;
  List<JournalEntryLine> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesInsertMultipleRequestedCopyWith<
          JournalEntryLinesInsertMultipleRequested>
      get copyWith => _$JournalEntryLinesInsertMultipleRequestedCopyWithImpl<
          JournalEntryLinesInsertMultipleRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesInsertMultipleRequested &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_lines));

  @override
  String toString() {
    return 'JournalEntryLinesEvent.insertMultiple(lines: $lines)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesInsertMultipleRequestedCopyWith<$Res>
    implements $JournalEntryLinesEventCopyWith<$Res> {
  factory $JournalEntryLinesInsertMultipleRequestedCopyWith(
          JournalEntryLinesInsertMultipleRequested value,
          $Res Function(JournalEntryLinesInsertMultipleRequested) _then) =
      _$JournalEntryLinesInsertMultipleRequestedCopyWithImpl;
  @useResult
  $Res call({List<JournalEntryLine> lines});
}

/// @nodoc
class _$JournalEntryLinesInsertMultipleRequestedCopyWithImpl<$Res>
    implements $JournalEntryLinesInsertMultipleRequestedCopyWith<$Res> {
  _$JournalEntryLinesInsertMultipleRequestedCopyWithImpl(
      this._self, this._then);

  final JournalEntryLinesInsertMultipleRequested _self;
  final $Res Function(JournalEntryLinesInsertMultipleRequested) _then;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lines = null,
  }) {
    return _then(JournalEntryLinesInsertMultipleRequested(
      null == lines
          ? _self._lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<JournalEntryLine>,
    ));
  }
}

/// @nodoc

class JournalEntryLinesDeleteRequested implements JournalEntryLinesEvent {
  const JournalEntryLinesDeleteRequested(this.entryId);

  final int entryId;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesDeleteRequestedCopyWith<JournalEntryLinesDeleteRequested>
      get copyWith => _$JournalEntryLinesDeleteRequestedCopyWithImpl<
          JournalEntryLinesDeleteRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesDeleteRequested &&
            (identical(other.entryId, entryId) || other.entryId == entryId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, entryId);

  @override
  String toString() {
    return 'JournalEntryLinesEvent.delete(entryId: $entryId)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesDeleteRequestedCopyWith<$Res>
    implements $JournalEntryLinesEventCopyWith<$Res> {
  factory $JournalEntryLinesDeleteRequestedCopyWith(
          JournalEntryLinesDeleteRequested value,
          $Res Function(JournalEntryLinesDeleteRequested) _then) =
      _$JournalEntryLinesDeleteRequestedCopyWithImpl;
  @useResult
  $Res call({int entryId});
}

/// @nodoc
class _$JournalEntryLinesDeleteRequestedCopyWithImpl<$Res>
    implements $JournalEntryLinesDeleteRequestedCopyWith<$Res> {
  _$JournalEntryLinesDeleteRequestedCopyWithImpl(this._self, this._then);

  final JournalEntryLinesDeleteRequested _self;
  final $Res Function(JournalEntryLinesDeleteRequested) _then;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? entryId = null,
  }) {
    return _then(JournalEntryLinesDeleteRequested(
      null == entryId
          ? _self.entryId
          : entryId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class JournalEntryLinesGetTotalDebitRequested
    implements JournalEntryLinesEvent {
  const JournalEntryLinesGetTotalDebitRequested(this.entryId);

  final int entryId;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesGetTotalDebitRequestedCopyWith<
          JournalEntryLinesGetTotalDebitRequested>
      get copyWith => _$JournalEntryLinesGetTotalDebitRequestedCopyWithImpl<
          JournalEntryLinesGetTotalDebitRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesGetTotalDebitRequested &&
            (identical(other.entryId, entryId) || other.entryId == entryId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, entryId);

  @override
  String toString() {
    return 'JournalEntryLinesEvent.getTotalDebit(entryId: $entryId)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesGetTotalDebitRequestedCopyWith<$Res>
    implements $JournalEntryLinesEventCopyWith<$Res> {
  factory $JournalEntryLinesGetTotalDebitRequestedCopyWith(
          JournalEntryLinesGetTotalDebitRequested value,
          $Res Function(JournalEntryLinesGetTotalDebitRequested) _then) =
      _$JournalEntryLinesGetTotalDebitRequestedCopyWithImpl;
  @useResult
  $Res call({int entryId});
}

/// @nodoc
class _$JournalEntryLinesGetTotalDebitRequestedCopyWithImpl<$Res>
    implements $JournalEntryLinesGetTotalDebitRequestedCopyWith<$Res> {
  _$JournalEntryLinesGetTotalDebitRequestedCopyWithImpl(this._self, this._then);

  final JournalEntryLinesGetTotalDebitRequested _self;
  final $Res Function(JournalEntryLinesGetTotalDebitRequested) _then;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? entryId = null,
  }) {
    return _then(JournalEntryLinesGetTotalDebitRequested(
      null == entryId
          ? _self.entryId
          : entryId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class JournalEntryLinesGetTotalCreditRequested
    implements JournalEntryLinesEvent {
  const JournalEntryLinesGetTotalCreditRequested(this.entryId);

  final int entryId;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesGetTotalCreditRequestedCopyWith<
          JournalEntryLinesGetTotalCreditRequested>
      get copyWith => _$JournalEntryLinesGetTotalCreditRequestedCopyWithImpl<
          JournalEntryLinesGetTotalCreditRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesGetTotalCreditRequested &&
            (identical(other.entryId, entryId) || other.entryId == entryId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, entryId);

  @override
  String toString() {
    return 'JournalEntryLinesEvent.getTotalCredit(entryId: $entryId)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesGetTotalCreditRequestedCopyWith<$Res>
    implements $JournalEntryLinesEventCopyWith<$Res> {
  factory $JournalEntryLinesGetTotalCreditRequestedCopyWith(
          JournalEntryLinesGetTotalCreditRequested value,
          $Res Function(JournalEntryLinesGetTotalCreditRequested) _then) =
      _$JournalEntryLinesGetTotalCreditRequestedCopyWithImpl;
  @useResult
  $Res call({int entryId});
}

/// @nodoc
class _$JournalEntryLinesGetTotalCreditRequestedCopyWithImpl<$Res>
    implements $JournalEntryLinesGetTotalCreditRequestedCopyWith<$Res> {
  _$JournalEntryLinesGetTotalCreditRequestedCopyWithImpl(
      this._self, this._then);

  final JournalEntryLinesGetTotalCreditRequested _self;
  final $Res Function(JournalEntryLinesGetTotalCreditRequested) _then;

  /// Create a copy of JournalEntryLinesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? entryId = null,
  }) {
    return _then(JournalEntryLinesGetTotalCreditRequested(
      null == entryId
          ? _self.entryId
          : entryId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
