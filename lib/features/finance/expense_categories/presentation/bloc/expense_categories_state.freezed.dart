// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_categories_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExpenseCategoriesState {
  List<ExpenseCategory> get categories;
  List<ExpenseCategory> get parents;
  List<ExpenseCategory> get children;
  ExpenseCategory? get selectedCategory;
  bool get isLoading;
  bool get isSaving;
  bool get isDeleting;
  String get searchQuery;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of ExpenseCategoriesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ExpenseCategoriesStateCopyWith<ExpenseCategoriesState> get copyWith =>
      _$ExpenseCategoriesStateCopyWithImpl<ExpenseCategoriesState>(
          this as ExpenseCategoriesState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ExpenseCategoriesState &&
            const DeepCollectionEquality()
                .equals(other.categories, categories) &&
            const DeepCollectionEquality().equals(other.parents, parents) &&
            const DeepCollectionEquality().equals(other.children, children) &&
            (identical(other.selectedCategory, selectedCategory) ||
                other.selectedCategory == selectedCategory) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(categories),
      const DeepCollectionEquality().hash(parents),
      const DeepCollectionEquality().hash(children),
      selectedCategory,
      isLoading,
      isSaving,
      isDeleting,
      searchQuery,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'ExpenseCategoriesState(categories: $categories, parents: $parents, children: $children, selectedCategory: $selectedCategory, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, searchQuery: $searchQuery, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $ExpenseCategoriesStateCopyWith<$Res> {
  factory $ExpenseCategoriesStateCopyWith(ExpenseCategoriesState value,
          $Res Function(ExpenseCategoriesState) _then) =
      _$ExpenseCategoriesStateCopyWithImpl;
  @useResult
  $Res call(
      {List<ExpenseCategory> categories,
      List<ExpenseCategory> parents,
      List<ExpenseCategory> children,
      ExpenseCategory? selectedCategory,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      String searchQuery,
      String? errorMessage,
      String? successMessage});

  $ExpenseCategoryCopyWith<$Res>? get selectedCategory;
}

/// @nodoc
class _$ExpenseCategoriesStateCopyWithImpl<$Res>
    implements $ExpenseCategoriesStateCopyWith<$Res> {
  _$ExpenseCategoriesStateCopyWithImpl(this._self, this._then);

  final ExpenseCategoriesState _self;
  final $Res Function(ExpenseCategoriesState) _then;

  /// Create a copy of ExpenseCategoriesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categories = null,
    Object? parents = null,
    Object? children = null,
    Object? selectedCategory = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? searchQuery = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      categories: null == categories
          ? _self.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<ExpenseCategory>,
      parents: null == parents
          ? _self.parents
          : parents // ignore: cast_nullable_to_non_nullable
              as List<ExpenseCategory>,
      children: null == children
          ? _self.children
          : children // ignore: cast_nullable_to_non_nullable
              as List<ExpenseCategory>,
      selectedCategory: freezed == selectedCategory
          ? _self.selectedCategory
          : selectedCategory // ignore: cast_nullable_to_non_nullable
              as ExpenseCategory?,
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
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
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

  /// Create a copy of ExpenseCategoriesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExpenseCategoryCopyWith<$Res>? get selectedCategory {
    if (_self.selectedCategory == null) {
      return null;
    }

    return $ExpenseCategoryCopyWith<$Res>(_self.selectedCategory!, (value) {
      return _then(_self.copyWith(selectedCategory: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ExpenseCategoriesState].
extension ExpenseCategoriesStatePatterns on ExpenseCategoriesState {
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
    TResult Function(_ExpenseCategoriesState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExpenseCategoriesState() when $default != null:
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
    TResult Function(_ExpenseCategoriesState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExpenseCategoriesState():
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
    TResult? Function(_ExpenseCategoriesState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExpenseCategoriesState() when $default != null:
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
            List<ExpenseCategory> categories,
            List<ExpenseCategory> parents,
            List<ExpenseCategory> children,
            ExpenseCategory? selectedCategory,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            String searchQuery,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExpenseCategoriesState() when $default != null:
        return $default(
            _that.categories,
            _that.parents,
            _that.children,
            _that.selectedCategory,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.searchQuery,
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
            List<ExpenseCategory> categories,
            List<ExpenseCategory> parents,
            List<ExpenseCategory> children,
            ExpenseCategory? selectedCategory,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            String searchQuery,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExpenseCategoriesState():
        return $default(
            _that.categories,
            _that.parents,
            _that.children,
            _that.selectedCategory,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.searchQuery,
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
            List<ExpenseCategory> categories,
            List<ExpenseCategory> parents,
            List<ExpenseCategory> children,
            ExpenseCategory? selectedCategory,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            String searchQuery,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExpenseCategoriesState() when $default != null:
        return $default(
            _that.categories,
            _that.parents,
            _that.children,
            _that.selectedCategory,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.searchQuery,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ExpenseCategoriesState implements ExpenseCategoriesState {
  const _ExpenseCategoriesState(
      {final List<ExpenseCategory> categories = const [],
      final List<ExpenseCategory> parents = const [],
      final List<ExpenseCategory> children = const [],
      this.selectedCategory,
      this.isLoading = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.searchQuery = '',
      this.errorMessage,
      this.successMessage})
      : _categories = categories,
        _parents = parents,
        _children = children;

  final List<ExpenseCategory> _categories;
  @override
  @JsonKey()
  List<ExpenseCategory> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  final List<ExpenseCategory> _parents;
  @override
  @JsonKey()
  List<ExpenseCategory> get parents {
    if (_parents is EqualUnmodifiableListView) return _parents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_parents);
  }

  final List<ExpenseCategory> _children;
  @override
  @JsonKey()
  List<ExpenseCategory> get children {
    if (_children is EqualUnmodifiableListView) return _children;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_children);
  }

  @override
  final ExpenseCategory? selectedCategory;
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
  final String searchQuery;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of ExpenseCategoriesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ExpenseCategoriesStateCopyWith<_ExpenseCategoriesState> get copyWith =>
      __$ExpenseCategoriesStateCopyWithImpl<_ExpenseCategoriesState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ExpenseCategoriesState &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            const DeepCollectionEquality().equals(other._parents, _parents) &&
            const DeepCollectionEquality().equals(other._children, _children) &&
            (identical(other.selectedCategory, selectedCategory) ||
                other.selectedCategory == selectedCategory) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_categories),
      const DeepCollectionEquality().hash(_parents),
      const DeepCollectionEquality().hash(_children),
      selectedCategory,
      isLoading,
      isSaving,
      isDeleting,
      searchQuery,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'ExpenseCategoriesState(categories: $categories, parents: $parents, children: $children, selectedCategory: $selectedCategory, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, searchQuery: $searchQuery, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$ExpenseCategoriesStateCopyWith<$Res>
    implements $ExpenseCategoriesStateCopyWith<$Res> {
  factory _$ExpenseCategoriesStateCopyWith(_ExpenseCategoriesState value,
          $Res Function(_ExpenseCategoriesState) _then) =
      __$ExpenseCategoriesStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<ExpenseCategory> categories,
      List<ExpenseCategory> parents,
      List<ExpenseCategory> children,
      ExpenseCategory? selectedCategory,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      String searchQuery,
      String? errorMessage,
      String? successMessage});

  @override
  $ExpenseCategoryCopyWith<$Res>? get selectedCategory;
}

/// @nodoc
class __$ExpenseCategoriesStateCopyWithImpl<$Res>
    implements _$ExpenseCategoriesStateCopyWith<$Res> {
  __$ExpenseCategoriesStateCopyWithImpl(this._self, this._then);

  final _ExpenseCategoriesState _self;
  final $Res Function(_ExpenseCategoriesState) _then;

  /// Create a copy of ExpenseCategoriesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? categories = null,
    Object? parents = null,
    Object? children = null,
    Object? selectedCategory = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? searchQuery = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_ExpenseCategoriesState(
      categories: null == categories
          ? _self._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<ExpenseCategory>,
      parents: null == parents
          ? _self._parents
          : parents // ignore: cast_nullable_to_non_nullable
              as List<ExpenseCategory>,
      children: null == children
          ? _self._children
          : children // ignore: cast_nullable_to_non_nullable
              as List<ExpenseCategory>,
      selectedCategory: freezed == selectedCategory
          ? _self.selectedCategory
          : selectedCategory // ignore: cast_nullable_to_non_nullable
              as ExpenseCategory?,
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
      searchQuery: null == searchQuery
          ? _self.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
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

  /// Create a copy of ExpenseCategoriesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExpenseCategoryCopyWith<$Res>? get selectedCategory {
    if (_self.selectedCategory == null) {
      return null;
    }

    return $ExpenseCategoryCopyWith<$Res>(_self.selectedCategory!, (value) {
      return _then(_self.copyWith(selectedCategory: value));
    });
  }
}

// dart format on
