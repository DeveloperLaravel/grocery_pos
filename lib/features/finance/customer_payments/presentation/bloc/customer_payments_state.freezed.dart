// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_payments_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerPaymentsState {
  List<CustomerPayment> get payments;
  CustomerPayment? get selectedPayment;
  double get totalPayments;
  double get allocatedAmount;
  double get unallocatedAmount;
  bool get isLoading;
  bool get isSaving;
  bool get isWatching;
  bool get isSuccess;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of CustomerPaymentsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CustomerPaymentsStateCopyWith<CustomerPaymentsState> get copyWith =>
      _$CustomerPaymentsStateCopyWithImpl<CustomerPaymentsState>(
          this as CustomerPaymentsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CustomerPaymentsState &&
            const DeepCollectionEquality().equals(other.payments, payments) &&
            (identical(other.selectedPayment, selectedPayment) ||
                other.selectedPayment == selectedPayment) &&
            (identical(other.totalPayments, totalPayments) ||
                other.totalPayments == totalPayments) &&
            (identical(other.allocatedAmount, allocatedAmount) ||
                other.allocatedAmount == allocatedAmount) &&
            (identical(other.unallocatedAmount, unallocatedAmount) ||
                other.unallocatedAmount == unallocatedAmount) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(payments),
      selectedPayment,
      totalPayments,
      allocatedAmount,
      unallocatedAmount,
      isLoading,
      isSaving,
      isWatching,
      isSuccess,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'CustomerPaymentsState(payments: $payments, selectedPayment: $selectedPayment, totalPayments: $totalPayments, allocatedAmount: $allocatedAmount, unallocatedAmount: $unallocatedAmount, isLoading: $isLoading, isSaving: $isSaving, isWatching: $isWatching, isSuccess: $isSuccess, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $CustomerPaymentsStateCopyWith<$Res> {
  factory $CustomerPaymentsStateCopyWith(CustomerPaymentsState value,
          $Res Function(CustomerPaymentsState) _then) =
      _$CustomerPaymentsStateCopyWithImpl;
  @useResult
  $Res call(
      {List<CustomerPayment> payments,
      CustomerPayment? selectedPayment,
      double totalPayments,
      double allocatedAmount,
      double unallocatedAmount,
      bool isLoading,
      bool isSaving,
      bool isWatching,
      bool isSuccess,
      String? errorMessage,
      String? successMessage});

  $CustomerPaymentCopyWith<$Res>? get selectedPayment;
}

/// @nodoc
class _$CustomerPaymentsStateCopyWithImpl<$Res>
    implements $CustomerPaymentsStateCopyWith<$Res> {
  _$CustomerPaymentsStateCopyWithImpl(this._self, this._then);

  final CustomerPaymentsState _self;
  final $Res Function(CustomerPaymentsState) _then;

  /// Create a copy of CustomerPaymentsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? payments = null,
    Object? selectedPayment = freezed,
    Object? totalPayments = null,
    Object? allocatedAmount = null,
    Object? unallocatedAmount = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isWatching = null,
    Object? isSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      payments: null == payments
          ? _self.payments
          : payments // ignore: cast_nullable_to_non_nullable
              as List<CustomerPayment>,
      selectedPayment: freezed == selectedPayment
          ? _self.selectedPayment
          : selectedPayment // ignore: cast_nullable_to_non_nullable
              as CustomerPayment?,
      totalPayments: null == totalPayments
          ? _self.totalPayments
          : totalPayments // ignore: cast_nullable_to_non_nullable
              as double,
      allocatedAmount: null == allocatedAmount
          ? _self.allocatedAmount
          : allocatedAmount // ignore: cast_nullable_to_non_nullable
              as double,
      unallocatedAmount: null == unallocatedAmount
          ? _self.unallocatedAmount
          : unallocatedAmount // ignore: cast_nullable_to_non_nullable
              as double,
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

  /// Create a copy of CustomerPaymentsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomerPaymentCopyWith<$Res>? get selectedPayment {
    if (_self.selectedPayment == null) {
      return null;
    }

    return $CustomerPaymentCopyWith<$Res>(_self.selectedPayment!, (value) {
      return _then(_self.copyWith(selectedPayment: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CustomerPaymentsState].
extension CustomerPaymentsStatePatterns on CustomerPaymentsState {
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
    TResult Function(_CustomerPaymentsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentsState() when $default != null:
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
    TResult Function(_CustomerPaymentsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentsState():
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
    TResult? Function(_CustomerPaymentsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentsState() when $default != null:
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
            List<CustomerPayment> payments,
            CustomerPayment? selectedPayment,
            double totalPayments,
            double allocatedAmount,
            double unallocatedAmount,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            bool isSuccess,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentsState() when $default != null:
        return $default(
            _that.payments,
            _that.selectedPayment,
            _that.totalPayments,
            _that.allocatedAmount,
            _that.unallocatedAmount,
            _that.isLoading,
            _that.isSaving,
            _that.isWatching,
            _that.isSuccess,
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
            List<CustomerPayment> payments,
            CustomerPayment? selectedPayment,
            double totalPayments,
            double allocatedAmount,
            double unallocatedAmount,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            bool isSuccess,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentsState():
        return $default(
            _that.payments,
            _that.selectedPayment,
            _that.totalPayments,
            _that.allocatedAmount,
            _that.unallocatedAmount,
            _that.isLoading,
            _that.isSaving,
            _that.isWatching,
            _that.isSuccess,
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
            List<CustomerPayment> payments,
            CustomerPayment? selectedPayment,
            double totalPayments,
            double allocatedAmount,
            double unallocatedAmount,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            bool isSuccess,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CustomerPaymentsState() when $default != null:
        return $default(
            _that.payments,
            _that.selectedPayment,
            _that.totalPayments,
            _that.allocatedAmount,
            _that.unallocatedAmount,
            _that.isLoading,
            _that.isSaving,
            _that.isWatching,
            _that.isSuccess,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CustomerPaymentsState implements CustomerPaymentsState {
  const _CustomerPaymentsState(
      {final List<CustomerPayment> payments = const [],
      this.selectedPayment,
      this.totalPayments = 0.0,
      this.allocatedAmount = 0.0,
      this.unallocatedAmount = 0.0,
      this.isLoading = false,
      this.isSaving = false,
      this.isWatching = false,
      this.isSuccess = false,
      this.errorMessage,
      this.successMessage})
      : _payments = payments;

  final List<CustomerPayment> _payments;
  @override
  @JsonKey()
  List<CustomerPayment> get payments {
    if (_payments is EqualUnmodifiableListView) return _payments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_payments);
  }

  @override
  final CustomerPayment? selectedPayment;
  @override
  @JsonKey()
  final double totalPayments;
  @override
  @JsonKey()
  final double allocatedAmount;
  @override
  @JsonKey()
  final double unallocatedAmount;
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
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of CustomerPaymentsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CustomerPaymentsStateCopyWith<_CustomerPaymentsState> get copyWith =>
      __$CustomerPaymentsStateCopyWithImpl<_CustomerPaymentsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CustomerPaymentsState &&
            const DeepCollectionEquality().equals(other._payments, _payments) &&
            (identical(other.selectedPayment, selectedPayment) ||
                other.selectedPayment == selectedPayment) &&
            (identical(other.totalPayments, totalPayments) ||
                other.totalPayments == totalPayments) &&
            (identical(other.allocatedAmount, allocatedAmount) ||
                other.allocatedAmount == allocatedAmount) &&
            (identical(other.unallocatedAmount, unallocatedAmount) ||
                other.unallocatedAmount == unallocatedAmount) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_payments),
      selectedPayment,
      totalPayments,
      allocatedAmount,
      unallocatedAmount,
      isLoading,
      isSaving,
      isWatching,
      isSuccess,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'CustomerPaymentsState(payments: $payments, selectedPayment: $selectedPayment, totalPayments: $totalPayments, allocatedAmount: $allocatedAmount, unallocatedAmount: $unallocatedAmount, isLoading: $isLoading, isSaving: $isSaving, isWatching: $isWatching, isSuccess: $isSuccess, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$CustomerPaymentsStateCopyWith<$Res>
    implements $CustomerPaymentsStateCopyWith<$Res> {
  factory _$CustomerPaymentsStateCopyWith(_CustomerPaymentsState value,
          $Res Function(_CustomerPaymentsState) _then) =
      __$CustomerPaymentsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<CustomerPayment> payments,
      CustomerPayment? selectedPayment,
      double totalPayments,
      double allocatedAmount,
      double unallocatedAmount,
      bool isLoading,
      bool isSaving,
      bool isWatching,
      bool isSuccess,
      String? errorMessage,
      String? successMessage});

  @override
  $CustomerPaymentCopyWith<$Res>? get selectedPayment;
}

/// @nodoc
class __$CustomerPaymentsStateCopyWithImpl<$Res>
    implements _$CustomerPaymentsStateCopyWith<$Res> {
  __$CustomerPaymentsStateCopyWithImpl(this._self, this._then);

  final _CustomerPaymentsState _self;
  final $Res Function(_CustomerPaymentsState) _then;

  /// Create a copy of CustomerPaymentsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? payments = null,
    Object? selectedPayment = freezed,
    Object? totalPayments = null,
    Object? allocatedAmount = null,
    Object? unallocatedAmount = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isWatching = null,
    Object? isSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_CustomerPaymentsState(
      payments: null == payments
          ? _self._payments
          : payments // ignore: cast_nullable_to_non_nullable
              as List<CustomerPayment>,
      selectedPayment: freezed == selectedPayment
          ? _self.selectedPayment
          : selectedPayment // ignore: cast_nullable_to_non_nullable
              as CustomerPayment?,
      totalPayments: null == totalPayments
          ? _self.totalPayments
          : totalPayments // ignore: cast_nullable_to_non_nullable
              as double,
      allocatedAmount: null == allocatedAmount
          ? _self.allocatedAmount
          : allocatedAmount // ignore: cast_nullable_to_non_nullable
              as double,
      unallocatedAmount: null == unallocatedAmount
          ? _self.unallocatedAmount
          : unallocatedAmount // ignore: cast_nullable_to_non_nullable
              as double,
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

  /// Create a copy of CustomerPaymentsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomerPaymentCopyWith<$Res>? get selectedPayment {
    if (_self.selectedPayment == null) {
      return null;
    }

    return $CustomerPaymentCopyWith<$Res>(_self.selectedPayment!, (value) {
      return _then(_self.copyWith(selectedPayment: value));
    });
  }
}

// dart format on
