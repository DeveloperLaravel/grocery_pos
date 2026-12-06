// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entry_lines_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JournalEntryLinesState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is JournalEntryLinesState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'JournalEntryLinesState()';
  }
}

/// @nodoc
class $JournalEntryLinesStateCopyWith<$Res> {
  $JournalEntryLinesStateCopyWith(
      JournalEntryLinesState _, $Res Function(JournalEntryLinesState) __);
}

/// Adds pattern-matching-related methods to [JournalEntryLinesState].
extension JournalEntryLinesStatePatterns on JournalEntryLinesState {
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
    TResult Function(JournalEntryLinesInitial value)? initial,
    TResult Function(JournalEntryLinesLoading value)? loading,
    TResult Function(JournalEntryLinesLoaded value)? loaded,
    TResult Function(JournalEntryLinesTotalDebitLoaded value)? totalDebitLoaded,
    TResult Function(JournalEntryLinesTotalCreditLoaded value)?
        totalCreditLoaded,
    TResult Function(JournalEntryLinesSuccess value)? success,
    TResult Function(JournalEntryLinesError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesInitial() when initial != null:
        return initial(_that);
      case JournalEntryLinesLoading() when loading != null:
        return loading(_that);
      case JournalEntryLinesLoaded() when loaded != null:
        return loaded(_that);
      case JournalEntryLinesTotalDebitLoaded() when totalDebitLoaded != null:
        return totalDebitLoaded(_that);
      case JournalEntryLinesTotalCreditLoaded() when totalCreditLoaded != null:
        return totalCreditLoaded(_that);
      case JournalEntryLinesSuccess() when success != null:
        return success(_that);
      case JournalEntryLinesError() when error != null:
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
    required TResult Function(JournalEntryLinesInitial value) initial,
    required TResult Function(JournalEntryLinesLoading value) loading,
    required TResult Function(JournalEntryLinesLoaded value) loaded,
    required TResult Function(JournalEntryLinesTotalDebitLoaded value)
        totalDebitLoaded,
    required TResult Function(JournalEntryLinesTotalCreditLoaded value)
        totalCreditLoaded,
    required TResult Function(JournalEntryLinesSuccess value) success,
    required TResult Function(JournalEntryLinesError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesInitial():
        return initial(_that);
      case JournalEntryLinesLoading():
        return loading(_that);
      case JournalEntryLinesLoaded():
        return loaded(_that);
      case JournalEntryLinesTotalDebitLoaded():
        return totalDebitLoaded(_that);
      case JournalEntryLinesTotalCreditLoaded():
        return totalCreditLoaded(_that);
      case JournalEntryLinesSuccess():
        return success(_that);
      case JournalEntryLinesError():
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
    TResult? Function(JournalEntryLinesInitial value)? initial,
    TResult? Function(JournalEntryLinesLoading value)? loading,
    TResult? Function(JournalEntryLinesLoaded value)? loaded,
    TResult? Function(JournalEntryLinesTotalDebitLoaded value)?
        totalDebitLoaded,
    TResult? Function(JournalEntryLinesTotalCreditLoaded value)?
        totalCreditLoaded,
    TResult? Function(JournalEntryLinesSuccess value)? success,
    TResult? Function(JournalEntryLinesError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesInitial() when initial != null:
        return initial(_that);
      case JournalEntryLinesLoading() when loading != null:
        return loading(_that);
      case JournalEntryLinesLoaded() when loaded != null:
        return loaded(_that);
      case JournalEntryLinesTotalDebitLoaded() when totalDebitLoaded != null:
        return totalDebitLoaded(_that);
      case JournalEntryLinesTotalCreditLoaded() when totalCreditLoaded != null:
        return totalCreditLoaded(_that);
      case JournalEntryLinesSuccess() when success != null:
        return success(_that);
      case JournalEntryLinesError() when error != null:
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
    TResult Function(List<JournalEntryLine> lines)? loaded,
    TResult Function(int total)? totalDebitLoaded,
    TResult Function(int total)? totalCreditLoaded,
    TResult Function(String message)? success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesInitial() when initial != null:
        return initial();
      case JournalEntryLinesLoading() when loading != null:
        return loading();
      case JournalEntryLinesLoaded() when loaded != null:
        return loaded(_that.lines);
      case JournalEntryLinesTotalDebitLoaded() when totalDebitLoaded != null:
        return totalDebitLoaded(_that.total);
      case JournalEntryLinesTotalCreditLoaded() when totalCreditLoaded != null:
        return totalCreditLoaded(_that.total);
      case JournalEntryLinesSuccess() when success != null:
        return success(_that.message);
      case JournalEntryLinesError() when error != null:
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
    required TResult Function(List<JournalEntryLine> lines) loaded,
    required TResult Function(int total) totalDebitLoaded,
    required TResult Function(int total) totalCreditLoaded,
    required TResult Function(String message) success,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesInitial():
        return initial();
      case JournalEntryLinesLoading():
        return loading();
      case JournalEntryLinesLoaded():
        return loaded(_that.lines);
      case JournalEntryLinesTotalDebitLoaded():
        return totalDebitLoaded(_that.total);
      case JournalEntryLinesTotalCreditLoaded():
        return totalCreditLoaded(_that.total);
      case JournalEntryLinesSuccess():
        return success(_that.message);
      case JournalEntryLinesError():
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
    TResult? Function(List<JournalEntryLine> lines)? loaded,
    TResult? Function(int total)? totalDebitLoaded,
    TResult? Function(int total)? totalCreditLoaded,
    TResult? Function(String message)? success,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case JournalEntryLinesInitial() when initial != null:
        return initial();
      case JournalEntryLinesLoading() when loading != null:
        return loading();
      case JournalEntryLinesLoaded() when loaded != null:
        return loaded(_that.lines);
      case JournalEntryLinesTotalDebitLoaded() when totalDebitLoaded != null:
        return totalDebitLoaded(_that.total);
      case JournalEntryLinesTotalCreditLoaded() when totalCreditLoaded != null:
        return totalCreditLoaded(_that.total);
      case JournalEntryLinesSuccess() when success != null:
        return success(_that.message);
      case JournalEntryLinesError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class JournalEntryLinesInitial implements JournalEntryLinesState {
  const JournalEntryLinesInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is JournalEntryLinesInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'JournalEntryLinesState.initial()';
  }
}

/// @nodoc

class JournalEntryLinesLoading implements JournalEntryLinesState {
  const JournalEntryLinesLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is JournalEntryLinesLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'JournalEntryLinesState.loading()';
  }
}

/// @nodoc

class JournalEntryLinesLoaded implements JournalEntryLinesState {
  const JournalEntryLinesLoaded(final List<JournalEntryLine> lines)
      : _lines = lines;

  final List<JournalEntryLine> _lines;
  List<JournalEntryLine> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  /// Create a copy of JournalEntryLinesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesLoadedCopyWith<JournalEntryLinesLoaded> get copyWith =>
      _$JournalEntryLinesLoadedCopyWithImpl<JournalEntryLinesLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesLoaded &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_lines));

  @override
  String toString() {
    return 'JournalEntryLinesState.loaded(lines: $lines)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesLoadedCopyWith<$Res>
    implements $JournalEntryLinesStateCopyWith<$Res> {
  factory $JournalEntryLinesLoadedCopyWith(JournalEntryLinesLoaded value,
          $Res Function(JournalEntryLinesLoaded) _then) =
      _$JournalEntryLinesLoadedCopyWithImpl;
  @useResult
  $Res call({List<JournalEntryLine> lines});
}

/// @nodoc
class _$JournalEntryLinesLoadedCopyWithImpl<$Res>
    implements $JournalEntryLinesLoadedCopyWith<$Res> {
  _$JournalEntryLinesLoadedCopyWithImpl(this._self, this._then);

  final JournalEntryLinesLoaded _self;
  final $Res Function(JournalEntryLinesLoaded) _then;

  /// Create a copy of JournalEntryLinesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lines = null,
  }) {
    return _then(JournalEntryLinesLoaded(
      null == lines
          ? _self._lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<JournalEntryLine>,
    ));
  }
}

/// @nodoc

class JournalEntryLinesTotalDebitLoaded implements JournalEntryLinesState {
  const JournalEntryLinesTotalDebitLoaded(this.total);

  final int total;

  /// Create a copy of JournalEntryLinesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesTotalDebitLoadedCopyWith<JournalEntryLinesTotalDebitLoaded>
      get copyWith => _$JournalEntryLinesTotalDebitLoadedCopyWithImpl<
          JournalEntryLinesTotalDebitLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesTotalDebitLoaded &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(runtimeType, total);

  @override
  String toString() {
    return 'JournalEntryLinesState.totalDebitLoaded(total: $total)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesTotalDebitLoadedCopyWith<$Res>
    implements $JournalEntryLinesStateCopyWith<$Res> {
  factory $JournalEntryLinesTotalDebitLoadedCopyWith(
          JournalEntryLinesTotalDebitLoaded value,
          $Res Function(JournalEntryLinesTotalDebitLoaded) _then) =
      _$JournalEntryLinesTotalDebitLoadedCopyWithImpl;
  @useResult
  $Res call({int total});
}

/// @nodoc
class _$JournalEntryLinesTotalDebitLoadedCopyWithImpl<$Res>
    implements $JournalEntryLinesTotalDebitLoadedCopyWith<$Res> {
  _$JournalEntryLinesTotalDebitLoadedCopyWithImpl(this._self, this._then);

  final JournalEntryLinesTotalDebitLoaded _self;
  final $Res Function(JournalEntryLinesTotalDebitLoaded) _then;

  /// Create a copy of JournalEntryLinesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? total = null,
  }) {
    return _then(JournalEntryLinesTotalDebitLoaded(
      null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class JournalEntryLinesTotalCreditLoaded implements JournalEntryLinesState {
  const JournalEntryLinesTotalCreditLoaded(this.total);

  final int total;

  /// Create a copy of JournalEntryLinesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesTotalCreditLoadedCopyWith<
          JournalEntryLinesTotalCreditLoaded>
      get copyWith => _$JournalEntryLinesTotalCreditLoadedCopyWithImpl<
          JournalEntryLinesTotalCreditLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesTotalCreditLoaded &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(runtimeType, total);

  @override
  String toString() {
    return 'JournalEntryLinesState.totalCreditLoaded(total: $total)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesTotalCreditLoadedCopyWith<$Res>
    implements $JournalEntryLinesStateCopyWith<$Res> {
  factory $JournalEntryLinesTotalCreditLoadedCopyWith(
          JournalEntryLinesTotalCreditLoaded value,
          $Res Function(JournalEntryLinesTotalCreditLoaded) _then) =
      _$JournalEntryLinesTotalCreditLoadedCopyWithImpl;
  @useResult
  $Res call({int total});
}

/// @nodoc
class _$JournalEntryLinesTotalCreditLoadedCopyWithImpl<$Res>
    implements $JournalEntryLinesTotalCreditLoadedCopyWith<$Res> {
  _$JournalEntryLinesTotalCreditLoadedCopyWithImpl(this._self, this._then);

  final JournalEntryLinesTotalCreditLoaded _self;
  final $Res Function(JournalEntryLinesTotalCreditLoaded) _then;

  /// Create a copy of JournalEntryLinesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? total = null,
  }) {
    return _then(JournalEntryLinesTotalCreditLoaded(
      null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class JournalEntryLinesSuccess implements JournalEntryLinesState {
  const JournalEntryLinesSuccess({required this.message});

  final String message;

  /// Create a copy of JournalEntryLinesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesSuccessCopyWith<JournalEntryLinesSuccess> get copyWith =>
      _$JournalEntryLinesSuccessCopyWithImpl<JournalEntryLinesSuccess>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesSuccess &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'JournalEntryLinesState.success(message: $message)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesSuccessCopyWith<$Res>
    implements $JournalEntryLinesStateCopyWith<$Res> {
  factory $JournalEntryLinesSuccessCopyWith(JournalEntryLinesSuccess value,
          $Res Function(JournalEntryLinesSuccess) _then) =
      _$JournalEntryLinesSuccessCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$JournalEntryLinesSuccessCopyWithImpl<$Res>
    implements $JournalEntryLinesSuccessCopyWith<$Res> {
  _$JournalEntryLinesSuccessCopyWithImpl(this._self, this._then);

  final JournalEntryLinesSuccess _self;
  final $Res Function(JournalEntryLinesSuccess) _then;

  /// Create a copy of JournalEntryLinesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(JournalEntryLinesSuccess(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class JournalEntryLinesError implements JournalEntryLinesState {
  const JournalEntryLinesError(this.message);

  final String message;

  /// Create a copy of JournalEntryLinesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $JournalEntryLinesErrorCopyWith<JournalEntryLinesError> get copyWith =>
      _$JournalEntryLinesErrorCopyWithImpl<JournalEntryLinesError>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is JournalEntryLinesError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'JournalEntryLinesState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $JournalEntryLinesErrorCopyWith<$Res>
    implements $JournalEntryLinesStateCopyWith<$Res> {
  factory $JournalEntryLinesErrorCopyWith(JournalEntryLinesError value,
          $Res Function(JournalEntryLinesError) _then) =
      _$JournalEntryLinesErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$JournalEntryLinesErrorCopyWithImpl<$Res>
    implements $JournalEntryLinesErrorCopyWith<$Res> {
  _$JournalEntryLinesErrorCopyWithImpl(this._self, this._then);

  final JournalEntryLinesError _self;
  final $Res Function(JournalEntryLinesError) _then;

  /// Create a copy of JournalEntryLinesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(JournalEntryLinesError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
