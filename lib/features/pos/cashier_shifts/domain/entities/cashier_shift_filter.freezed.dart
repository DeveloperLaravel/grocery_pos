// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cashier_shift_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashierShiftFilter {
  int? get registerId;
  int? get terminalId;
  int? get cashierId;
  String? get status;
  DateTime? get from;
  DateTime? get to;

  /// Create a copy of CashierShiftFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashierShiftFilterCopyWith<CashierShiftFilter> get copyWith =>
      _$CashierShiftFilterCopyWithImpl<CashierShiftFilter>(
          this as CashierShiftFilter, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashierShiftFilter &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, registerId, terminalId, cashierId, status, from, to);

  @override
  String toString() {
    return 'CashierShiftFilter(registerId: $registerId, terminalId: $terminalId, cashierId: $cashierId, status: $status, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class $CashierShiftFilterCopyWith<$Res> {
  factory $CashierShiftFilterCopyWith(
          CashierShiftFilter value, $Res Function(CashierShiftFilter) _then) =
      _$CashierShiftFilterCopyWithImpl;
  @useResult
  $Res call(
      {int? registerId,
      int? terminalId,
      int? cashierId,
      String? status,
      DateTime? from,
      DateTime? to});
}

/// @nodoc
class _$CashierShiftFilterCopyWithImpl<$Res>
    implements $CashierShiftFilterCopyWith<$Res> {
  _$CashierShiftFilterCopyWithImpl(this._self, this._then);

  final CashierShiftFilter _self;
  final $Res Function(CashierShiftFilter) _then;

  /// Create a copy of CashierShiftFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? registerId = freezed,
    Object? terminalId = freezed,
    Object? cashierId = freezed,
    Object? status = freezed,
    Object? from = freezed,
    Object? to = freezed,
  }) {
    return _then(_self.copyWith(
      registerId: freezed == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int?,
      terminalId: freezed == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int?,
      cashierId: freezed == cashierId
          ? _self.cashierId
          : cashierId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      from: freezed == from
          ? _self.from
          : from // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      to: freezed == to
          ? _self.to
          : to // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CashierShiftFilter].
extension CashierShiftFilterPatterns on CashierShiftFilter {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CashierShiftFilter value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashierShiftFilter() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_CashierShiftFilter value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShiftFilter():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CashierShiftFilter value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShiftFilter() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(int? registerId, int? terminalId, int? cashierId,
            String? status, DateTime? from, DateTime? to)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashierShiftFilter() when $default != null:
        return $default(_that.registerId, _that.terminalId, _that.cashierId,
            _that.status, _that.from, _that.to);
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
  TResult when<TResult extends Object?>(
    TResult Function(int? registerId, int? terminalId, int? cashierId,
            String? status, DateTime? from, DateTime? to)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShiftFilter():
        return $default(_that.registerId, _that.terminalId, _that.cashierId,
            _that.status, _that.from, _that.to);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(int? registerId, int? terminalId, int? cashierId,
            String? status, DateTime? from, DateTime? to)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShiftFilter() when $default != null:
        return $default(_that.registerId, _that.terminalId, _that.cashierId,
            _that.status, _that.from, _that.to);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CashierShiftFilter implements CashierShiftFilter {
  const _CashierShiftFilter(
      {this.registerId,
      this.terminalId,
      this.cashierId,
      this.status,
      this.from,
      this.to});

  @override
  final int? registerId;
  @override
  final int? terminalId;
  @override
  final int? cashierId;
  @override
  final String? status;
  @override
  final DateTime? from;
  @override
  final DateTime? to;

  /// Create a copy of CashierShiftFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashierShiftFilterCopyWith<_CashierShiftFilter> get copyWith =>
      __$CashierShiftFilterCopyWithImpl<_CashierShiftFilter>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashierShiftFilter &&
            (identical(other.registerId, registerId) ||
                other.registerId == registerId) &&
            (identical(other.terminalId, terminalId) ||
                other.terminalId == terminalId) &&
            (identical(other.cashierId, cashierId) ||
                other.cashierId == cashierId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, registerId, terminalId, cashierId, status, from, to);

  @override
  String toString() {
    return 'CashierShiftFilter(registerId: $registerId, terminalId: $terminalId, cashierId: $cashierId, status: $status, from: $from, to: $to)';
  }
}

/// @nodoc
abstract mixin class _$CashierShiftFilterCopyWith<$Res>
    implements $CashierShiftFilterCopyWith<$Res> {
  factory _$CashierShiftFilterCopyWith(
          _CashierShiftFilter value, $Res Function(_CashierShiftFilter) _then) =
      __$CashierShiftFilterCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? registerId,
      int? terminalId,
      int? cashierId,
      String? status,
      DateTime? from,
      DateTime? to});
}

/// @nodoc
class __$CashierShiftFilterCopyWithImpl<$Res>
    implements _$CashierShiftFilterCopyWith<$Res> {
  __$CashierShiftFilterCopyWithImpl(this._self, this._then);

  final _CashierShiftFilter _self;
  final $Res Function(_CashierShiftFilter) _then;

  /// Create a copy of CashierShiftFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? registerId = freezed,
    Object? terminalId = freezed,
    Object? cashierId = freezed,
    Object? status = freezed,
    Object? from = freezed,
    Object? to = freezed,
  }) {
    return _then(_CashierShiftFilter(
      registerId: freezed == registerId
          ? _self.registerId
          : registerId // ignore: cast_nullable_to_non_nullable
              as int?,
      terminalId: freezed == terminalId
          ? _self.terminalId
          : terminalId // ignore: cast_nullable_to_non_nullable
              as int?,
      cashierId: freezed == cashierId
          ? _self.cashierId
          : cashierId // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      from: freezed == from
          ? _self.from
          : from // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      to: freezed == to
          ? _self.to
          : to // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
