// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sale_taxes_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SaleTaxesState {
  List<SaleTax> get taxes;
  List<SaleTax> get productTaxes;
  SaleTax? get selectedTax;
  double get totalTax;
  bool get isLoading;
  bool get isSaving;
  bool get isWatching;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of SaleTaxesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SaleTaxesStateCopyWith<SaleTaxesState> get copyWith =>
      _$SaleTaxesStateCopyWithImpl<SaleTaxesState>(
          this as SaleTaxesState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SaleTaxesState &&
            const DeepCollectionEquality().equals(other.taxes, taxes) &&
            const DeepCollectionEquality()
                .equals(other.productTaxes, productTaxes) &&
            (identical(other.selectedTax, selectedTax) ||
                other.selectedTax == selectedTax) &&
            (identical(other.totalTax, totalTax) ||
                other.totalTax == totalTax) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(taxes),
      const DeepCollectionEquality().hash(productTaxes),
      selectedTax,
      totalTax,
      isLoading,
      isSaving,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'SaleTaxesState(taxes: $taxes, productTaxes: $productTaxes, selectedTax: $selectedTax, totalTax: $totalTax, isLoading: $isLoading, isSaving: $isSaving, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $SaleTaxesStateCopyWith<$Res> {
  factory $SaleTaxesStateCopyWith(
          SaleTaxesState value, $Res Function(SaleTaxesState) _then) =
      _$SaleTaxesStateCopyWithImpl;
  @useResult
  $Res call(
      {List<SaleTax> taxes,
      List<SaleTax> productTaxes,
      SaleTax? selectedTax,
      double totalTax,
      bool isLoading,
      bool isSaving,
      bool isWatching,
      String? errorMessage,
      String? successMessage});

  $SaleTaxCopyWith<$Res>? get selectedTax;
}

/// @nodoc
class _$SaleTaxesStateCopyWithImpl<$Res>
    implements $SaleTaxesStateCopyWith<$Res> {
  _$SaleTaxesStateCopyWithImpl(this._self, this._then);

  final SaleTaxesState _self;
  final $Res Function(SaleTaxesState) _then;

  /// Create a copy of SaleTaxesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? taxes = null,
    Object? productTaxes = null,
    Object? selectedTax = freezed,
    Object? totalTax = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      taxes: null == taxes
          ? _self.taxes
          : taxes // ignore: cast_nullable_to_non_nullable
              as List<SaleTax>,
      productTaxes: null == productTaxes
          ? _self.productTaxes
          : productTaxes // ignore: cast_nullable_to_non_nullable
              as List<SaleTax>,
      selectedTax: freezed == selectedTax
          ? _self.selectedTax
          : selectedTax // ignore: cast_nullable_to_non_nullable
              as SaleTax?,
      totalTax: null == totalTax
          ? _self.totalTax
          : totalTax // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of SaleTaxesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SaleTaxCopyWith<$Res>? get selectedTax {
    if (_self.selectedTax == null) {
      return null;
    }

    return $SaleTaxCopyWith<$Res>(_self.selectedTax!, (value) {
      return _then(_self.copyWith(selectedTax: value));
    });
  }
}

/// Adds pattern-matching-related methods to [SaleTaxesState].
extension SaleTaxesStatePatterns on SaleTaxesState {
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
    TResult Function(_SaleTaxesState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SaleTaxesState() when $default != null:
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
    TResult Function(_SaleTaxesState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SaleTaxesState():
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
    TResult? Function(_SaleTaxesState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SaleTaxesState() when $default != null:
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
            List<SaleTax> taxes,
            List<SaleTax> productTaxes,
            SaleTax? selectedTax,
            double totalTax,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SaleTaxesState() when $default != null:
        return $default(
            _that.taxes,
            _that.productTaxes,
            _that.selectedTax,
            _that.totalTax,
            _that.isLoading,
            _that.isSaving,
            _that.isWatching,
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
            List<SaleTax> taxes,
            List<SaleTax> productTaxes,
            SaleTax? selectedTax,
            double totalTax,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SaleTaxesState():
        return $default(
            _that.taxes,
            _that.productTaxes,
            _that.selectedTax,
            _that.totalTax,
            _that.isLoading,
            _that.isSaving,
            _that.isWatching,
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
            List<SaleTax> taxes,
            List<SaleTax> productTaxes,
            SaleTax? selectedTax,
            double totalTax,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SaleTaxesState() when $default != null:
        return $default(
            _that.taxes,
            _that.productTaxes,
            _that.selectedTax,
            _that.totalTax,
            _that.isLoading,
            _that.isSaving,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SaleTaxesState implements SaleTaxesState {
  const _SaleTaxesState(
      {final List<SaleTax> taxes = const [],
      final List<SaleTax> productTaxes = const [],
      this.selectedTax,
      this.totalTax = 0.0,
      this.isLoading = false,
      this.isSaving = false,
      this.isWatching = false,
      this.errorMessage,
      this.successMessage})
      : _taxes = taxes,
        _productTaxes = productTaxes;

  final List<SaleTax> _taxes;
  @override
  @JsonKey()
  List<SaleTax> get taxes {
    if (_taxes is EqualUnmodifiableListView) return _taxes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_taxes);
  }

  final List<SaleTax> _productTaxes;
  @override
  @JsonKey()
  List<SaleTax> get productTaxes {
    if (_productTaxes is EqualUnmodifiableListView) return _productTaxes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_productTaxes);
  }

  @override
  final SaleTax? selectedTax;
  @override
  @JsonKey()
  final double totalTax;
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
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of SaleTaxesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SaleTaxesStateCopyWith<_SaleTaxesState> get copyWith =>
      __$SaleTaxesStateCopyWithImpl<_SaleTaxesState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SaleTaxesState &&
            const DeepCollectionEquality().equals(other._taxes, _taxes) &&
            const DeepCollectionEquality()
                .equals(other._productTaxes, _productTaxes) &&
            (identical(other.selectedTax, selectedTax) ||
                other.selectedTax == selectedTax) &&
            (identical(other.totalTax, totalTax) ||
                other.totalTax == totalTax) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_taxes),
      const DeepCollectionEquality().hash(_productTaxes),
      selectedTax,
      totalTax,
      isLoading,
      isSaving,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'SaleTaxesState(taxes: $taxes, productTaxes: $productTaxes, selectedTax: $selectedTax, totalTax: $totalTax, isLoading: $isLoading, isSaving: $isSaving, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$SaleTaxesStateCopyWith<$Res>
    implements $SaleTaxesStateCopyWith<$Res> {
  factory _$SaleTaxesStateCopyWith(
          _SaleTaxesState value, $Res Function(_SaleTaxesState) _then) =
      __$SaleTaxesStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<SaleTax> taxes,
      List<SaleTax> productTaxes,
      SaleTax? selectedTax,
      double totalTax,
      bool isLoading,
      bool isSaving,
      bool isWatching,
      String? errorMessage,
      String? successMessage});

  @override
  $SaleTaxCopyWith<$Res>? get selectedTax;
}

/// @nodoc
class __$SaleTaxesStateCopyWithImpl<$Res>
    implements _$SaleTaxesStateCopyWith<$Res> {
  __$SaleTaxesStateCopyWithImpl(this._self, this._then);

  final _SaleTaxesState _self;
  final $Res Function(_SaleTaxesState) _then;

  /// Create a copy of SaleTaxesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? taxes = null,
    Object? productTaxes = null,
    Object? selectedTax = freezed,
    Object? totalTax = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_SaleTaxesState(
      taxes: null == taxes
          ? _self._taxes
          : taxes // ignore: cast_nullable_to_non_nullable
              as List<SaleTax>,
      productTaxes: null == productTaxes
          ? _self._productTaxes
          : productTaxes // ignore: cast_nullable_to_non_nullable
              as List<SaleTax>,
      selectedTax: freezed == selectedTax
          ? _self.selectedTax
          : selectedTax // ignore: cast_nullable_to_non_nullable
              as SaleTax?,
      totalTax: null == totalTax
          ? _self.totalTax
          : totalTax // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of SaleTaxesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SaleTaxCopyWith<$Res>? get selectedTax {
    if (_self.selectedTax == null) {
      return null;
    }

    return $SaleTaxCopyWith<$Res>(_self.selectedTax!, (value) {
      return _then(_self.copyWith(selectedTax: value));
    });
  }
}

// dart format on
