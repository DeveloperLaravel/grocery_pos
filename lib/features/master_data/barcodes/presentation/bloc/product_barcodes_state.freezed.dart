// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_barcodes_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductBarcodesState {
  bool get isLoading;
  bool get isSaving;
  bool get isDeleting;
  bool get isSearching;
  List<ProductBarcode> get barcodes;
  ProductBarcode? get selectedBarcode;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of ProductBarcodesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductBarcodesStateCopyWith<ProductBarcodesState> get copyWith =>
      _$ProductBarcodesStateCopyWithImpl<ProductBarcodesState>(
          this as ProductBarcodesState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductBarcodesState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isSearching, isSearching) ||
                other.isSearching == isSearching) &&
            const DeepCollectionEquality().equals(other.barcodes, barcodes) &&
            (identical(other.selectedBarcode, selectedBarcode) ||
                other.selectedBarcode == selectedBarcode) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isSaving,
      isDeleting,
      isSearching,
      const DeepCollectionEquality().hash(barcodes),
      selectedBarcode,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'ProductBarcodesState(isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isSearching: $isSearching, barcodes: $barcodes, selectedBarcode: $selectedBarcode, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $ProductBarcodesStateCopyWith<$Res> {
  factory $ProductBarcodesStateCopyWith(ProductBarcodesState value,
          $Res Function(ProductBarcodesState) _then) =
      _$ProductBarcodesStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isSearching,
      List<ProductBarcode> barcodes,
      ProductBarcode? selectedBarcode,
      String? errorMessage,
      String? successMessage});
}

/// @nodoc
class _$ProductBarcodesStateCopyWithImpl<$Res>
    implements $ProductBarcodesStateCopyWith<$Res> {
  _$ProductBarcodesStateCopyWithImpl(this._self, this._then);

  final ProductBarcodesState _self;
  final $Res Function(ProductBarcodesState) _then;

  /// Create a copy of ProductBarcodesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isSearching = null,
    Object? barcodes = null,
    Object? selectedBarcode = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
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
      barcodes: null == barcodes
          ? _self.barcodes
          : barcodes // ignore: cast_nullable_to_non_nullable
              as List<ProductBarcode>,
      selectedBarcode: freezed == selectedBarcode
          ? _self.selectedBarcode
          : selectedBarcode // ignore: cast_nullable_to_non_nullable
              as ProductBarcode?,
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

/// Adds pattern-matching-related methods to [ProductBarcodesState].
extension ProductBarcodesStatePatterns on ProductBarcodesState {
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
    TResult Function(_ProductBarcodesState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductBarcodesState() when $default != null:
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
    TResult Function(_ProductBarcodesState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductBarcodesState():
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
    TResult? Function(_ProductBarcodesState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductBarcodesState() when $default != null:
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
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isSearching,
            List<ProductBarcode> barcodes,
            ProductBarcode? selectedBarcode,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductBarcodesState() when $default != null:
        return $default(
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isSearching,
            _that.barcodes,
            _that.selectedBarcode,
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
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isSearching,
            List<ProductBarcode> barcodes,
            ProductBarcode? selectedBarcode,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductBarcodesState():
        return $default(
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isSearching,
            _that.barcodes,
            _that.selectedBarcode,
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
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isSearching,
            List<ProductBarcode> barcodes,
            ProductBarcode? selectedBarcode,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductBarcodesState() when $default != null:
        return $default(
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isSearching,
            _that.barcodes,
            _that.selectedBarcode,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProductBarcodesState implements ProductBarcodesState {
  const _ProductBarcodesState(
      {this.isLoading = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.isSearching = false,
      final List<ProductBarcode> barcodes = const [],
      this.selectedBarcode,
      this.errorMessage,
      this.successMessage})
      : _barcodes = barcodes;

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
  final List<ProductBarcode> _barcodes;
  @override
  @JsonKey()
  List<ProductBarcode> get barcodes {
    if (_barcodes is EqualUnmodifiableListView) return _barcodes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_barcodes);
  }

  @override
  final ProductBarcode? selectedBarcode;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of ProductBarcodesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProductBarcodesStateCopyWith<_ProductBarcodesState> get copyWith =>
      __$ProductBarcodesStateCopyWithImpl<_ProductBarcodesState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProductBarcodesState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isSearching, isSearching) ||
                other.isSearching == isSearching) &&
            const DeepCollectionEquality().equals(other._barcodes, _barcodes) &&
            (identical(other.selectedBarcode, selectedBarcode) ||
                other.selectedBarcode == selectedBarcode) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isSaving,
      isDeleting,
      isSearching,
      const DeepCollectionEquality().hash(_barcodes),
      selectedBarcode,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'ProductBarcodesState(isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isSearching: $isSearching, barcodes: $barcodes, selectedBarcode: $selectedBarcode, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$ProductBarcodesStateCopyWith<$Res>
    implements $ProductBarcodesStateCopyWith<$Res> {
  factory _$ProductBarcodesStateCopyWith(_ProductBarcodesState value,
          $Res Function(_ProductBarcodesState) _then) =
      __$ProductBarcodesStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isSearching,
      List<ProductBarcode> barcodes,
      ProductBarcode? selectedBarcode,
      String? errorMessage,
      String? successMessage});
}

/// @nodoc
class __$ProductBarcodesStateCopyWithImpl<$Res>
    implements _$ProductBarcodesStateCopyWith<$Res> {
  __$ProductBarcodesStateCopyWithImpl(this._self, this._then);

  final _ProductBarcodesState _self;
  final $Res Function(_ProductBarcodesState) _then;

  /// Create a copy of ProductBarcodesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isSearching = null,
    Object? barcodes = null,
    Object? selectedBarcode = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_ProductBarcodesState(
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
      barcodes: null == barcodes
          ? _self._barcodes
          : barcodes // ignore: cast_nullable_to_non_nullable
              as List<ProductBarcode>,
      selectedBarcode: freezed == selectedBarcode
          ? _self.selectedBarcode
          : selectedBarcode // ignore: cast_nullable_to_non_nullable
              as ProductBarcode?,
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
