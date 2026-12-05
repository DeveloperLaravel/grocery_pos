// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_categories_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExpenseCategoriesEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ExpenseCategoriesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ExpenseCategoriesEvent()';
  }
}

/// @nodoc
class $ExpenseCategoriesEventCopyWith<$Res> {
  $ExpenseCategoriesEventCopyWith(
      ExpenseCategoriesEvent _, $Res Function(ExpenseCategoriesEvent) __);
}

/// Adds pattern-matching-related methods to [ExpenseCategoriesEvent].
extension ExpenseCategoriesEventPatterns on ExpenseCategoriesEvent {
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
    TResult Function(Started value)? started,
    TResult Function(WatchCategories value)? watchCategories,
    TResult Function(SearchChanged value)? searchChanged,
    TResult Function(LoadDetails value)? loadDetails,
    TResult Function(Create value)? create,
    TResult Function(Update value)? update,
    TResult Function(Delete value)? delete,
    TResult Function(Activate value)? activate,
    TResult Function(Deactivate value)? deactivate,
    TResult Function(LoadParents value)? loadParents,
    TResult Function(LoadChildren value)? loadChildren,
    TResult Function(CategoriesReceived value)? categoriesReceived,
    TResult Function(StreamFailed value)? streamFailed,
    TResult Function(ClearMessage value)? clearMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Started() when started != null:
        return started(_that);
      case WatchCategories() when watchCategories != null:
        return watchCategories(_that);
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that);
      case LoadDetails() when loadDetails != null:
        return loadDetails(_that);
      case Create() when create != null:
        return create(_that);
      case Update() when update != null:
        return update(_that);
      case Delete() when delete != null:
        return delete(_that);
      case Activate() when activate != null:
        return activate(_that);
      case Deactivate() when deactivate != null:
        return deactivate(_that);
      case LoadParents() when loadParents != null:
        return loadParents(_that);
      case LoadChildren() when loadChildren != null:
        return loadChildren(_that);
      case CategoriesReceived() when categoriesReceived != null:
        return categoriesReceived(_that);
      case StreamFailed() when streamFailed != null:
        return streamFailed(_that);
      case ClearMessage() when clearMessage != null:
        return clearMessage(_that);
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
    required TResult Function(Started value) started,
    required TResult Function(WatchCategories value) watchCategories,
    required TResult Function(SearchChanged value) searchChanged,
    required TResult Function(LoadDetails value) loadDetails,
    required TResult Function(Create value) create,
    required TResult Function(Update value) update,
    required TResult Function(Delete value) delete,
    required TResult Function(Activate value) activate,
    required TResult Function(Deactivate value) deactivate,
    required TResult Function(LoadParents value) loadParents,
    required TResult Function(LoadChildren value) loadChildren,
    required TResult Function(CategoriesReceived value) categoriesReceived,
    required TResult Function(StreamFailed value) streamFailed,
    required TResult Function(ClearMessage value) clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case Started():
        return started(_that);
      case WatchCategories():
        return watchCategories(_that);
      case SearchChanged():
        return searchChanged(_that);
      case LoadDetails():
        return loadDetails(_that);
      case Create():
        return create(_that);
      case Update():
        return update(_that);
      case Delete():
        return delete(_that);
      case Activate():
        return activate(_that);
      case Deactivate():
        return deactivate(_that);
      case LoadParents():
        return loadParents(_that);
      case LoadChildren():
        return loadChildren(_that);
      case CategoriesReceived():
        return categoriesReceived(_that);
      case StreamFailed():
        return streamFailed(_that);
      case ClearMessage():
        return clearMessage(_that);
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
    TResult? Function(Started value)? started,
    TResult? Function(WatchCategories value)? watchCategories,
    TResult? Function(SearchChanged value)? searchChanged,
    TResult? Function(LoadDetails value)? loadDetails,
    TResult? Function(Create value)? create,
    TResult? Function(Update value)? update,
    TResult? Function(Delete value)? delete,
    TResult? Function(Activate value)? activate,
    TResult? Function(Deactivate value)? deactivate,
    TResult? Function(LoadParents value)? loadParents,
    TResult? Function(LoadChildren value)? loadChildren,
    TResult? Function(CategoriesReceived value)? categoriesReceived,
    TResult? Function(StreamFailed value)? streamFailed,
    TResult? Function(ClearMessage value)? clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case Started() when started != null:
        return started(_that);
      case WatchCategories() when watchCategories != null:
        return watchCategories(_that);
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that);
      case LoadDetails() when loadDetails != null:
        return loadDetails(_that);
      case Create() when create != null:
        return create(_that);
      case Update() when update != null:
        return update(_that);
      case Delete() when delete != null:
        return delete(_that);
      case Activate() when activate != null:
        return activate(_that);
      case Deactivate() when deactivate != null:
        return deactivate(_that);
      case LoadParents() when loadParents != null:
        return loadParents(_that);
      case LoadChildren() when loadChildren != null:
        return loadChildren(_that);
      case CategoriesReceived() when categoriesReceived != null:
        return categoriesReceived(_that);
      case StreamFailed() when streamFailed != null:
        return streamFailed(_that);
      case ClearMessage() when clearMessage != null:
        return clearMessage(_that);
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
    TResult Function()? started,
    TResult Function()? watchCategories,
    TResult Function(String keyword)? searchChanged,
    TResult Function(int id)? loadDetails,
    TResult Function(ExpenseCategory category)? create,
    TResult Function(ExpenseCategory category)? update,
    TResult Function(int id)? delete,
    TResult Function(int id)? activate,
    TResult Function(int id)? deactivate,
    TResult Function()? loadParents,
    TResult Function(int parentId)? loadChildren,
    TResult Function(List<ExpenseCategory> categories)? categoriesReceived,
    TResult Function(String message)? streamFailed,
    TResult Function()? clearMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Started() when started != null:
        return started();
      case WatchCategories() when watchCategories != null:
        return watchCategories();
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that.keyword);
      case LoadDetails() when loadDetails != null:
        return loadDetails(_that.id);
      case Create() when create != null:
        return create(_that.category);
      case Update() when update != null:
        return update(_that.category);
      case Delete() when delete != null:
        return delete(_that.id);
      case Activate() when activate != null:
        return activate(_that.id);
      case Deactivate() when deactivate != null:
        return deactivate(_that.id);
      case LoadParents() when loadParents != null:
        return loadParents();
      case LoadChildren() when loadChildren != null:
        return loadChildren(_that.parentId);
      case CategoriesReceived() when categoriesReceived != null:
        return categoriesReceived(_that.categories);
      case StreamFailed() when streamFailed != null:
        return streamFailed(_that.message);
      case ClearMessage() when clearMessage != null:
        return clearMessage();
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
    required TResult Function() started,
    required TResult Function() watchCategories,
    required TResult Function(String keyword) searchChanged,
    required TResult Function(int id) loadDetails,
    required TResult Function(ExpenseCategory category) create,
    required TResult Function(ExpenseCategory category) update,
    required TResult Function(int id) delete,
    required TResult Function(int id) activate,
    required TResult Function(int id) deactivate,
    required TResult Function() loadParents,
    required TResult Function(int parentId) loadChildren,
    required TResult Function(List<ExpenseCategory> categories)
        categoriesReceived,
    required TResult Function(String message) streamFailed,
    required TResult Function() clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case Started():
        return started();
      case WatchCategories():
        return watchCategories();
      case SearchChanged():
        return searchChanged(_that.keyword);
      case LoadDetails():
        return loadDetails(_that.id);
      case Create():
        return create(_that.category);
      case Update():
        return update(_that.category);
      case Delete():
        return delete(_that.id);
      case Activate():
        return activate(_that.id);
      case Deactivate():
        return deactivate(_that.id);
      case LoadParents():
        return loadParents();
      case LoadChildren():
        return loadChildren(_that.parentId);
      case CategoriesReceived():
        return categoriesReceived(_that.categories);
      case StreamFailed():
        return streamFailed(_that.message);
      case ClearMessage():
        return clearMessage();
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
    TResult? Function()? started,
    TResult? Function()? watchCategories,
    TResult? Function(String keyword)? searchChanged,
    TResult? Function(int id)? loadDetails,
    TResult? Function(ExpenseCategory category)? create,
    TResult? Function(ExpenseCategory category)? update,
    TResult? Function(int id)? delete,
    TResult? Function(int id)? activate,
    TResult? Function(int id)? deactivate,
    TResult? Function()? loadParents,
    TResult? Function(int parentId)? loadChildren,
    TResult? Function(List<ExpenseCategory> categories)? categoriesReceived,
    TResult? Function(String message)? streamFailed,
    TResult? Function()? clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case Started() when started != null:
        return started();
      case WatchCategories() when watchCategories != null:
        return watchCategories();
      case SearchChanged() when searchChanged != null:
        return searchChanged(_that.keyword);
      case LoadDetails() when loadDetails != null:
        return loadDetails(_that.id);
      case Create() when create != null:
        return create(_that.category);
      case Update() when update != null:
        return update(_that.category);
      case Delete() when delete != null:
        return delete(_that.id);
      case Activate() when activate != null:
        return activate(_that.id);
      case Deactivate() when deactivate != null:
        return deactivate(_that.id);
      case LoadParents() when loadParents != null:
        return loadParents();
      case LoadChildren() when loadChildren != null:
        return loadChildren(_that.parentId);
      case CategoriesReceived() when categoriesReceived != null:
        return categoriesReceived(_that.categories);
      case StreamFailed() when streamFailed != null:
        return streamFailed(_that.message);
      case ClearMessage() when clearMessage != null:
        return clearMessage();
      case _:
        return null;
    }
  }
}

/// @nodoc

class Started implements ExpenseCategoriesEvent {
  const Started();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Started);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.started()';
  }
}

/// @nodoc

class WatchCategories implements ExpenseCategoriesEvent {
  const WatchCategories();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchCategories);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.watchCategories()';
  }
}

/// @nodoc

class SearchChanged implements ExpenseCategoriesEvent {
  const SearchChanged(this.keyword);

  final String keyword;

  /// Create a copy of ExpenseCategoriesEvent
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
            (identical(other.keyword, keyword) || other.keyword == keyword));
  }

  @override
  int get hashCode => Object.hash(runtimeType, keyword);

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.searchChanged(keyword: $keyword)';
  }
}

/// @nodoc
abstract mixin class $SearchChangedCopyWith<$Res>
    implements $ExpenseCategoriesEventCopyWith<$Res> {
  factory $SearchChangedCopyWith(
          SearchChanged value, $Res Function(SearchChanged) _then) =
      _$SearchChangedCopyWithImpl;
  @useResult
  $Res call({String keyword});
}

/// @nodoc
class _$SearchChangedCopyWithImpl<$Res>
    implements $SearchChangedCopyWith<$Res> {
  _$SearchChangedCopyWithImpl(this._self, this._then);

  final SearchChanged _self;
  final $Res Function(SearchChanged) _then;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? keyword = null,
  }) {
    return _then(SearchChanged(
      null == keyword
          ? _self.keyword
          : keyword // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadDetails implements ExpenseCategoriesEvent {
  const LoadDetails(this.id);

  final int id;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadDetailsCopyWith<LoadDetails> get copyWith =>
      _$LoadDetailsCopyWithImpl<LoadDetails>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadDetails &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.loadDetails(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadDetailsCopyWith<$Res>
    implements $ExpenseCategoriesEventCopyWith<$Res> {
  factory $LoadDetailsCopyWith(
          LoadDetails value, $Res Function(LoadDetails) _then) =
      _$LoadDetailsCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadDetailsCopyWithImpl<$Res> implements $LoadDetailsCopyWith<$Res> {
  _$LoadDetailsCopyWithImpl(this._self, this._then);

  final LoadDetails _self;
  final $Res Function(LoadDetails) _then;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadDetails(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class Create implements ExpenseCategoriesEvent {
  const Create(this.category);

  final ExpenseCategory category;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateCopyWith<Create> get copyWith =>
      _$CreateCopyWithImpl<Create>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Create &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @override
  int get hashCode => Object.hash(runtimeType, category);

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.create(category: $category)';
  }
}

/// @nodoc
abstract mixin class $CreateCopyWith<$Res>
    implements $ExpenseCategoriesEventCopyWith<$Res> {
  factory $CreateCopyWith(Create value, $Res Function(Create) _then) =
      _$CreateCopyWithImpl;
  @useResult
  $Res call({ExpenseCategory category});

  $ExpenseCategoryCopyWith<$Res> get category;
}

/// @nodoc
class _$CreateCopyWithImpl<$Res> implements $CreateCopyWith<$Res> {
  _$CreateCopyWithImpl(this._self, this._then);

  final Create _self;
  final $Res Function(Create) _then;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? category = null,
  }) {
    return _then(Create(
      null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as ExpenseCategory,
    ));
  }

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExpenseCategoryCopyWith<$Res> get category {
    return $ExpenseCategoryCopyWith<$Res>(_self.category, (value) {
      return _then(_self.copyWith(category: value));
    });
  }
}

/// @nodoc

class Update implements ExpenseCategoriesEvent {
  const Update(this.category);

  final ExpenseCategory category;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateCopyWith<Update> get copyWith =>
      _$UpdateCopyWithImpl<Update>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Update &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @override
  int get hashCode => Object.hash(runtimeType, category);

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.update(category: $category)';
  }
}

/// @nodoc
abstract mixin class $UpdateCopyWith<$Res>
    implements $ExpenseCategoriesEventCopyWith<$Res> {
  factory $UpdateCopyWith(Update value, $Res Function(Update) _then) =
      _$UpdateCopyWithImpl;
  @useResult
  $Res call({ExpenseCategory category});

  $ExpenseCategoryCopyWith<$Res> get category;
}

/// @nodoc
class _$UpdateCopyWithImpl<$Res> implements $UpdateCopyWith<$Res> {
  _$UpdateCopyWithImpl(this._self, this._then);

  final Update _self;
  final $Res Function(Update) _then;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? category = null,
  }) {
    return _then(Update(
      null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as ExpenseCategory,
    ));
  }

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExpenseCategoryCopyWith<$Res> get category {
    return $ExpenseCategoryCopyWith<$Res>(_self.category, (value) {
      return _then(_self.copyWith(category: value));
    });
  }
}

/// @nodoc

class Delete implements ExpenseCategoriesEvent {
  const Delete(this.id);

  final int id;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteCopyWith<Delete> get copyWith =>
      _$DeleteCopyWithImpl<Delete>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Delete &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeleteCopyWith<$Res>
    implements $ExpenseCategoriesEventCopyWith<$Res> {
  factory $DeleteCopyWith(Delete value, $Res Function(Delete) _then) =
      _$DeleteCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteCopyWithImpl<$Res> implements $DeleteCopyWith<$Res> {
  _$DeleteCopyWithImpl(this._self, this._then);

  final Delete _self;
  final $Res Function(Delete) _then;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(Delete(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class Activate implements ExpenseCategoriesEvent {
  const Activate(this.id);

  final int id;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivateCopyWith<Activate> get copyWith =>
      _$ActivateCopyWithImpl<Activate>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Activate &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.activate(id: $id)';
  }
}

/// @nodoc
abstract mixin class $ActivateCopyWith<$Res>
    implements $ExpenseCategoriesEventCopyWith<$Res> {
  factory $ActivateCopyWith(Activate value, $Res Function(Activate) _then) =
      _$ActivateCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$ActivateCopyWithImpl<$Res> implements $ActivateCopyWith<$Res> {
  _$ActivateCopyWithImpl(this._self, this._then);

  final Activate _self;
  final $Res Function(Activate) _then;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(Activate(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class Deactivate implements ExpenseCategoriesEvent {
  const Deactivate(this.id);

  final int id;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeactivateCopyWith<Deactivate> get copyWith =>
      _$DeactivateCopyWithImpl<Deactivate>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Deactivate &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.deactivate(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeactivateCopyWith<$Res>
    implements $ExpenseCategoriesEventCopyWith<$Res> {
  factory $DeactivateCopyWith(
          Deactivate value, $Res Function(Deactivate) _then) =
      _$DeactivateCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeactivateCopyWithImpl<$Res> implements $DeactivateCopyWith<$Res> {
  _$DeactivateCopyWithImpl(this._self, this._then);

  final Deactivate _self;
  final $Res Function(Deactivate) _then;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(Deactivate(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadParents implements ExpenseCategoriesEvent {
  const LoadParents();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadParents);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.loadParents()';
  }
}

/// @nodoc

class LoadChildren implements ExpenseCategoriesEvent {
  const LoadChildren(this.parentId);

  final int parentId;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadChildrenCopyWith<LoadChildren> get copyWith =>
      _$LoadChildrenCopyWithImpl<LoadChildren>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadChildren &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, parentId);

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.loadChildren(parentId: $parentId)';
  }
}

/// @nodoc
abstract mixin class $LoadChildrenCopyWith<$Res>
    implements $ExpenseCategoriesEventCopyWith<$Res> {
  factory $LoadChildrenCopyWith(
          LoadChildren value, $Res Function(LoadChildren) _then) =
      _$LoadChildrenCopyWithImpl;
  @useResult
  $Res call({int parentId});
}

/// @nodoc
class _$LoadChildrenCopyWithImpl<$Res> implements $LoadChildrenCopyWith<$Res> {
  _$LoadChildrenCopyWithImpl(this._self, this._then);

  final LoadChildren _self;
  final $Res Function(LoadChildren) _then;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? parentId = null,
  }) {
    return _then(LoadChildren(
      null == parentId
          ? _self.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CategoriesReceived implements ExpenseCategoriesEvent {
  const CategoriesReceived(final List<ExpenseCategory> categories)
      : _categories = categories;

  final List<ExpenseCategory> _categories;
  List<ExpenseCategory> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoriesReceivedCopyWith<CategoriesReceived> get copyWith =>
      _$CategoriesReceivedCopyWithImpl<CategoriesReceived>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoriesReceived &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_categories));

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.categoriesReceived(categories: $categories)';
  }
}

/// @nodoc
abstract mixin class $CategoriesReceivedCopyWith<$Res>
    implements $ExpenseCategoriesEventCopyWith<$Res> {
  factory $CategoriesReceivedCopyWith(
          CategoriesReceived value, $Res Function(CategoriesReceived) _then) =
      _$CategoriesReceivedCopyWithImpl;
  @useResult
  $Res call({List<ExpenseCategory> categories});
}

/// @nodoc
class _$CategoriesReceivedCopyWithImpl<$Res>
    implements $CategoriesReceivedCopyWith<$Res> {
  _$CategoriesReceivedCopyWithImpl(this._self, this._then);

  final CategoriesReceived _self;
  final $Res Function(CategoriesReceived) _then;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? categories = null,
  }) {
    return _then(CategoriesReceived(
      null == categories
          ? _self._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<ExpenseCategory>,
    ));
  }
}

/// @nodoc

class StreamFailed implements ExpenseCategoriesEvent {
  const StreamFailed(this.message);

  final String message;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StreamFailedCopyWith<StreamFailed> get copyWith =>
      _$StreamFailedCopyWithImpl<StreamFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StreamFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.streamFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $StreamFailedCopyWith<$Res>
    implements $ExpenseCategoriesEventCopyWith<$Res> {
  factory $StreamFailedCopyWith(
          StreamFailed value, $Res Function(StreamFailed) _then) =
      _$StreamFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$StreamFailedCopyWithImpl<$Res> implements $StreamFailedCopyWith<$Res> {
  _$StreamFailedCopyWithImpl(this._self, this._then);

  final StreamFailed _self;
  final $Res Function(StreamFailed) _then;

  /// Create a copy of ExpenseCategoriesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(StreamFailed(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ClearMessage implements ExpenseCategoriesEvent {
  const ClearMessage();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearMessage);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ExpenseCategoriesEvent.clearMessage()';
  }
}

// dart format on
