// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_methods_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentMethodsState {
  List<PaymentMethod> get methods;
  PaymentMethod? get selectedMethod;
  bool get isLoading;
  bool get isSaving;
  bool get isDeleting;
  bool get isSearching;
  String? get errorMessage;
  String? get successMessage;
  int get count;
  bool? get codeExists;

  /// Create a copy of PaymentMethodsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PaymentMethodsStateCopyWith<PaymentMethodsState> get copyWith =>
      _$PaymentMethodsStateCopyWithImpl<PaymentMethodsState>(
          this as PaymentMethodsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PaymentMethodsState &&
            const DeepCollectionEquality().equals(other.methods, methods) &&
            (identical(other.selectedMethod, selectedMethod) ||
                other.selectedMethod == selectedMethod) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isSearching, isSearching) ||
                other.isSearching == isSearching) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.codeExists, codeExists) ||
                other.codeExists == codeExists));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(methods),
      selectedMethod,
      isLoading,
      isSaving,
      isDeleting,
      isSearching,
      errorMessage,
      successMessage,
      count,
      codeExists);

  @override
  String toString() {
    return 'PaymentMethodsState(methods: $methods, selectedMethod: $selectedMethod, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isSearching: $isSearching, errorMessage: $errorMessage, successMessage: $successMessage, count: $count, codeExists: $codeExists)';
  }
}

/// @nodoc
abstract mixin class $PaymentMethodsStateCopyWith<$Res> {
  factory $PaymentMethodsStateCopyWith(
          PaymentMethodsState value, $Res Function(PaymentMethodsState) _then) =
      _$PaymentMethodsStateCopyWithImpl;
  @useResult
  $Res call(
      {List<PaymentMethod> methods,
      PaymentMethod? selectedMethod,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isSearching,
      String? errorMessage,
      String? successMessage,
      int count,
      bool? codeExists});

  $PaymentMethodCopyWith<$Res>? get selectedMethod;
}

/// @nodoc
class _$PaymentMethodsStateCopyWithImpl<$Res>
    implements $PaymentMethodsStateCopyWith<$Res> {
  _$PaymentMethodsStateCopyWithImpl(this._self, this._then);

  final PaymentMethodsState _self;
  final $Res Function(PaymentMethodsState) _then;

  /// Create a copy of PaymentMethodsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? methods = null,
    Object? selectedMethod = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isSearching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? count = null,
    Object? codeExists = freezed,
  }) {
    return _then(_self.copyWith(
      methods: null == methods
          ? _self.methods
          : methods // ignore: cast_nullable_to_non_nullable
              as List<PaymentMethod>,
      selectedMethod: freezed == selectedMethod
          ? _self.selectedMethod
          : selectedMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleting: null == isDeleting
          ? _self.isDeleting
          : isDeleting // ignore: cast_nullable_to_non_nullable
              as bool,
      isSearching: null == isSearching
          ? _self.isSearching
          : isSearching // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      codeExists: freezed == codeExists
          ? _self.codeExists
          : codeExists // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }

  /// Create a copy of PaymentMethodsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentMethodCopyWith<$Res>? get selectedMethod {
    if (_self.selectedMethod == null) {
      return null;
    }

    return $PaymentMethodCopyWith<$Res>(_self.selectedMethod!, (value) {
      return _then(_self.copyWith(selectedMethod: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PaymentMethodsState].
extension PaymentMethodsStatePatterns on PaymentMethodsState {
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
    TResult Function(_PaymentMethodsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PaymentMethodsState() when $default != null:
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
    TResult Function(_PaymentMethodsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaymentMethodsState():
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
    TResult? Function(_PaymentMethodsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaymentMethodsState() when $default != null:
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
            List<PaymentMethod> methods,
            PaymentMethod? selectedMethod,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isSearching,
            String? errorMessage,
            String? successMessage,
            int count,
            bool? codeExists)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PaymentMethodsState() when $default != null:
        return $default(
            _that.methods,
            _that.selectedMethod,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isSearching,
            _that.errorMessage,
            _that.successMessage,
            _that.count,
            _that.codeExists);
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
            List<PaymentMethod> methods,
            PaymentMethod? selectedMethod,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isSearching,
            String? errorMessage,
            String? successMessage,
            int count,
            bool? codeExists)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaymentMethodsState():
        return $default(
            _that.methods,
            _that.selectedMethod,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isSearching,
            _that.errorMessage,
            _that.successMessage,
            _that.count,
            _that.codeExists);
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
            List<PaymentMethod> methods,
            PaymentMethod? selectedMethod,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isSearching,
            String? errorMessage,
            String? successMessage,
            int count,
            bool? codeExists)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaymentMethodsState() when $default != null:
        return $default(
            _that.methods,
            _that.selectedMethod,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isSearching,
            _that.errorMessage,
            _that.successMessage,
            _that.count,
            _that.codeExists);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PaymentMethodsState implements PaymentMethodsState {
  const _PaymentMethodsState(
      {final List<PaymentMethod> methods = const [],
      this.selectedMethod,
      this.isLoading = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.isSearching = false,
      this.errorMessage,
      this.successMessage,
      this.count = 0,
      this.codeExists})
      : _methods = methods;

  final List<PaymentMethod> _methods;
  @override
  @JsonKey()
  List<PaymentMethod> get methods {
    if (_methods is EqualUnmodifiableListView) return _methods;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_methods);
  }

  @override
  final PaymentMethod? selectedMethod;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSaving;
  @override
  @JsonKey()
  final bool isDeleting;
  @override
  @JsonKey()
  final bool isSearching;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;
  @override
  @JsonKey()
  final int count;
  @override
  final bool? codeExists;

  /// Create a copy of PaymentMethodsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PaymentMethodsStateCopyWith<_PaymentMethodsState> get copyWith =>
      __$PaymentMethodsStateCopyWithImpl<_PaymentMethodsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PaymentMethodsState &&
            const DeepCollectionEquality().equals(other._methods, _methods) &&
            (identical(other.selectedMethod, selectedMethod) ||
                other.selectedMethod == selectedMethod) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isSearching, isSearching) ||
                other.isSearching == isSearching) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.codeExists, codeExists) ||
                other.codeExists == codeExists));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_methods),
      selectedMethod,
      isLoading,
      isSaving,
      isDeleting,
      isSearching,
      errorMessage,
      successMessage,
      count,
      codeExists);

  @override
  String toString() {
    return 'PaymentMethodsState(methods: $methods, selectedMethod: $selectedMethod, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isSearching: $isSearching, errorMessage: $errorMessage, successMessage: $successMessage, count: $count, codeExists: $codeExists)';
  }
}

/// @nodoc
abstract mixin class _$PaymentMethodsStateCopyWith<$Res>
    implements $PaymentMethodsStateCopyWith<$Res> {
  factory _$PaymentMethodsStateCopyWith(_PaymentMethodsState value,
          $Res Function(_PaymentMethodsState) _then) =
      __$PaymentMethodsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<PaymentMethod> methods,
      PaymentMethod? selectedMethod,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isSearching,
      String? errorMessage,
      String? successMessage,
      int count,
      bool? codeExists});

  @override
  $PaymentMethodCopyWith<$Res>? get selectedMethod;
}

/// @nodoc
class __$PaymentMethodsStateCopyWithImpl<$Res>
    implements _$PaymentMethodsStateCopyWith<$Res> {
  __$PaymentMethodsStateCopyWithImpl(this._self, this._then);

  final _PaymentMethodsState _self;
  final $Res Function(_PaymentMethodsState) _then;

  /// Create a copy of PaymentMethodsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? methods = null,
    Object? selectedMethod = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isSearching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? count = null,
    Object? codeExists = freezed,
  }) {
    return _then(_PaymentMethodsState(
      methods: null == methods
          ? _self._methods
          : methods // ignore: cast_nullable_to_non_nullable
              as List<PaymentMethod>,
      selectedMethod: freezed == selectedMethod
          ? _self.selectedMethod
          : selectedMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleting: null == isDeleting
          ? _self.isDeleting
          : isDeleting // ignore: cast_nullable_to_non_nullable
              as bool,
      isSearching: null == isSearching
          ? _self.isSearching
          : isSearching // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      codeExists: freezed == codeExists
          ? _self.codeExists
          : codeExists // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }

  /// Create a copy of PaymentMethodsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentMethodCopyWith<$Res>? get selectedMethod {
    if (_self.selectedMethod == null) {
      return null;
    }

    return $PaymentMethodCopyWith<$Res>(_self.selectedMethod!, (value) {
      return _then(_self.copyWith(selectedMethod: value));
    });
  }
}

// dart format on
