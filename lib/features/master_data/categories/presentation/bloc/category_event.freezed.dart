// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CategoryEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CategoryEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CategoryEvent()';
  }
}

/// @nodoc
class $CategoryEventCopyWith<$Res> {
  $CategoryEventCopyWith(CategoryEvent _, $Res Function(CategoryEvent) __);
}

/// Adds pattern-matching-related methods to [CategoryEvent].
extension CategoryEventPatterns on CategoryEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CategoryLoadRequested value)? loadRequested,
    TResult Function(CategoryWatchRequested value)? watchRequested,
    TResult Function(CategoryGetByIdRequested value)? getByIdRequested,
    TResult Function(CategoryGetRootRequested value)? getRootRequested,
    TResult Function(CategoryGetChildrenRequested value)? getChildrenRequested,
    TResult Function(CategoryCreateRequested value)? createRequested,
    TResult Function(CategoryUpdateRequested value)? updateRequested,
    TResult Function(CategoryDeleteRequested value)? deleteRequested,
    TResult Function(CategorySearchChanged value)? searchChanged,
    TResult Function(CategoryClearMessages value)? clearMessages,
    TResult Function(CategoryClearSelection value)? clearSelection,
    TResult Function(CategoryCategoriesUpdated value)? categoriesUpdated,
    TResult Function(CategoryWatchFailed value)? watchFailed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CategoryLoadRequested() when loadRequested != null:
        return loadRequested(_that);
      case CategoryWatchRequested() when watchRequested != null:
        return watchRequested(_that);
      case CategoryGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that);
      case CategoryGetRootRequested() when getRootRequested != null:
        return getRootRequested(_that);
      case CategoryGetChildrenRequested() when getChildrenRequested != null:
        return getChildrenRequested(_that);
      case CategoryCreateRequested() when createRequested != null:
        return createRequested(_that);
      case CategoryUpdateRequested() when updateRequested != null:
        return updateRequested(_that);
      case CategoryDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that);
      case CategorySearchChanged() when searchChanged != null:
        return searchChanged(_that);
      case CategoryClearMessages() when clearMessages != null:
        return clearMessages(_that);
      case CategoryClearSelection() when clearSelection != null:
        return clearSelection(_that);
      case CategoryCategoriesUpdated() when categoriesUpdated != null:
        return categoriesUpdated(_that);
      case CategoryWatchFailed() when watchFailed != null:
        return watchFailed(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(CategoryLoadRequested value) loadRequested,
    required TResult Function(CategoryWatchRequested value) watchRequested,
    required TResult Function(CategoryGetByIdRequested value) getByIdRequested,
    required TResult Function(CategoryGetRootRequested value) getRootRequested,
    required TResult Function(CategoryGetChildrenRequested value)
        getChildrenRequested,
    required TResult Function(CategoryCreateRequested value) createRequested,
    required TResult Function(CategoryUpdateRequested value) updateRequested,
    required TResult Function(CategoryDeleteRequested value) deleteRequested,
    required TResult Function(CategorySearchChanged value) searchChanged,
    required TResult Function(CategoryClearMessages value) clearMessages,
    required TResult Function(CategoryClearSelection value) clearSelection,
    required TResult Function(CategoryCategoriesUpdated value)
        categoriesUpdated,
    required TResult Function(CategoryWatchFailed value) watchFailed,
  }) {
    final _that = this;
    switch (_that) {
      case CategoryLoadRequested():
        return loadRequested(_that);
      case CategoryWatchRequested():
        return watchRequested(_that);
      case CategoryGetByIdRequested():
        return getByIdRequested(_that);
      case CategoryGetRootRequested():
        return getRootRequested(_that);
      case CategoryGetChildrenRequested():
        return getChildrenRequested(_that);
      case CategoryCreateRequested():
        return createRequested(_that);
      case CategoryUpdateRequested():
        return updateRequested(_that);
      case CategoryDeleteRequested():
        return deleteRequested(_that);
      case CategorySearchChanged():
        return searchChanged(_that);
      case CategoryClearMessages():
        return clearMessages(_that);
      case CategoryClearSelection():
        return clearSelection(_that);
      case CategoryCategoriesUpdated():
        return categoriesUpdated(_that);
      case CategoryWatchFailed():
        return watchFailed(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CategoryLoadRequested value)? loadRequested,
    TResult? Function(CategoryWatchRequested value)? watchRequested,
    TResult? Function(CategoryGetByIdRequested value)? getByIdRequested,
    TResult? Function(CategoryGetRootRequested value)? getRootRequested,
    TResult? Function(CategoryGetChildrenRequested value)? getChildrenRequested,
    TResult? Function(CategoryCreateRequested value)? createRequested,
    TResult? Function(CategoryUpdateRequested value)? updateRequested,
    TResult? Function(CategoryDeleteRequested value)? deleteRequested,
    TResult? Function(CategorySearchChanged value)? searchChanged,
    TResult? Function(CategoryClearMessages value)? clearMessages,
    TResult? Function(CategoryClearSelection value)? clearSelection,
    TResult? Function(CategoryCategoriesUpdated value)? categoriesUpdated,
    TResult? Function(CategoryWatchFailed value)? watchFailed,
  }) {
    final _that = this;
    switch (_that) {
      case CategoryLoadRequested() when loadRequested != null:
        return loadRequested(_that);
      case CategoryWatchRequested() when watchRequested != null:
        return watchRequested(_that);
      case CategoryGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that);
      case CategoryGetRootRequested() when getRootRequested != null:
        return getRootRequested(_that);
      case CategoryGetChildrenRequested() when getChildrenRequested != null:
        return getChildrenRequested(_that);
      case CategoryCreateRequested() when createRequested != null:
        return createRequested(_that);
      case CategoryUpdateRequested() when updateRequested != null:
        return updateRequested(_that);
      case CategoryDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that);
      case CategorySearchChanged() when searchChanged != null:
        return searchChanged(_that);
      case CategoryClearMessages() when clearMessages != null:
        return clearMessages(_that);
      case CategoryClearSelection() when clearSelection != null:
        return clearSelection(_that);
      case CategoryCategoriesUpdated() when categoriesUpdated != null:
        return categoriesUpdated(_that);
      case CategoryWatchFailed() when watchFailed != null:
        return watchFailed(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRequested,
    TResult Function()? watchRequested,
    TResult Function(int id)? getByIdRequested,
    TResult Function()? getRootRequested,
    TResult Function(int parentId)? getChildrenRequested,
    TResult Function(Category category)? createRequested,
    TResult Function(Category category)? updateRequested,
    TResult Function(int id)? deleteRequested,
    TResult Function(String query)? searchChanged,
    TResult Function()? clearMessages,
    TResult Function()? clearSelection,
    TResult Function(List<Category> categories)? categoriesUpdated,
    TResult Function(String message)? watchFailed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CategoryLoadRequested() when loadRequested != null:
        return loadRequested();
      case CategoryWatchRequested() when watchRequested != null:
        return watchRequested();
      case CategoryGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that.id);
      case CategoryGetRootRequested() when getRootRequested != null:
        return getRootRequested();
      case CategoryGetChildrenRequested() when getChildrenRequested != null:
        return getChildrenRequested(_that.parentId);
      case CategoryCreateRequested() when createRequested != null:
        return createRequested(_that.category);
      case CategoryUpdateRequested() when updateRequested != null:
        return updateRequested(_that.category);
      case CategoryDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that.id);
      case CategorySearchChanged() when searchChanged != null:
        return searchChanged(_that.query);
      case CategoryClearMessages() when clearMessages != null:
        return clearMessages();
      case CategoryClearSelection() when clearSelection != null:
        return clearSelection();
      case CategoryCategoriesUpdated() when categoriesUpdated != null:
        return categoriesUpdated(_that.categories);
      case CategoryWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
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
  TResult when<TResult extends Object?>({
    required TResult Function() loadRequested,
    required TResult Function() watchRequested,
    required TResult Function(int id) getByIdRequested,
    required TResult Function() getRootRequested,
    required TResult Function(int parentId) getChildrenRequested,
    required TResult Function(Category category) createRequested,
    required TResult Function(Category category) updateRequested,
    required TResult Function(int id) deleteRequested,
    required TResult Function(String query) searchChanged,
    required TResult Function() clearMessages,
    required TResult Function() clearSelection,
    required TResult Function(List<Category> categories) categoriesUpdated,
    required TResult Function(String message) watchFailed,
  }) {
    final _that = this;
    switch (_that) {
      case CategoryLoadRequested():
        return loadRequested();
      case CategoryWatchRequested():
        return watchRequested();
      case CategoryGetByIdRequested():
        return getByIdRequested(_that.id);
      case CategoryGetRootRequested():
        return getRootRequested();
      case CategoryGetChildrenRequested():
        return getChildrenRequested(_that.parentId);
      case CategoryCreateRequested():
        return createRequested(_that.category);
      case CategoryUpdateRequested():
        return updateRequested(_that.category);
      case CategoryDeleteRequested():
        return deleteRequested(_that.id);
      case CategorySearchChanged():
        return searchChanged(_that.query);
      case CategoryClearMessages():
        return clearMessages();
      case CategoryClearSelection():
        return clearSelection();
      case CategoryCategoriesUpdated():
        return categoriesUpdated(_that.categories);
      case CategoryWatchFailed():
        return watchFailed(_that.message);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRequested,
    TResult? Function()? watchRequested,
    TResult? Function(int id)? getByIdRequested,
    TResult? Function()? getRootRequested,
    TResult? Function(int parentId)? getChildrenRequested,
    TResult? Function(Category category)? createRequested,
    TResult? Function(Category category)? updateRequested,
    TResult? Function(int id)? deleteRequested,
    TResult? Function(String query)? searchChanged,
    TResult? Function()? clearMessages,
    TResult? Function()? clearSelection,
    TResult? Function(List<Category> categories)? categoriesUpdated,
    TResult? Function(String message)? watchFailed,
  }) {
    final _that = this;
    switch (_that) {
      case CategoryLoadRequested() when loadRequested != null:
        return loadRequested();
      case CategoryWatchRequested() when watchRequested != null:
        return watchRequested();
      case CategoryGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that.id);
      case CategoryGetRootRequested() when getRootRequested != null:
        return getRootRequested();
      case CategoryGetChildrenRequested() when getChildrenRequested != null:
        return getChildrenRequested(_that.parentId);
      case CategoryCreateRequested() when createRequested != null:
        return createRequested(_that.category);
      case CategoryUpdateRequested() when updateRequested != null:
        return updateRequested(_that.category);
      case CategoryDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that.id);
      case CategorySearchChanged() when searchChanged != null:
        return searchChanged(_that.query);
      case CategoryClearMessages() when clearMessages != null:
        return clearMessages();
      case CategoryClearSelection() when clearSelection != null:
        return clearSelection();
      case CategoryCategoriesUpdated() when categoriesUpdated != null:
        return categoriesUpdated(_that.categories);
      case CategoryWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CategoryLoadRequested implements CategoryEvent {
  const CategoryLoadRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CategoryLoadRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CategoryEvent.loadRequested()';
  }
}

/// @nodoc

class CategoryWatchRequested implements CategoryEvent {
  const CategoryWatchRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CategoryWatchRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CategoryEvent.watchRequested()';
  }
}

/// @nodoc

class CategoryGetByIdRequested implements CategoryEvent {
  const CategoryGetByIdRequested({required this.id});

  final int id;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoryGetByIdRequestedCopyWith<CategoryGetByIdRequested> get copyWith =>
      _$CategoryGetByIdRequestedCopyWithImpl<CategoryGetByIdRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoryGetByIdRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'CategoryEvent.getByIdRequested(id: $id)';
  }
}

/// @nodoc
abstract mixin class $CategoryGetByIdRequestedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $CategoryGetByIdRequestedCopyWith(CategoryGetByIdRequested value,
          $Res Function(CategoryGetByIdRequested) _then) =
      _$CategoryGetByIdRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$CategoryGetByIdRequestedCopyWithImpl<$Res>
    implements $CategoryGetByIdRequestedCopyWith<$Res> {
  _$CategoryGetByIdRequestedCopyWithImpl(this._self, this._then);

  final CategoryGetByIdRequested _self;
  final $Res Function(CategoryGetByIdRequested) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(CategoryGetByIdRequested(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CategoryGetRootRequested implements CategoryEvent {
  const CategoryGetRootRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CategoryGetRootRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CategoryEvent.getRootRequested()';
  }
}

/// @nodoc

class CategoryGetChildrenRequested implements CategoryEvent {
  const CategoryGetChildrenRequested({required this.parentId});

  final int parentId;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoryGetChildrenRequestedCopyWith<CategoryGetChildrenRequested>
      get copyWith => _$CategoryGetChildrenRequestedCopyWithImpl<
          CategoryGetChildrenRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoryGetChildrenRequested &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, parentId);

  @override
  String toString() {
    return 'CategoryEvent.getChildrenRequested(parentId: $parentId)';
  }
}

/// @nodoc
abstract mixin class $CategoryGetChildrenRequestedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $CategoryGetChildrenRequestedCopyWith(
          CategoryGetChildrenRequested value,
          $Res Function(CategoryGetChildrenRequested) _then) =
      _$CategoryGetChildrenRequestedCopyWithImpl;
  @useResult
  $Res call({int parentId});
}

/// @nodoc
class _$CategoryGetChildrenRequestedCopyWithImpl<$Res>
    implements $CategoryGetChildrenRequestedCopyWith<$Res> {
  _$CategoryGetChildrenRequestedCopyWithImpl(this._self, this._then);

  final CategoryGetChildrenRequested _self;
  final $Res Function(CategoryGetChildrenRequested) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? parentId = null,
  }) {
    return _then(CategoryGetChildrenRequested(
      parentId: null == parentId
          ? _self.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CategoryCreateRequested implements CategoryEvent {
  const CategoryCreateRequested({required this.category});

  final Category category;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoryCreateRequestedCopyWith<CategoryCreateRequested> get copyWith =>
      _$CategoryCreateRequestedCopyWithImpl<CategoryCreateRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoryCreateRequested &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @override
  int get hashCode => Object.hash(runtimeType, category);

  @override
  String toString() {
    return 'CategoryEvent.createRequested(category: $category)';
  }
}

/// @nodoc
abstract mixin class $CategoryCreateRequestedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $CategoryCreateRequestedCopyWith(CategoryCreateRequested value,
          $Res Function(CategoryCreateRequested) _then) =
      _$CategoryCreateRequestedCopyWithImpl;
  @useResult
  $Res call({Category category});
}

/// @nodoc
class _$CategoryCreateRequestedCopyWithImpl<$Res>
    implements $CategoryCreateRequestedCopyWith<$Res> {
  _$CategoryCreateRequestedCopyWithImpl(this._self, this._then);

  final CategoryCreateRequested _self;
  final $Res Function(CategoryCreateRequested) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? category = null,
  }) {
    return _then(CategoryCreateRequested(
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as Category,
    ));
  }
}

/// @nodoc

class CategoryUpdateRequested implements CategoryEvent {
  const CategoryUpdateRequested({required this.category});

  final Category category;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoryUpdateRequestedCopyWith<CategoryUpdateRequested> get copyWith =>
      _$CategoryUpdateRequestedCopyWithImpl<CategoryUpdateRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoryUpdateRequested &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @override
  int get hashCode => Object.hash(runtimeType, category);

  @override
  String toString() {
    return 'CategoryEvent.updateRequested(category: $category)';
  }
}

/// @nodoc
abstract mixin class $CategoryUpdateRequestedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $CategoryUpdateRequestedCopyWith(CategoryUpdateRequested value,
          $Res Function(CategoryUpdateRequested) _then) =
      _$CategoryUpdateRequestedCopyWithImpl;
  @useResult
  $Res call({Category category});
}

/// @nodoc
class _$CategoryUpdateRequestedCopyWithImpl<$Res>
    implements $CategoryUpdateRequestedCopyWith<$Res> {
  _$CategoryUpdateRequestedCopyWithImpl(this._self, this._then);

  final CategoryUpdateRequested _self;
  final $Res Function(CategoryUpdateRequested) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? category = null,
  }) {
    return _then(CategoryUpdateRequested(
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as Category,
    ));
  }
}

/// @nodoc

class CategoryDeleteRequested implements CategoryEvent {
  const CategoryDeleteRequested({required this.id});

  final int id;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoryDeleteRequestedCopyWith<CategoryDeleteRequested> get copyWith =>
      _$CategoryDeleteRequestedCopyWithImpl<CategoryDeleteRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoryDeleteRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'CategoryEvent.deleteRequested(id: $id)';
  }
}

/// @nodoc
abstract mixin class $CategoryDeleteRequestedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $CategoryDeleteRequestedCopyWith(CategoryDeleteRequested value,
          $Res Function(CategoryDeleteRequested) _then) =
      _$CategoryDeleteRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$CategoryDeleteRequestedCopyWithImpl<$Res>
    implements $CategoryDeleteRequestedCopyWith<$Res> {
  _$CategoryDeleteRequestedCopyWithImpl(this._self, this._then);

  final CategoryDeleteRequested _self;
  final $Res Function(CategoryDeleteRequested) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(CategoryDeleteRequested(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CategorySearchChanged implements CategoryEvent {
  const CategorySearchChanged({required this.query});

  final String query;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategorySearchChangedCopyWith<CategorySearchChanged> get copyWith =>
      _$CategorySearchChangedCopyWithImpl<CategorySearchChanged>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategorySearchChanged &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  @override
  String toString() {
    return 'CategoryEvent.searchChanged(query: $query)';
  }
}

/// @nodoc
abstract mixin class $CategorySearchChangedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $CategorySearchChangedCopyWith(CategorySearchChanged value,
          $Res Function(CategorySearchChanged) _then) =
      _$CategorySearchChangedCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class _$CategorySearchChangedCopyWithImpl<$Res>
    implements $CategorySearchChangedCopyWith<$Res> {
  _$CategorySearchChangedCopyWithImpl(this._self, this._then);

  final CategorySearchChanged _self;
  final $Res Function(CategorySearchChanged) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(CategorySearchChanged(
      query: null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CategoryClearMessages implements CategoryEvent {
  const CategoryClearMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CategoryClearMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CategoryEvent.clearMessages()';
  }
}

/// @nodoc

class CategoryClearSelection implements CategoryEvent {
  const CategoryClearSelection();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CategoryClearSelection);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CategoryEvent.clearSelection()';
  }
}

/// @nodoc

class CategoryCategoriesUpdated implements CategoryEvent {
  const CategoryCategoriesUpdated({required final List<Category> categories})
      : _categories = categories;

  final List<Category> _categories;
  List<Category> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoryCategoriesUpdatedCopyWith<CategoryCategoriesUpdated> get copyWith =>
      _$CategoryCategoriesUpdatedCopyWithImpl<CategoryCategoriesUpdated>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoryCategoriesUpdated &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_categories));

  @override
  String toString() {
    return 'CategoryEvent.categoriesUpdated(categories: $categories)';
  }
}

/// @nodoc
abstract mixin class $CategoryCategoriesUpdatedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $CategoryCategoriesUpdatedCopyWith(CategoryCategoriesUpdated value,
          $Res Function(CategoryCategoriesUpdated) _then) =
      _$CategoryCategoriesUpdatedCopyWithImpl;
  @useResult
  $Res call({List<Category> categories});
}

/// @nodoc
class _$CategoryCategoriesUpdatedCopyWithImpl<$Res>
    implements $CategoryCategoriesUpdatedCopyWith<$Res> {
  _$CategoryCategoriesUpdatedCopyWithImpl(this._self, this._then);

  final CategoryCategoriesUpdated _self;
  final $Res Function(CategoryCategoriesUpdated) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? categories = null,
  }) {
    return _then(CategoryCategoriesUpdated(
      categories: null == categories
          ? _self._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<Category>,
    ));
  }
}

/// @nodoc

class CategoryWatchFailed implements CategoryEvent {
  const CategoryWatchFailed({required this.message});

  final String message;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoryWatchFailedCopyWith<CategoryWatchFailed> get copyWith =>
      _$CategoryWatchFailedCopyWithImpl<CategoryWatchFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoryWatchFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CategoryEvent.watchFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CategoryWatchFailedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $CategoryWatchFailedCopyWith(
          CategoryWatchFailed value, $Res Function(CategoryWatchFailed) _then) =
      _$CategoryWatchFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CategoryWatchFailedCopyWithImpl<$Res>
    implements $CategoryWatchFailedCopyWith<$Res> {
  _$CategoryWatchFailedCopyWithImpl(this._self, this._then);

  final CategoryWatchFailed _self;
  final $Res Function(CategoryWatchFailed) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CategoryWatchFailed(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
