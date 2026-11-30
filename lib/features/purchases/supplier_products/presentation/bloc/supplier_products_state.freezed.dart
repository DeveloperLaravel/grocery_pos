// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supplier_products_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SupplierProductsState {
  SupplierProductsStatus get status;
  List<SupplierProduct> get products;
  SupplierProduct? get selectedProduct; // Loading states
  bool get isLoading;
  bool get isSaving;
  bool get isDeleting;
  bool get isArchiving;
  bool get isUpdatingHistory; // Stream
  bool get isWatching; // Messages
  String? get errorMessage;
  String? get successMessage; // Search
  String get searchQuery;

  /// Create a copy of SupplierProductsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SupplierProductsStateCopyWith<SupplierProductsState> get copyWith =>
      _$SupplierProductsStateCopyWithImpl<SupplierProductsState>(
          this as SupplierProductsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SupplierProductsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.products, products) &&
            (identical(other.selectedProduct, selectedProduct) ||
                other.selectedProduct == selectedProduct) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isArchiving, isArchiving) ||
                other.isArchiving == isArchiving) &&
            (identical(other.isUpdatingHistory, isUpdatingHistory) ||
                other.isUpdatingHistory == isUpdatingHistory) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(products),
      selectedProduct,
      isLoading,
      isSaving,
      isDeleting,
      isArchiving,
      isUpdatingHistory,
      isWatching,
      errorMessage,
      successMessage,
      searchQuery);

  @override
  String toString() {
    return 'SupplierProductsState(status: $status, products: $products, selectedProduct: $selectedProduct, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isArchiving: $isArchiving, isUpdatingHistory: $isUpdatingHistory, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage, searchQuery: $searchQuery)';
  }
}

/// @nodoc
abstract mixin class $SupplierProductsStateCopyWith<$Res> {
  factory $SupplierProductsStateCopyWith(SupplierProductsState value,
          $Res Function(SupplierProductsState) _then) =
      _$SupplierProductsStateCopyWithImpl;
  @useResult
  $Res call(
      {SupplierProductsStatus status,
      List<SupplierProduct> products,
      SupplierProduct? selectedProduct,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isArchiving,
      bool isUpdatingHistory,
      bool isWatching,
      String? errorMessage,
      String? successMessage,
      String searchQuery});

  $SupplierProductCopyWith<$Res>? get selectedProduct;
}

/// @nodoc
class _$SupplierProductsStateCopyWithImpl<$Res>
    implements $SupplierProductsStateCopyWith<$Res> {
  _$SupplierProductsStateCopyWithImpl(this._self, this._then);

  final SupplierProductsState _self;
  final $Res Function(SupplierProductsState) _then;

  /// Create a copy of SupplierProductsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? products = null,
    Object? selectedProduct = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isArchiving = null,
    Object? isUpdatingHistory = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? searchQuery = null,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as SupplierProductsStatus,
      products: null == products
          ? _self.products
          : products // ignore: cast_nullable_to_non_nullable
              as List<SupplierProduct>,
      selectedProduct: freezed == selectedProduct
          ? _self.selectedProduct
          : selectedProduct // ignore: cast_nullable_to_non_nullable
              as SupplierProduct?,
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
      isArchiving: null == isArchiving
          ? _self.isArchiving
          : isArchiving // ignore: cast_nullable_to_non_nullable
              as bool,
      isUpdatingHistory: null == isUpdatingHistory
          ? _self.isUpdatingHistory
          : isUpdatingHistory // ignore: cast_nullable_to_non_nullable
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
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of SupplierProductsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SupplierProductCopyWith<$Res>? get selectedProduct {
    if (_self.selectedProduct == null) {
      return null;
    }

    return $SupplierProductCopyWith<$Res>(_self.selectedProduct!, (value) {
      return _then(_self.copyWith(selectedProduct: value));
    });
  }
}

/// Adds pattern-matching-related methods to [SupplierProductsState].
extension SupplierProductsStatePatterns on SupplierProductsState {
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
    TResult Function(_SupplierProductsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SupplierProductsState() when $default != null:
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
    TResult Function(_SupplierProductsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SupplierProductsState():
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
    TResult? Function(_SupplierProductsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SupplierProductsState() when $default != null:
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
            SupplierProductsStatus status,
            List<SupplierProduct> products,
            SupplierProduct? selectedProduct,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isArchiving,
            bool isUpdatingHistory,
            bool isWatching,
            String? errorMessage,
            String? successMessage,
            String searchQuery)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SupplierProductsState() when $default != null:
        return $default(
            _that.status,
            _that.products,
            _that.selectedProduct,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isArchiving,
            _that.isUpdatingHistory,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage,
            _that.searchQuery);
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
            SupplierProductsStatus status,
            List<SupplierProduct> products,
            SupplierProduct? selectedProduct,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isArchiving,
            bool isUpdatingHistory,
            bool isWatching,
            String? errorMessage,
            String? successMessage,
            String searchQuery)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SupplierProductsState():
        return $default(
            _that.status,
            _that.products,
            _that.selectedProduct,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isArchiving,
            _that.isUpdatingHistory,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage,
            _that.searchQuery);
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
            SupplierProductsStatus status,
            List<SupplierProduct> products,
            SupplierProduct? selectedProduct,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isArchiving,
            bool isUpdatingHistory,
            bool isWatching,
            String? errorMessage,
            String? successMessage,
            String searchQuery)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SupplierProductsState() when $default != null:
        return $default(
            _that.status,
            _that.products,
            _that.selectedProduct,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isArchiving,
            _that.isUpdatingHistory,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage,
            _that.searchQuery);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SupplierProductsState implements SupplierProductsState {
  const _SupplierProductsState(
      {this.status = SupplierProductsStatus.initial,
      final List<SupplierProduct> products = const <SupplierProduct>[],
      this.selectedProduct,
      this.isLoading = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.isArchiving = false,
      this.isUpdatingHistory = false,
      this.isWatching = false,
      this.errorMessage,
      this.successMessage,
      this.searchQuery = ''})
      : _products = products;

  @override
  @JsonKey()
  final SupplierProductsStatus status;
  final List<SupplierProduct> _products;
  @override
  @JsonKey()
  List<SupplierProduct> get products {
    if (_products is EqualUnmodifiableListView) return _products;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_products);
  }

  @override
  final SupplierProduct? selectedProduct;
// Loading states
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
  final bool isArchiving;
  @override
  @JsonKey()
  final bool isUpdatingHistory;
// Stream
  @override
  @JsonKey()
  final bool isWatching;
// Messages
  @override
  final String? errorMessage;
  @override
  final String? successMessage;
// Search
  @override
  @JsonKey()
  final String searchQuery;

  /// Create a copy of SupplierProductsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SupplierProductsStateCopyWith<_SupplierProductsState> get copyWith =>
      __$SupplierProductsStateCopyWithImpl<_SupplierProductsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SupplierProductsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._products, _products) &&
            (identical(other.selectedProduct, selectedProduct) ||
                other.selectedProduct == selectedProduct) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isArchiving, isArchiving) ||
                other.isArchiving == isArchiving) &&
            (identical(other.isUpdatingHistory, isUpdatingHistory) ||
                other.isUpdatingHistory == isUpdatingHistory) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(_products),
      selectedProduct,
      isLoading,
      isSaving,
      isDeleting,
      isArchiving,
      isUpdatingHistory,
      isWatching,
      errorMessage,
      successMessage,
      searchQuery);

  @override
  String toString() {
    return 'SupplierProductsState(status: $status, products: $products, selectedProduct: $selectedProduct, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isArchiving: $isArchiving, isUpdatingHistory: $isUpdatingHistory, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage, searchQuery: $searchQuery)';
  }
}

/// @nodoc
abstract mixin class _$SupplierProductsStateCopyWith<$Res>
    implements $SupplierProductsStateCopyWith<$Res> {
  factory _$SupplierProductsStateCopyWith(_SupplierProductsState value,
          $Res Function(_SupplierProductsState) _then) =
      __$SupplierProductsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {SupplierProductsStatus status,
      List<SupplierProduct> products,
      SupplierProduct? selectedProduct,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isArchiving,
      bool isUpdatingHistory,
      bool isWatching,
      String? errorMessage,
      String? successMessage,
      String searchQuery});

  @override
  $SupplierProductCopyWith<$Res>? get selectedProduct;
}

/// @nodoc
class __$SupplierProductsStateCopyWithImpl<$Res>
    implements _$SupplierProductsStateCopyWith<$Res> {
  __$SupplierProductsStateCopyWithImpl(this._self, this._then);

  final _SupplierProductsState _self;
  final $Res Function(_SupplierProductsState) _then;

  /// Create a copy of SupplierProductsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? products = null,
    Object? selectedProduct = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isArchiving = null,
    Object? isUpdatingHistory = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? searchQuery = null,
  }) {
    return _then(_SupplierProductsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as SupplierProductsStatus,
      products: null == products
          ? _self._products
          : products // ignore: cast_nullable_to_non_nullable
              as List<SupplierProduct>,
      selectedProduct: freezed == selectedProduct
          ? _self.selectedProduct
          : selectedProduct // ignore: cast_nullable_to_non_nullable
              as SupplierProduct?,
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
      isArchiving: null == isArchiving
          ? _self.isArchiving
          : isArchiving // ignore: cast_nullable_to_non_nullable
              as bool,
      isUpdatingHistory: null == isUpdatingHistory
          ? _self.isUpdatingHistory
          : isUpdatingHistory // ignore: cast_nullable_to_non_nullable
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
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of SupplierProductsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SupplierProductCopyWith<$Res>? get selectedProduct {
    if (_self.selectedProduct == null) {
      return null;
    }

    return $SupplierProductCopyWith<$Res>(_self.selectedProduct!, (value) {
      return _then(_self.copyWith(selectedProduct: value));
    });
  }
}

// dart format on
