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
    TResult Function(LoadRequested value)? loadRequested,
    TResult Function(WatchRequested value)? watchRequested,
    TResult Function(GetByIdRequested value)? getByIdRequested,
    TResult Function(GetRootRequested value)? getRootRequested,
    TResult Function(GetChildrenRequested value)? getChildrenRequested,
    TResult Function(CreateRequested value)? createRequested,
    TResult Function(UpdateRequested value)? updateRequested,
    TResult Function(DeleteRequested value)? deleteRequested,
    TResult Function(SearchChanged value)? searchChanged,
    TResult Function(ClearMessages value)? clearMessages,
    TResult Function(CategoriesUpdated value)? categoriesUpdated,
    TResult Function(WatchFailed value)? watchFailed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadRequested() when loadRequested != null:
        return loadRequested(_that);
      case WatchRequested() when watchRequested != null:
        return watchRequested(_that);
      case GetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that);
      case GetRootRequested() when getRootRequested != null:
        return getRootRequested(_that);
      case GetChildrenRequested() when getChildrenRequested != null:
        return getChildrenRequested(_that);
      case CreateRequested() when createRequested != null:
        return createRequested(_that);
      case UpdateRequested() when updateRequested != null:
        return updateRequested(_that);
      case DeleteRequested() when deleteRequested != null:
        return deleteRequested(_that);
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that);
      case ClearMessages() when clearMessages != null:
        return clearMessages(_that);
      case CategoriesUpdated() when categoriesUpdated != null:
        return categoriesUpdated(_that);
      case WatchFailed() when watchFailed != null:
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
    required TResult Function(LoadRequested value) loadRequested,
    required TResult Function(WatchRequested value) watchRequested,
    required TResult Function(GetByIdRequested value) getByIdRequested,
    required TResult Function(GetRootRequested value) getRootRequested,
    required TResult Function(GetChildrenRequested value) getChildrenRequested,
    required TResult Function(CreateRequested value) createRequested,
    required TResult Function(UpdateRequested value) updateRequested,
    required TResult Function(DeleteRequested value) deleteRequested,
    required TResult Function(SearchChanged value) searchChanged,
    required TResult Function(ClearMessages value) clearMessages,
    required TResult Function(CategoriesUpdated value) categoriesUpdated,
    required TResult Function(WatchFailed value) watchFailed,
  }) {
    final _that = this;
    switch (_that) {
      case LoadRequested():
        return loadRequested(_that);
      case WatchRequested():
        return watchRequested(_that);
      case GetByIdRequested():
        return getByIdRequested(_that);
      case GetRootRequested():
        return getRootRequested(_that);
      case GetChildrenRequested():
        return getChildrenRequested(_that);
      case CreateRequested():
        return createRequested(_that);
      case UpdateRequested():
        return updateRequested(_that);
      case DeleteRequested():
        return deleteRequested(_that);
      case SearchChanged():
        return searchChanged(_that);
      case ClearMessages():
        return clearMessages(_that);
      case CategoriesUpdated():
        return categoriesUpdated(_that);
      case WatchFailed():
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
    TResult? Function(LoadRequested value)? loadRequested,
    TResult? Function(WatchRequested value)? watchRequested,
    TResult? Function(GetByIdRequested value)? getByIdRequested,
    TResult? Function(GetRootRequested value)? getRootRequested,
    TResult? Function(GetChildrenRequested value)? getChildrenRequested,
    TResult? Function(CreateRequested value)? createRequested,
    TResult? Function(UpdateRequested value)? updateRequested,
    TResult? Function(DeleteRequested value)? deleteRequested,
    TResult? Function(SearchChanged value)? searchChanged,
    TResult? Function(ClearMessages value)? clearMessages,
    TResult? Function(CategoriesUpdated value)? categoriesUpdated,
    TResult? Function(WatchFailed value)? watchFailed,
  }) {
    final _that = this;
    switch (_that) {
      case LoadRequested() when loadRequested != null:
        return loadRequested(_that);
      case WatchRequested() when watchRequested != null:
        return watchRequested(_that);
      case GetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that);
      case GetRootRequested() when getRootRequested != null:
        return getRootRequested(_that);
      case GetChildrenRequested() when getChildrenRequested != null:
        return getChildrenRequested(_that);
      case CreateRequested() when createRequested != null:
        return createRequested(_that);
      case UpdateRequested() when updateRequested != null:
        return updateRequested(_that);
      case DeleteRequested() when deleteRequested != null:
        return deleteRequested(_that);
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that);
      case ClearMessages() when clearMessages != null:
        return clearMessages(_that);
      case CategoriesUpdated() when categoriesUpdated != null:
        return categoriesUpdated(_that);
      case WatchFailed() when watchFailed != null:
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
    TResult Function(List<Category> categories)? categoriesUpdated,
    TResult Function(String message)? watchFailed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadRequested() when loadRequested != null:
        return loadRequested();
      case WatchRequested() when watchRequested != null:
        return watchRequested();
      case GetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that.id);
      case GetRootRequested() when getRootRequested != null:
        return getRootRequested();
      case GetChildrenRequested() when getChildrenRequested != null:
        return getChildrenRequested(_that.parentId);
      case CreateRequested() when createRequested != null:
        return createRequested(_that.category);
      case UpdateRequested() when updateRequested != null:
        return updateRequested(_that.category);
      case DeleteRequested() when deleteRequested != null:
        return deleteRequested(_that.id);
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that.query);
      case ClearMessages() when clearMessages != null:
        return clearMessages();
      case CategoriesUpdated() when categoriesUpdated != null:
        return categoriesUpdated(_that.categories);
      case WatchFailed() when watchFailed != null:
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
    required TResult Function(List<Category> categories) categoriesUpdated,
    required TResult Function(String message) watchFailed,
  }) {
    final _that = this;
    switch (_that) {
      case LoadRequested():
        return loadRequested();
      case WatchRequested():
        return watchRequested();
      case GetByIdRequested():
        return getByIdRequested(_that.id);
      case GetRootRequested():
        return getRootRequested();
      case GetChildrenRequested():
        return getChildrenRequested(_that.parentId);
      case CreateRequested():
        return createRequested(_that.category);
      case UpdateRequested():
        return updateRequested(_that.category);
      case DeleteRequested():
        return deleteRequested(_that.id);
      case SearchChanged():
        return searchChanged(_that.query);
      case ClearMessages():
        return clearMessages();
      case CategoriesUpdated():
        return categoriesUpdated(_that.categories);
      case WatchFailed():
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
    TResult? Function(List<Category> categories)? categoriesUpdated,
    TResult? Function(String message)? watchFailed,
  }) {
    final _that = this;
    switch (_that) {
      case LoadRequested() when loadRequested != null:
        return loadRequested();
      case WatchRequested() when watchRequested != null:
        return watchRequested();
      case GetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that.id);
      case GetRootRequested() when getRootRequested != null:
        return getRootRequested();
      case GetChildrenRequested() when getChildrenRequested != null:
        return getChildrenRequested(_that.parentId);
      case CreateRequested() when createRequested != null:
        return createRequested(_that.category);
      case UpdateRequested() when updateRequested != null:
        return updateRequested(_that.category);
      case DeleteRequested() when deleteRequested != null:
        return deleteRequested(_that.id);
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that.query);
      case ClearMessages() when clearMessages != null:
        return clearMessages();
      case CategoriesUpdated() when categoriesUpdated != null:
        return categoriesUpdated(_that.categories);
      case WatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadRequested implements CategoryEvent {
  const LoadRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CategoryEvent.loadRequested()';
  }
}

/// @nodoc

class WatchRequested implements CategoryEvent {
  const WatchRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CategoryEvent.watchRequested()';
  }
}

/// @nodoc

class GetByIdRequested implements CategoryEvent {
  const GetByIdRequested(this.id);

  final int id;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetByIdRequestedCopyWith<GetByIdRequested> get copyWith =>
      _$GetByIdRequestedCopyWithImpl<GetByIdRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetByIdRequested &&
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
abstract mixin class $GetByIdRequestedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $GetByIdRequestedCopyWith(
          GetByIdRequested value, $Res Function(GetByIdRequested) _then) =
      _$GetByIdRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetByIdRequestedCopyWithImpl<$Res>
    implements $GetByIdRequestedCopyWith<$Res> {
  _$GetByIdRequestedCopyWithImpl(this._self, this._then);

  final GetByIdRequested _self;
  final $Res Function(GetByIdRequested) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetByIdRequested(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetRootRequested implements CategoryEvent {
  const GetRootRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is GetRootRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CategoryEvent.getRootRequested()';
  }
}

/// @nodoc

class GetChildrenRequested implements CategoryEvent {
  const GetChildrenRequested(this.parentId);

  final int parentId;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetChildrenRequestedCopyWith<GetChildrenRequested> get copyWith =>
      _$GetChildrenRequestedCopyWithImpl<GetChildrenRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetChildrenRequested &&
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
abstract mixin class $GetChildrenRequestedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $GetChildrenRequestedCopyWith(GetChildrenRequested value,
          $Res Function(GetChildrenRequested) _then) =
      _$GetChildrenRequestedCopyWithImpl;
  @useResult
  $Res call({int parentId});
}

/// @nodoc
class _$GetChildrenRequestedCopyWithImpl<$Res>
    implements $GetChildrenRequestedCopyWith<$Res> {
  _$GetChildrenRequestedCopyWithImpl(this._self, this._then);

  final GetChildrenRequested _self;
  final $Res Function(GetChildrenRequested) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? parentId = null,
  }) {
    return _then(GetChildrenRequested(
      null == parentId
          ? _self.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CreateRequested implements CategoryEvent {
  const CreateRequested(this.category);

  final Category category;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateRequestedCopyWith<CreateRequested> get copyWith =>
      _$CreateRequestedCopyWithImpl<CreateRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateRequested &&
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
abstract mixin class $CreateRequestedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $CreateRequestedCopyWith(
          CreateRequested value, $Res Function(CreateRequested) _then) =
      _$CreateRequestedCopyWithImpl;
  @useResult
  $Res call({Category category});
}

/// @nodoc
class _$CreateRequestedCopyWithImpl<$Res>
    implements $CreateRequestedCopyWith<$Res> {
  _$CreateRequestedCopyWithImpl(this._self, this._then);

  final CreateRequested _self;
  final $Res Function(CreateRequested) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? category = null,
  }) {
    return _then(CreateRequested(
      null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as Category,
    ));
  }
}

/// @nodoc

class UpdateRequested implements CategoryEvent {
  const UpdateRequested(this.category);

  final Category category;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateRequestedCopyWith<UpdateRequested> get copyWith =>
      _$UpdateRequestedCopyWithImpl<UpdateRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateRequested &&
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
abstract mixin class $UpdateRequestedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $UpdateRequestedCopyWith(
          UpdateRequested value, $Res Function(UpdateRequested) _then) =
      _$UpdateRequestedCopyWithImpl;
  @useResult
  $Res call({Category category});
}

/// @nodoc
class _$UpdateRequestedCopyWithImpl<$Res>
    implements $UpdateRequestedCopyWith<$Res> {
  _$UpdateRequestedCopyWithImpl(this._self, this._then);

  final UpdateRequested _self;
  final $Res Function(UpdateRequested) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? category = null,
  }) {
    return _then(UpdateRequested(
      null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as Category,
    ));
  }
}

/// @nodoc

class DeleteRequested implements CategoryEvent {
  const DeleteRequested(this.id);

  final int id;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteRequestedCopyWith<DeleteRequested> get copyWith =>
      _$DeleteRequestedCopyWithImpl<DeleteRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteRequested &&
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
abstract mixin class $DeleteRequestedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $DeleteRequestedCopyWith(
          DeleteRequested value, $Res Function(DeleteRequested) _then) =
      _$DeleteRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteRequestedCopyWithImpl<$Res>
    implements $DeleteRequestedCopyWith<$Res> {
  _$DeleteRequestedCopyWithImpl(this._self, this._then);

  final DeleteRequested _self;
  final $Res Function(DeleteRequested) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeleteRequested(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class SearchChanged implements CategoryEvent {
  const SearchChanged(this.query);

  final String query;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchChangedCopyWith<SearchChanged> get copyWith =>
      _$SearchChangedCopyWithImpl<SearchChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchChanged &&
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
abstract mixin class $SearchChangedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $SearchChangedCopyWith(
          SearchChanged value, $Res Function(SearchChanged) _then) =
      _$SearchChangedCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class _$SearchChangedCopyWithImpl<$Res>
    implements $SearchChangedCopyWith<$Res> {
  _$SearchChangedCopyWithImpl(this._self, this._then);

  final SearchChanged _self;
  final $Res Function(SearchChanged) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(SearchChanged(
      null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ClearMessages implements CategoryEvent {
  const ClearMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CategoryEvent.clearMessages()';
  }
}

/// @nodoc

class CategoriesUpdated implements CategoryEvent {
  const CategoriesUpdated(final List<Category> categories)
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
  $CategoriesUpdatedCopyWith<CategoriesUpdated> get copyWith =>
      _$CategoriesUpdatedCopyWithImpl<CategoriesUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoriesUpdated &&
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
abstract mixin class $CategoriesUpdatedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $CategoriesUpdatedCopyWith(
          CategoriesUpdated value, $Res Function(CategoriesUpdated) _then) =
      _$CategoriesUpdatedCopyWithImpl;
  @useResult
  $Res call({List<Category> categories});
}

/// @nodoc
class _$CategoriesUpdatedCopyWithImpl<$Res>
    implements $CategoriesUpdatedCopyWith<$Res> {
  _$CategoriesUpdatedCopyWithImpl(this._self, this._then);

  final CategoriesUpdated _self;
  final $Res Function(CategoriesUpdated) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? categories = null,
  }) {
    return _then(CategoriesUpdated(
      null == categories
          ? _self._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<Category>,
    ));
  }
}

/// @nodoc

class WatchFailed implements CategoryEvent {
  const WatchFailed(this.message);

  final String message;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchFailedCopyWith<WatchFailed> get copyWith =>
      _$WatchFailedCopyWithImpl<WatchFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchFailed &&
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
abstract mixin class $WatchFailedCopyWith<$Res>
    implements $CategoryEventCopyWith<$Res> {
  factory $WatchFailedCopyWith(
          WatchFailed value, $Res Function(WatchFailed) _then) =
      _$WatchFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$WatchFailedCopyWithImpl<$Res> implements $WatchFailedCopyWith<$Res> {
  _$WatchFailedCopyWithImpl(this._self, this._then);

  final WatchFailed _self;
  final $Res Function(WatchFailed) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(WatchFailed(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
