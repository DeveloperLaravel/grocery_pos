// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cashier_shifts_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashierShiftsState {
// Main list
  List<CashierShift> get shifts; // Selected shift
  CashierShift? get selectedShift; // Open shift for register
  CashierShift? get openShift; // Current filter
  CashierShiftFilter get filter; // Loading states
  bool get isLoading;
  bool get isWatching;
  bool get isOpening;
  bool get isClosing;
  bool get isCancelling;
  bool get isLoadingDetails;
  bool get isLoadingOpenShift; // Operation result
  int? get lastCreatedShiftId; // Error and success
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of CashierShiftsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashierShiftsStateCopyWith<CashierShiftsState> get copyWith =>
      _$CashierShiftsStateCopyWithImpl<CashierShiftsState>(
          this as CashierShiftsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashierShiftsState &&
            const DeepCollectionEquality().equals(other.shifts, shifts) &&
            (identical(other.selectedShift, selectedShift) ||
                other.selectedShift == selectedShift) &&
            (identical(other.openShift, openShift) ||
                other.openShift == openShift) &&
            (identical(other.filter, filter) || other.filter == filter) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isOpening, isOpening) ||
                other.isOpening == isOpening) &&
            (identical(other.isClosing, isClosing) ||
                other.isClosing == isClosing) &&
            (identical(other.isCancelling, isCancelling) ||
                other.isCancelling == isCancelling) &&
            (identical(other.isLoadingDetails, isLoadingDetails) ||
                other.isLoadingDetails == isLoadingDetails) &&
            (identical(other.isLoadingOpenShift, isLoadingOpenShift) ||
                other.isLoadingOpenShift == isLoadingOpenShift) &&
            (identical(other.lastCreatedShiftId, lastCreatedShiftId) ||
                other.lastCreatedShiftId == lastCreatedShiftId) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(shifts),
      selectedShift,
      openShift,
      filter,
      isLoading,
      isWatching,
      isOpening,
      isClosing,
      isCancelling,
      isLoadingDetails,
      isLoadingOpenShift,
      lastCreatedShiftId,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'CashierShiftsState(shifts: $shifts, selectedShift: $selectedShift, openShift: $openShift, filter: $filter, isLoading: $isLoading, isWatching: $isWatching, isOpening: $isOpening, isClosing: $isClosing, isCancelling: $isCancelling, isLoadingDetails: $isLoadingDetails, isLoadingOpenShift: $isLoadingOpenShift, lastCreatedShiftId: $lastCreatedShiftId, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $CashierShiftsStateCopyWith<$Res> {
  factory $CashierShiftsStateCopyWith(
          CashierShiftsState value, $Res Function(CashierShiftsState) _then) =
      _$CashierShiftsStateCopyWithImpl;
  @useResult
  $Res call(
      {List<CashierShift> shifts,
      CashierShift? selectedShift,
      CashierShift? openShift,
      CashierShiftFilter filter,
      bool isLoading,
      bool isWatching,
      bool isOpening,
      bool isClosing,
      bool isCancelling,
      bool isLoadingDetails,
      bool isLoadingOpenShift,
      int? lastCreatedShiftId,
      String? errorMessage,
      String? successMessage});

  $CashierShiftCopyWith<$Res>? get selectedShift;
  $CashierShiftCopyWith<$Res>? get openShift;
  $CashierShiftFilterCopyWith<$Res> get filter;
}

/// @nodoc
class _$CashierShiftsStateCopyWithImpl<$Res>
    implements $CashierShiftsStateCopyWith<$Res> {
  _$CashierShiftsStateCopyWithImpl(this._self, this._then);

  final CashierShiftsState _self;
  final $Res Function(CashierShiftsState) _then;

  /// Create a copy of CashierShiftsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shifts = null,
    Object? selectedShift = freezed,
    Object? openShift = freezed,
    Object? filter = null,
    Object? isLoading = null,
    Object? isWatching = null,
    Object? isOpening = null,
    Object? isClosing = null,
    Object? isCancelling = null,
    Object? isLoadingDetails = null,
    Object? isLoadingOpenShift = null,
    Object? lastCreatedShiftId = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      shifts: null == shifts
          ? _self.shifts
          : shifts // ignore: cast_nullable_to_non_nullable
              as List<CashierShift>,
      selectedShift: freezed == selectedShift
          ? _self.selectedShift
          : selectedShift // ignore: cast_nullable_to_non_nullable
              as CashierShift?,
      openShift: freezed == openShift
          ? _self.openShift
          : openShift // ignore: cast_nullable_to_non_nullable
              as CashierShift?,
      filter: null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as CashierShiftFilter,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isOpening: null == isOpening
          ? _self.isOpening
          : isOpening // ignore: cast_nullable_to_non_nullable
              as bool,
      isClosing: null == isClosing
          ? _self.isClosing
          : isClosing // ignore: cast_nullable_to_non_nullable
              as bool,
      isCancelling: null == isCancelling
          ? _self.isCancelling
          : isCancelling // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingDetails: null == isLoadingDetails
          ? _self.isLoadingDetails
          : isLoadingDetails // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingOpenShift: null == isLoadingOpenShift
          ? _self.isLoadingOpenShift
          : isLoadingOpenShift // ignore: cast_nullable_to_non_nullable
              as bool,
      lastCreatedShiftId: freezed == lastCreatedShiftId
          ? _self.lastCreatedShiftId
          : lastCreatedShiftId // ignore: cast_nullable_to_non_nullable
              as int?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of CashierShiftsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashierShiftCopyWith<$Res>? get selectedShift {
    if (_self.selectedShift == null) {
      return null;
    }

    return $CashierShiftCopyWith<$Res>(_self.selectedShift!, (value) {
      return _then(_self.copyWith(selectedShift: value));
    });
  }

  /// Create a copy of CashierShiftsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashierShiftCopyWith<$Res>? get openShift {
    if (_self.openShift == null) {
      return null;
    }

    return $CashierShiftCopyWith<$Res>(_self.openShift!, (value) {
      return _then(_self.copyWith(openShift: value));
    });
  }

  /// Create a copy of CashierShiftsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashierShiftFilterCopyWith<$Res> get filter {
    return $CashierShiftFilterCopyWith<$Res>(_self.filter, (value) {
      return _then(_self.copyWith(filter: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CashierShiftsState].
extension CashierShiftsStatePatterns on CashierShiftsState {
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
    TResult Function(_CashierShiftsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashierShiftsState() when $default != null:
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
    TResult Function(_CashierShiftsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShiftsState():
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
    TResult? Function(_CashierShiftsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShiftsState() when $default != null:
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
    TResult Function(
            List<CashierShift> shifts,
            CashierShift? selectedShift,
            CashierShift? openShift,
            CashierShiftFilter filter,
            bool isLoading,
            bool isWatching,
            bool isOpening,
            bool isClosing,
            bool isCancelling,
            bool isLoadingDetails,
            bool isLoadingOpenShift,
            int? lastCreatedShiftId,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashierShiftsState() when $default != null:
        return $default(
            _that.shifts,
            _that.selectedShift,
            _that.openShift,
            _that.filter,
            _that.isLoading,
            _that.isWatching,
            _that.isOpening,
            _that.isClosing,
            _that.isCancelling,
            _that.isLoadingDetails,
            _that.isLoadingOpenShift,
            _that.lastCreatedShiftId,
            _that.errorMessage,
            _that.successMessage);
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
    TResult Function(
            List<CashierShift> shifts,
            CashierShift? selectedShift,
            CashierShift? openShift,
            CashierShiftFilter filter,
            bool isLoading,
            bool isWatching,
            bool isOpening,
            bool isClosing,
            bool isCancelling,
            bool isLoadingDetails,
            bool isLoadingOpenShift,
            int? lastCreatedShiftId,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShiftsState():
        return $default(
            _that.shifts,
            _that.selectedShift,
            _that.openShift,
            _that.filter,
            _that.isLoading,
            _that.isWatching,
            _that.isOpening,
            _that.isClosing,
            _that.isCancelling,
            _that.isLoadingDetails,
            _that.isLoadingOpenShift,
            _that.lastCreatedShiftId,
            _that.errorMessage,
            _that.successMessage);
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
    TResult? Function(
            List<CashierShift> shifts,
            CashierShift? selectedShift,
            CashierShift? openShift,
            CashierShiftFilter filter,
            bool isLoading,
            bool isWatching,
            bool isOpening,
            bool isClosing,
            bool isCancelling,
            bool isLoadingDetails,
            bool isLoadingOpenShift,
            int? lastCreatedShiftId,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashierShiftsState() when $default != null:
        return $default(
            _that.shifts,
            _that.selectedShift,
            _that.openShift,
            _that.filter,
            _that.isLoading,
            _that.isWatching,
            _that.isOpening,
            _that.isClosing,
            _that.isCancelling,
            _that.isLoadingDetails,
            _that.isLoadingOpenShift,
            _that.lastCreatedShiftId,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CashierShiftsState implements CashierShiftsState {
  const _CashierShiftsState(
      {final List<CashierShift> shifts = const [],
      this.selectedShift,
      this.openShift,
      this.filter = const CashierShiftFilter(),
      this.isLoading = false,
      this.isWatching = false,
      this.isOpening = false,
      this.isClosing = false,
      this.isCancelling = false,
      this.isLoadingDetails = false,
      this.isLoadingOpenShift = false,
      this.lastCreatedShiftId,
      this.errorMessage,
      this.successMessage})
      : _shifts = shifts;

// Main list
  final List<CashierShift> _shifts;
// Main list
  @override
  @JsonKey()
  List<CashierShift> get shifts {
    if (_shifts is EqualUnmodifiableListView) return _shifts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_shifts);
  }

// Selected shift
  @override
  final CashierShift? selectedShift;
// Open shift for register
  @override
  final CashierShift? openShift;
// Current filter
  @override
  @JsonKey()
  final CashierShiftFilter filter;
// Loading states
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isWatching;
  @override
  @JsonKey()
  final bool isOpening;
  @override
  @JsonKey()
  final bool isClosing;
  @override
  @JsonKey()
  final bool isCancelling;
  @override
  @JsonKey()
  final bool isLoadingDetails;
  @override
  @JsonKey()
  final bool isLoadingOpenShift;
// Operation result
  @override
  final int? lastCreatedShiftId;
// Error and success
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of CashierShiftsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashierShiftsStateCopyWith<_CashierShiftsState> get copyWith =>
      __$CashierShiftsStateCopyWithImpl<_CashierShiftsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashierShiftsState &&
            const DeepCollectionEquality().equals(other._shifts, _shifts) &&
            (identical(other.selectedShift, selectedShift) ||
                other.selectedShift == selectedShift) &&
            (identical(other.openShift, openShift) ||
                other.openShift == openShift) &&
            (identical(other.filter, filter) || other.filter == filter) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isOpening, isOpening) ||
                other.isOpening == isOpening) &&
            (identical(other.isClosing, isClosing) ||
                other.isClosing == isClosing) &&
            (identical(other.isCancelling, isCancelling) ||
                other.isCancelling == isCancelling) &&
            (identical(other.isLoadingDetails, isLoadingDetails) ||
                other.isLoadingDetails == isLoadingDetails) &&
            (identical(other.isLoadingOpenShift, isLoadingOpenShift) ||
                other.isLoadingOpenShift == isLoadingOpenShift) &&
            (identical(other.lastCreatedShiftId, lastCreatedShiftId) ||
                other.lastCreatedShiftId == lastCreatedShiftId) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_shifts),
      selectedShift,
      openShift,
      filter,
      isLoading,
      isWatching,
      isOpening,
      isClosing,
      isCancelling,
      isLoadingDetails,
      isLoadingOpenShift,
      lastCreatedShiftId,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'CashierShiftsState(shifts: $shifts, selectedShift: $selectedShift, openShift: $openShift, filter: $filter, isLoading: $isLoading, isWatching: $isWatching, isOpening: $isOpening, isClosing: $isClosing, isCancelling: $isCancelling, isLoadingDetails: $isLoadingDetails, isLoadingOpenShift: $isLoadingOpenShift, lastCreatedShiftId: $lastCreatedShiftId, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$CashierShiftsStateCopyWith<$Res>
    implements $CashierShiftsStateCopyWith<$Res> {
  factory _$CashierShiftsStateCopyWith(
          _CashierShiftsState value, $Res Function(_CashierShiftsState) _then) =
      __$CashierShiftsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<CashierShift> shifts,
      CashierShift? selectedShift,
      CashierShift? openShift,
      CashierShiftFilter filter,
      bool isLoading,
      bool isWatching,
      bool isOpening,
      bool isClosing,
      bool isCancelling,
      bool isLoadingDetails,
      bool isLoadingOpenShift,
      int? lastCreatedShiftId,
      String? errorMessage,
      String? successMessage});

  @override
  $CashierShiftCopyWith<$Res>? get selectedShift;
  @override
  $CashierShiftCopyWith<$Res>? get openShift;
  @override
  $CashierShiftFilterCopyWith<$Res> get filter;
}

/// @nodoc
class __$CashierShiftsStateCopyWithImpl<$Res>
    implements _$CashierShiftsStateCopyWith<$Res> {
  __$CashierShiftsStateCopyWithImpl(this._self, this._then);

  final _CashierShiftsState _self;
  final $Res Function(_CashierShiftsState) _then;

  /// Create a copy of CashierShiftsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? shifts = null,
    Object? selectedShift = freezed,
    Object? openShift = freezed,
    Object? filter = null,
    Object? isLoading = null,
    Object? isWatching = null,
    Object? isOpening = null,
    Object? isClosing = null,
    Object? isCancelling = null,
    Object? isLoadingDetails = null,
    Object? isLoadingOpenShift = null,
    Object? lastCreatedShiftId = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_CashierShiftsState(
      shifts: null == shifts
          ? _self._shifts
          : shifts // ignore: cast_nullable_to_non_nullable
              as List<CashierShift>,
      selectedShift: freezed == selectedShift
          ? _self.selectedShift
          : selectedShift // ignore: cast_nullable_to_non_nullable
              as CashierShift?,
      openShift: freezed == openShift
          ? _self.openShift
          : openShift // ignore: cast_nullable_to_non_nullable
              as CashierShift?,
      filter: null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as CashierShiftFilter,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isOpening: null == isOpening
          ? _self.isOpening
          : isOpening // ignore: cast_nullable_to_non_nullable
              as bool,
      isClosing: null == isClosing
          ? _self.isClosing
          : isClosing // ignore: cast_nullable_to_non_nullable
              as bool,
      isCancelling: null == isCancelling
          ? _self.isCancelling
          : isCancelling // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingDetails: null == isLoadingDetails
          ? _self.isLoadingDetails
          : isLoadingDetails // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingOpenShift: null == isLoadingOpenShift
          ? _self.isLoadingOpenShift
          : isLoadingOpenShift // ignore: cast_nullable_to_non_nullable
              as bool,
      lastCreatedShiftId: freezed == lastCreatedShiftId
          ? _self.lastCreatedShiftId
          : lastCreatedShiftId // ignore: cast_nullable_to_non_nullable
              as int?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of CashierShiftsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashierShiftCopyWith<$Res>? get selectedShift {
    if (_self.selectedShift == null) {
      return null;
    }

    return $CashierShiftCopyWith<$Res>(_self.selectedShift!, (value) {
      return _then(_self.copyWith(selectedShift: value));
    });
  }

  /// Create a copy of CashierShiftsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashierShiftCopyWith<$Res>? get openShift {
    if (_self.openShift == null) {
      return null;
    }

    return $CashierShiftCopyWith<$Res>(_self.openShift!, (value) {
      return _then(_self.copyWith(openShift: value));
    });
  }

  /// Create a copy of CashierShiftsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashierShiftFilterCopyWith<$Res> get filter {
    return $CashierShiftFilterCopyWith<$Res>(_self.filter, (value) {
      return _then(_self.copyWith(filter: value));
    });
  }
}

// dart format on
