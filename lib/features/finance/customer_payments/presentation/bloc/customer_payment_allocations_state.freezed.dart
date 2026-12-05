// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_payment_allocations_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerPaymentAllocationsState {
  List<CustomerPaymentAllocation> get allocations;
  bool get isLoading;
  bool get isSaving;
  bool get isWatching;
  bool get isSuccess;
  int? get selectedPaymentId;
  int? get selectedSaleId;
  double get totalAllocated;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of CustomerPaymentAllocationsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CustomerPaymentAllocationsStateCopyWith<CustomerPaymentAllocationsState>
      get copyWith => _$CustomerPaymentAllocationsStateCopyWithImpl<
              CustomerPaymentAllocationsState>(
          this as CustomerPaymentAllocationsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CustomerPaymentAllocationsState &&
            const DeepCollectionEquality()
                .equals(other.allocations, allocations) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.selectedPaymentId, selectedPaymentId) ||
                other.selectedPaymentId == selectedPaymentId) &&
            (identical(other.selectedSaleId, selectedSaleId) ||
                other.selectedSaleId == selectedSaleId) &&
            (identical(other.totalAllocated, totalAllocated) ||
                other.totalAllocated == totalAllocated) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(allocations),
      isLoading,
      isSaving,
      isWatching,
      isSuccess,
      selectedPaymentId,
      selectedSaleId,
      totalAllocated,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'CustomerPaymentAllocationsState(allocations: $allocations, isLoading: $isLoading, isSaving: $isSaving, isWatching: $isWatching, isSuccess: $isSuccess, selectedPaymentId: $selectedPaymentId, selectedSaleId: $selectedSaleId, totalAllocated: $totalAllocated, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $CustomerPaymentAllocationsStateCopyWith<$Res> {
  factory $CustomerPaymentAllocationsStateCopyWith(
          CustomerPaymentAllocationsState value,
          $Res Function(CustomerPaymentAllocationsState) _then) =
      _$CustomerPaymentAllocationsStateCopyWithImpl;
  @useResult
  $Res call(
      {List<CustomerPaymentAllocation> allocations,
      bool isLoading,
      bool isSaving,
      bool isWatching,
      bool isSuccess,
      int? selectedPaymentId,
      int? selectedSaleId,
      double totalAllocated,
      String? errorMessage,
      String? successMessage});
}

/// @nodoc
class _$CustomerPaymentAllocationsStateCopyWithImpl<$Res>
    implements $CustomerPaymentAllocationsStateCopyWith<$Res> {
  _$CustomerPaymentAllocationsStateCopyWithImpl(this._self, this._then);

  final CustomerPaymentAllocationsState _self;
  final $Res Function(CustomerPaymentAllocationsState) _then;

  /// Create a copy of CustomerPaymentAllocationsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allocations = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isWatching = null,
    Object? isSuccess = null,
    Object? selectedPaymentId = freezed,
    Object? selectedSaleId = freezed,
    Object? totalAllocated = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      allocations: null == allocations
          ? _self.allocations
          : allocations // ignore: cast_nullable_to_non_nullable
              as List<CustomerPaymentAllocation>,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      selectedPaymentId: freezed == selectedPaymentId
          ? _self.selectedPaymentId
          : selectedPaymentId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedSaleId: freezed == selectedSaleId
          ? _self.selectedSaleId
          : selectedSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      totalAllocated: null == totalAllocated
          ? _self.totalAllocated
          : totalAllocated // ignore: cast_nullable_to_non_nullable
              as double,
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
}

/// Adds pattern-matching-related methods to [CustomerPaymentAllocationsState].
extension CustomerPaymentAllocationsStatePatterns
    on CustomerPaymentAllocationsState {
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
    TResult Function(_CustomerPaymentAllocationsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocationsState() when $default != null:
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
    TResult Function(_CustomerPaymentAllocationsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocationsState():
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
    TResult? Function(_CustomerPaymentAllocationsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocationsState() when $default != null:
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
            List<CustomerPaymentAllocation> allocations,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            bool isSuccess,
            int? selectedPaymentId,
            int? selectedSaleId,
            double totalAllocated,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocationsState() when $default != null:
        return $default(
            _that.allocations,
            _that.isLoading,
            _that.isSaving,
            _that.isWatching,
            _that.isSuccess,
            _that.selectedPaymentId,
            _that.selectedSaleId,
            _that.totalAllocated,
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
            List<CustomerPaymentAllocation> allocations,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            bool isSuccess,
            int? selectedPaymentId,
            int? selectedSaleId,
            double totalAllocated,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocationsState():
        return $default(
            _that.allocations,
            _that.isLoading,
            _that.isSaving,
            _that.isWatching,
            _that.isSuccess,
            _that.selectedPaymentId,
            _that.selectedSaleId,
            _that.totalAllocated,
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
            List<CustomerPaymentAllocation> allocations,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            bool isSuccess,
            int? selectedPaymentId,
            int? selectedSaleId,
            double totalAllocated,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentAllocationsState() when $default != null:
        return $default(
            _that.allocations,
            _that.isLoading,
            _that.isSaving,
            _that.isWatching,
            _that.isSuccess,
            _that.selectedPaymentId,
            _that.selectedSaleId,
            _that.totalAllocated,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CustomerPaymentAllocationsState
    implements CustomerPaymentAllocationsState {
  const _CustomerPaymentAllocationsState(
      {final List<CustomerPaymentAllocation> allocations = const [],
      this.isLoading = false,
      this.isSaving = false,
      this.isWatching = false,
      this.isSuccess = false,
      this.selectedPaymentId,
      this.selectedSaleId,
      this.totalAllocated = 0.0,
      this.errorMessage,
      this.successMessage})
      : _allocations = allocations;

  final List<CustomerPaymentAllocation> _allocations;
  @override
  @JsonKey()
  List<CustomerPaymentAllocation> get allocations {
    if (_allocations is EqualUnmodifiableListView) return _allocations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allocations);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSaving;
  @override
  @JsonKey()
  final bool isWatching;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  final int? selectedPaymentId;
  @override
  final int? selectedSaleId;
  @override
  @JsonKey()
  final double totalAllocated;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of CustomerPaymentAllocationsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CustomerPaymentAllocationsStateCopyWith<_CustomerPaymentAllocationsState>
      get copyWith => __$CustomerPaymentAllocationsStateCopyWithImpl<
          _CustomerPaymentAllocationsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CustomerPaymentAllocationsState &&
            const DeepCollectionEquality()
                .equals(other._allocations, _allocations) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.selectedPaymentId, selectedPaymentId) ||
                other.selectedPaymentId == selectedPaymentId) &&
            (identical(other.selectedSaleId, selectedSaleId) ||
                other.selectedSaleId == selectedSaleId) &&
            (identical(other.totalAllocated, totalAllocated) ||
                other.totalAllocated == totalAllocated) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_allocations),
      isLoading,
      isSaving,
      isWatching,
      isSuccess,
      selectedPaymentId,
      selectedSaleId,
      totalAllocated,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'CustomerPaymentAllocationsState(allocations: $allocations, isLoading: $isLoading, isSaving: $isSaving, isWatching: $isWatching, isSuccess: $isSuccess, selectedPaymentId: $selectedPaymentId, selectedSaleId: $selectedSaleId, totalAllocated: $totalAllocated, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$CustomerPaymentAllocationsStateCopyWith<$Res>
    implements $CustomerPaymentAllocationsStateCopyWith<$Res> {
  factory _$CustomerPaymentAllocationsStateCopyWith(
          _CustomerPaymentAllocationsState value,
          $Res Function(_CustomerPaymentAllocationsState) _then) =
      __$CustomerPaymentAllocationsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<CustomerPaymentAllocation> allocations,
      bool isLoading,
      bool isSaving,
      bool isWatching,
      bool isSuccess,
      int? selectedPaymentId,
      int? selectedSaleId,
      double totalAllocated,
      String? errorMessage,
      String? successMessage});
}

/// @nodoc
class __$CustomerPaymentAllocationsStateCopyWithImpl<$Res>
    implements _$CustomerPaymentAllocationsStateCopyWith<$Res> {
  __$CustomerPaymentAllocationsStateCopyWithImpl(this._self, this._then);

  final _CustomerPaymentAllocationsState _self;
  final $Res Function(_CustomerPaymentAllocationsState) _then;

  /// Create a copy of CustomerPaymentAllocationsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? allocations = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isWatching = null,
    Object? isSuccess = null,
    Object? selectedPaymentId = freezed,
    Object? selectedSaleId = freezed,
    Object? totalAllocated = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_CustomerPaymentAllocationsState(
      allocations: null == allocations
          ? _self._allocations
          : allocations // ignore: cast_nullable_to_non_nullable
              as List<CustomerPaymentAllocation>,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      selectedPaymentId: freezed == selectedPaymentId
          ? _self.selectedPaymentId
          : selectedPaymentId // ignore: cast_nullable_to_non_nullable
              as int?,
      selectedSaleId: freezed == selectedSaleId
          ? _self.selectedSaleId
          : selectedSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      totalAllocated: null == totalAllocated
          ? _self.totalAllocated
          : totalAllocated // ignore: cast_nullable_to_non_nullable
              as double,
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
}

// dart format on
