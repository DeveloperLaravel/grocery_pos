// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'brand_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BrandState {
// البيانات
  List<Brand> get brands; // نتائج البحث
  List<Brand> get filteredBrands; // العلامة التجارية المحددة
  Brand? get selectedBrand; // نص البحث
  String get searchQuery; // حالات التحميل
  bool get isLoading;
  bool get isSaving;
  bool get isDeleting; // الرسائل
  String? get errorMessage;
  String? get successMessage; // حالة مراقبة البيانات
  bool get isWatching;

  /// Create a copy of BrandState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BrandStateCopyWith<BrandState> get copyWith =>
      _$BrandStateCopyWithImpl<BrandState>(this as BrandState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BrandState &&
            const DeepCollectionEquality().equals(other.brands, brands) &&
            const DeepCollectionEquality()
                .equals(other.filteredBrands, filteredBrands) &&
            (identical(other.selectedBrand, selectedBrand) ||
                other.selectedBrand == selectedBrand) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(brands),
      const DeepCollectionEquality().hash(filteredBrands),
      selectedBrand,
      searchQuery,
      isLoading,
      isSaving,
      isDeleting,
      errorMessage,
      successMessage,
      isWatching);

  @override
  String toString() {
    return 'BrandState(brands: $brands, filteredBrands: $filteredBrands, selectedBrand: $selectedBrand, searchQuery: $searchQuery, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, errorMessage: $errorMessage, successMessage: $successMessage, isWatching: $isWatching)';
  }
}

/// @nodoc
abstract mixin class $BrandStateCopyWith<$Res> {
  factory $BrandStateCopyWith(
          BrandState value, $Res Function(BrandState) _then) =
      _$BrandStateCopyWithImpl;
  @useResult
  $Res call(
      {List<Brand> brands,
      List<Brand> filteredBrands,
      Brand? selectedBrand,
      String searchQuery,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      String? errorMessage,
      String? successMessage,
      bool isWatching});
}

/// @nodoc
class _$BrandStateCopyWithImpl<$Res> implements $BrandStateCopyWith<$Res> {
  _$BrandStateCopyWithImpl(this._self, this._then);

  final BrandState _self;
  final $Res Function(BrandState) _then;

  /// Create a copy of BrandState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? brands = null,
    Object? filteredBrands = null,
    Object? selectedBrand = freezed,
    Object? searchQuery = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? isWatching = null,
  }) {
    return _then(_self.copyWith(
      brands: null == brands
          ? _self.brands
          : brands // ignore: cast_nullable_to_non_nullable
              as List<Brand>,
      filteredBrands: null == filteredBrands
          ? _self.filteredBrands
          : filteredBrands // ignore: cast_nullable_to_non_nullable
              as List<Brand>,
      selectedBrand: freezed == selectedBrand
          ? _self.selectedBrand
          : selectedBrand // ignore: cast_nullable_to_non_nullable
              as Brand?,
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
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
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [BrandState].
extension BrandStatePatterns on BrandState {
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
    TResult Function(_BrandState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BrandState() when $default != null:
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
    TResult Function(_BrandState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BrandState():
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
    TResult? Function(_BrandState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BrandState() when $default != null:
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
            List<Brand> brands,
            List<Brand> filteredBrands,
            Brand? selectedBrand,
            String searchQuery,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            String? errorMessage,
            String? successMessage,
            bool isWatching)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BrandState() when $default != null:
        return $default(
            _that.brands,
            _that.filteredBrands,
            _that.selectedBrand,
            _that.searchQuery,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.errorMessage,
            _that.successMessage,
            _that.isWatching);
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
            List<Brand> brands,
            List<Brand> filteredBrands,
            Brand? selectedBrand,
            String searchQuery,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            String? errorMessage,
            String? successMessage,
            bool isWatching)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BrandState():
        return $default(
            _that.brands,
            _that.filteredBrands,
            _that.selectedBrand,
            _that.searchQuery,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.errorMessage,
            _that.successMessage,
            _that.isWatching);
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
            List<Brand> brands,
            List<Brand> filteredBrands,
            Brand? selectedBrand,
            String searchQuery,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            String? errorMessage,
            String? successMessage,
            bool isWatching)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BrandState() when $default != null:
        return $default(
            _that.brands,
            _that.filteredBrands,
            _that.selectedBrand,
            _that.searchQuery,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.errorMessage,
            _that.successMessage,
            _that.isWatching);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BrandState implements BrandState {
  const _BrandState(
      {final List<Brand> brands = const [],
      final List<Brand> filteredBrands = const [],
      this.selectedBrand,
      this.searchQuery = '',
      this.isLoading = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.errorMessage,
      this.successMessage,
      this.isWatching = false})
      : _brands = brands,
        _filteredBrands = filteredBrands;

// البيانات
  final List<Brand> _brands;
// البيانات
  @override
  @JsonKey()
  List<Brand> get brands {
    if (_brands is EqualUnmodifiableListView) return _brands;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_brands);
  }

// نتائج البحث
  final List<Brand> _filteredBrands;
// نتائج البحث
  @override
  @JsonKey()
  List<Brand> get filteredBrands {
    if (_filteredBrands is EqualUnmodifiableListView) return _filteredBrands;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filteredBrands);
  }

// العلامة التجارية المحددة
  @override
  final Brand? selectedBrand;
// نص البحث
  @override
  @JsonKey()
  final String searchQuery;
// حالات التحميل
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSaving;
  @override
  @JsonKey()
  final bool isDeleting;
// الرسائل
  @override
  final String? errorMessage;
  @override
  final String? successMessage;
// حالة مراقبة البيانات
  @override
  @JsonKey()
  final bool isWatching;

  /// Create a copy of BrandState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BrandStateCopyWith<_BrandState> get copyWith =>
      __$BrandStateCopyWithImpl<_BrandState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BrandState &&
            const DeepCollectionEquality().equals(other._brands, _brands) &&
            const DeepCollectionEquality()
                .equals(other._filteredBrands, _filteredBrands) &&
            (identical(other.selectedBrand, selectedBrand) ||
                other.selectedBrand == selectedBrand) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_brands),
      const DeepCollectionEquality().hash(_filteredBrands),
      selectedBrand,
      searchQuery,
      isLoading,
      isSaving,
      isDeleting,
      errorMessage,
      successMessage,
      isWatching);

  @override
  String toString() {
    return 'BrandState(brands: $brands, filteredBrands: $filteredBrands, selectedBrand: $selectedBrand, searchQuery: $searchQuery, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, errorMessage: $errorMessage, successMessage: $successMessage, isWatching: $isWatching)';
  }
}

/// @nodoc
abstract mixin class _$BrandStateCopyWith<$Res>
    implements $BrandStateCopyWith<$Res> {
  factory _$BrandStateCopyWith(
          _BrandState value, $Res Function(_BrandState) _then) =
      __$BrandStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<Brand> brands,
      List<Brand> filteredBrands,
      Brand? selectedBrand,
      String searchQuery,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      String? errorMessage,
      String? successMessage,
      bool isWatching});
}

/// @nodoc
class __$BrandStateCopyWithImpl<$Res> implements _$BrandStateCopyWith<$Res> {
  __$BrandStateCopyWithImpl(this._self, this._then);

  final _BrandState _self;
  final $Res Function(_BrandState) _then;

  /// Create a copy of BrandState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? brands = null,
    Object? filteredBrands = null,
    Object? selectedBrand = freezed,
    Object? searchQuery = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? isWatching = null,
  }) {
    return _then(_BrandState(
      brands: null == brands
          ? _self._brands
          : brands // ignore: cast_nullable_to_non_nullable
              as List<Brand>,
      filteredBrands: null == filteredBrands
          ? _self._filteredBrands
          : filteredBrands // ignore: cast_nullable_to_non_nullable
              as List<Brand>,
      selectedBrand: freezed == selectedBrand
          ? _self.selectedBrand
          : selectedBrand // ignore: cast_nullable_to_non_nullable
              as Brand?,
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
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
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      isWatching: null == isWatching
          ? _self.isWatching
          : isWatching // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
