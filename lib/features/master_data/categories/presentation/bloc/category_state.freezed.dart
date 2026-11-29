// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CategoryState {
  List<Category> get categories;
  List<Category> get filteredCategories;
  List<Category> get rootCategories;
  List<Category> get childCategories;
  Category? get selectedCategory;
  String get searchQuery;
  bool get isLoading;
  bool get isSaving;
  bool get isDeleting;
  bool get isWatching;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of CategoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoryStateCopyWith<CategoryState> get copyWith =>
      _$CategoryStateCopyWithImpl<CategoryState>(
          this as CategoryState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoryState &&
            const DeepCollectionEquality()
                .equals(other.categories, categories) &&
            const DeepCollectionEquality()
                .equals(other.filteredCategories, filteredCategories) &&
            const DeepCollectionEquality()
                .equals(other.rootCategories, rootCategories) &&
            const DeepCollectionEquality()
                .equals(other.childCategories, childCategories) &&
            (identical(other.selectedCategory, selectedCategory) ||
                other.selectedCategory == selectedCategory) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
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
      const DeepCollectionEquality().hash(categories),
      const DeepCollectionEquality().hash(filteredCategories),
      const DeepCollectionEquality().hash(rootCategories),
      const DeepCollectionEquality().hash(childCategories),
      selectedCategory,
      searchQuery,
      isLoading,
      isSaving,
      isDeleting,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'CategoryState(categories: $categories, filteredCategories: $filteredCategories, rootCategories: $rootCategories, childCategories: $childCategories, selectedCategory: $selectedCategory, searchQuery: $searchQuery, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $CategoryStateCopyWith<$Res> {
  factory $CategoryStateCopyWith(
          CategoryState value, $Res Function(CategoryState) _then) =
      _$CategoryStateCopyWithImpl;
  @useResult
  $Res call(
      {List<Category> categories,
      List<Category> filteredCategories,
      List<Category> rootCategories,
      List<Category> childCategories,
      Category? selectedCategory,
      String searchQuery,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isWatching,
      String? errorMessage,
      String? successMessage});
}

/// @nodoc
class _$CategoryStateCopyWithImpl<$Res>
    implements $CategoryStateCopyWith<$Res> {
  _$CategoryStateCopyWithImpl(this._self, this._then);

  final CategoryState _self;
  final $Res Function(CategoryState) _then;

  /// Create a copy of CategoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categories = null,
    Object? filteredCategories = null,
    Object? rootCategories = null,
    Object? childCategories = null,
    Object? selectedCategory = freezed,
    Object? searchQuery = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      categories: null == categories
          ? _self.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<Category>,
      filteredCategories: null == filteredCategories
          ? _self.filteredCategories
          : filteredCategories // ignore: cast_nullable_to_non_nullable
              as List<Category>,
      rootCategories: null == rootCategories
          ? _self.rootCategories
          : rootCategories // ignore: cast_nullable_to_non_nullable
              as List<Category>,
      childCategories: null == childCategories
          ? _self.childCategories
          : childCategories // ignore: cast_nullable_to_non_nullable
              as List<Category>,
      selectedCategory: freezed == selectedCategory
          ? _self.selectedCategory
          : selectedCategory // ignore: cast_nullable_to_non_nullable
              as Category?,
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
}

/// Adds pattern-matching-related methods to [CategoryState].
extension CategoryStatePatterns on CategoryState {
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
    TResult Function(_CategoryState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CategoryState() when $default != null:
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
    TResult Function(_CategoryState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryState():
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
    TResult? Function(_CategoryState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryState() when $default != null:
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
            List<Category> categories,
            List<Category> filteredCategories,
            List<Category> rootCategories,
            List<Category> childCategories,
            Category? selectedCategory,
            String searchQuery,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isWatching,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CategoryState() when $default != null:
        return $default(
            _that.categories,
            _that.filteredCategories,
            _that.rootCategories,
            _that.childCategories,
            _that.selectedCategory,
            _that.searchQuery,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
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
            List<Category> categories,
            List<Category> filteredCategories,
            List<Category> rootCategories,
            List<Category> childCategories,
            Category? selectedCategory,
            String searchQuery,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isWatching,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryState():
        return $default(
            _that.categories,
            _that.filteredCategories,
            _that.rootCategories,
            _that.childCategories,
            _that.selectedCategory,
            _that.searchQuery,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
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
            List<Category> categories,
            List<Category> filteredCategories,
            List<Category> rootCategories,
            List<Category> childCategories,
            Category? selectedCategory,
            String searchQuery,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isWatching,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryState() when $default != null:
        return $default(
            _that.categories,
            _that.filteredCategories,
            _that.rootCategories,
            _that.childCategories,
            _that.selectedCategory,
            _that.searchQuery,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CategoryState implements CategoryState {
  const _CategoryState(
      {final List<Category> categories = const [],
      final List<Category> filteredCategories = const [],
      final List<Category> rootCategories = const [],
      final List<Category> childCategories = const [],
      this.selectedCategory,
      this.searchQuery = '',
      this.isLoading = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.isWatching = false,
      this.errorMessage,
      this.successMessage})
      : _categories = categories,
        _filteredCategories = filteredCategories,
        _rootCategories = rootCategories,
        _childCategories = childCategories;

  final List<Category> _categories;
  @override
  @JsonKey()
  List<Category> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  final List<Category> _filteredCategories;
  @override
  @JsonKey()
  List<Category> get filteredCategories {
    if (_filteredCategories is EqualUnmodifiableListView)
      return _filteredCategories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filteredCategories);
  }

  final List<Category> _rootCategories;
  @override
  @JsonKey()
  List<Category> get rootCategories {
    if (_rootCategories is EqualUnmodifiableListView) return _rootCategories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rootCategories);
  }

  final List<Category> _childCategories;
  @override
  @JsonKey()
  List<Category> get childCategories {
    if (_childCategories is EqualUnmodifiableListView) return _childCategories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_childCategories);
  }

  @override
  final Category? selectedCategory;
  @override
  @JsonKey()
  final String searchQuery;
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
  final bool isWatching;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of CategoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CategoryStateCopyWith<_CategoryState> get copyWith =>
      __$CategoryStateCopyWithImpl<_CategoryState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CategoryState &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            const DeepCollectionEquality()
                .equals(other._filteredCategories, _filteredCategories) &&
            const DeepCollectionEquality()
                .equals(other._rootCategories, _rootCategories) &&
            const DeepCollectionEquality()
                .equals(other._childCategories, _childCategories) &&
            (identical(other.selectedCategory, selectedCategory) ||
                other.selectedCategory == selectedCategory) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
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
      const DeepCollectionEquality().hash(_categories),
      const DeepCollectionEquality().hash(_filteredCategories),
      const DeepCollectionEquality().hash(_rootCategories),
      const DeepCollectionEquality().hash(_childCategories),
      selectedCategory,
      searchQuery,
      isLoading,
      isSaving,
      isDeleting,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'CategoryState(categories: $categories, filteredCategories: $filteredCategories, rootCategories: $rootCategories, childCategories: $childCategories, selectedCategory: $selectedCategory, searchQuery: $searchQuery, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$CategoryStateCopyWith<$Res>
    implements $CategoryStateCopyWith<$Res> {
  factory _$CategoryStateCopyWith(
          _CategoryState value, $Res Function(_CategoryState) _then) =
      __$CategoryStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<Category> categories,
      List<Category> filteredCategories,
      List<Category> rootCategories,
      List<Category> childCategories,
      Category? selectedCategory,
      String searchQuery,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isWatching,
      String? errorMessage,
      String? successMessage});
}

/// @nodoc
class __$CategoryStateCopyWithImpl<$Res>
    implements _$CategoryStateCopyWith<$Res> {
  __$CategoryStateCopyWithImpl(this._self, this._then);

  final _CategoryState _self;
  final $Res Function(_CategoryState) _then;

  /// Create a copy of CategoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? categories = null,
    Object? filteredCategories = null,
    Object? rootCategories = null,
    Object? childCategories = null,
    Object? selectedCategory = freezed,
    Object? searchQuery = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_CategoryState(
      categories: null == categories
          ? _self._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<Category>,
      filteredCategories: null == filteredCategories
          ? _self._filteredCategories
          : filteredCategories // ignore: cast_nullable_to_non_nullable
              as List<Category>,
      rootCategories: null == rootCategories
          ? _self._rootCategories
          : rootCategories // ignore: cast_nullable_to_non_nullable
              as List<Category>,
      childCategories: null == childCategories
          ? _self._childCategories
          : childCategories // ignore: cast_nullable_to_non_nullable
              as List<Category>,
      selectedCategory: freezed == selectedCategory
          ? _self.selectedCategory
          : selectedCategory // ignore: cast_nullable_to_non_nullable
              as Category?,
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
}

// dart format on
