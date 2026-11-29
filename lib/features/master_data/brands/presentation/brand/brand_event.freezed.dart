// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'brand_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BrandEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BrandEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BrandEvent()';
  }
}

/// @nodoc
class $BrandEventCopyWith<$Res> {
  $BrandEventCopyWith(BrandEvent _, $Res Function(BrandEvent) __);
}

/// Adds pattern-matching-related methods to [BrandEvent].
extension BrandEventPatterns on BrandEvent {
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
    TResult Function(BrandLoadRequested value)? loadRequested,
    TResult Function(BrandWatchRequested value)? watchRequested,
    TResult Function(BrandGetByIdRequested value)? getByIdRequested,
    TResult Function(BrandBrandsUpdated value)? brandsUpdated,
    TResult Function(BrandWatchFailed value)? watchFailed,
    TResult Function(BrandCreateRequested value)? createRequested,
    TResult Function(BrandUpdateRequested value)? updateRequested,
    TResult Function(BrandDeleteRequested value)? deleteRequested,
    TResult Function(BrandSearchChanged value)? searchChanged,
    TResult Function(BrandClearMessages value)? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case BrandLoadRequested() when loadRequested != null:
        return loadRequested(_that);
      case BrandWatchRequested() when watchRequested != null:
        return watchRequested(_that);
      case BrandGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that);
      case BrandBrandsUpdated() when brandsUpdated != null:
        return brandsUpdated(_that);
      case BrandWatchFailed() when watchFailed != null:
        return watchFailed(_that);
      case BrandCreateRequested() when createRequested != null:
        return createRequested(_that);
      case BrandUpdateRequested() when updateRequested != null:
        return updateRequested(_that);
      case BrandDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that);
      case BrandSearchChanged() when searchChanged != null:
        return searchChanged(_that);
      case BrandClearMessages() when clearMessages != null:
        return clearMessages(_that);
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
    required TResult Function(BrandLoadRequested value) loadRequested,
    required TResult Function(BrandWatchRequested value) watchRequested,
    required TResult Function(BrandGetByIdRequested value) getByIdRequested,
    required TResult Function(BrandBrandsUpdated value) brandsUpdated,
    required TResult Function(BrandWatchFailed value) watchFailed,
    required TResult Function(BrandCreateRequested value) createRequested,
    required TResult Function(BrandUpdateRequested value) updateRequested,
    required TResult Function(BrandDeleteRequested value) deleteRequested,
    required TResult Function(BrandSearchChanged value) searchChanged,
    required TResult Function(BrandClearMessages value) clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case BrandLoadRequested():
        return loadRequested(_that);
      case BrandWatchRequested():
        return watchRequested(_that);
      case BrandGetByIdRequested():
        return getByIdRequested(_that);
      case BrandBrandsUpdated():
        return brandsUpdated(_that);
      case BrandWatchFailed():
        return watchFailed(_that);
      case BrandCreateRequested():
        return createRequested(_that);
      case BrandUpdateRequested():
        return updateRequested(_that);
      case BrandDeleteRequested():
        return deleteRequested(_that);
      case BrandSearchChanged():
        return searchChanged(_that);
      case BrandClearMessages():
        return clearMessages(_that);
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
    TResult? Function(BrandLoadRequested value)? loadRequested,
    TResult? Function(BrandWatchRequested value)? watchRequested,
    TResult? Function(BrandGetByIdRequested value)? getByIdRequested,
    TResult? Function(BrandBrandsUpdated value)? brandsUpdated,
    TResult? Function(BrandWatchFailed value)? watchFailed,
    TResult? Function(BrandCreateRequested value)? createRequested,
    TResult? Function(BrandUpdateRequested value)? updateRequested,
    TResult? Function(BrandDeleteRequested value)? deleteRequested,
    TResult? Function(BrandSearchChanged value)? searchChanged,
    TResult? Function(BrandClearMessages value)? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case BrandLoadRequested() when loadRequested != null:
        return loadRequested(_that);
      case BrandWatchRequested() when watchRequested != null:
        return watchRequested(_that);
      case BrandGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that);
      case BrandBrandsUpdated() when brandsUpdated != null:
        return brandsUpdated(_that);
      case BrandWatchFailed() when watchFailed != null:
        return watchFailed(_that);
      case BrandCreateRequested() when createRequested != null:
        return createRequested(_that);
      case BrandUpdateRequested() when updateRequested != null:
        return updateRequested(_that);
      case BrandDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that);
      case BrandSearchChanged() when searchChanged != null:
        return searchChanged(_that);
      case BrandClearMessages() when clearMessages != null:
        return clearMessages(_that);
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
    TResult Function(List<Brand> brands)? brandsUpdated,
    TResult Function(String message)? watchFailed,
    TResult Function(Brand brand)? createRequested,
    TResult Function(Brand brand)? updateRequested,
    TResult Function(int id)? deleteRequested,
    TResult Function(String query)? searchChanged,
    TResult Function()? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case BrandLoadRequested() when loadRequested != null:
        return loadRequested();
      case BrandWatchRequested() when watchRequested != null:
        return watchRequested();
      case BrandGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that.id);
      case BrandBrandsUpdated() when brandsUpdated != null:
        return brandsUpdated(_that.brands);
      case BrandWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case BrandCreateRequested() when createRequested != null:
        return createRequested(_that.brand);
      case BrandUpdateRequested() when updateRequested != null:
        return updateRequested(_that.brand);
      case BrandDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that.id);
      case BrandSearchChanged() when searchChanged != null:
        return searchChanged(_that.query);
      case BrandClearMessages() when clearMessages != null:
        return clearMessages();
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
    required TResult Function(List<Brand> brands) brandsUpdated,
    required TResult Function(String message) watchFailed,
    required TResult Function(Brand brand) createRequested,
    required TResult Function(Brand brand) updateRequested,
    required TResult Function(int id) deleteRequested,
    required TResult Function(String query) searchChanged,
    required TResult Function() clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case BrandLoadRequested():
        return loadRequested();
      case BrandWatchRequested():
        return watchRequested();
      case BrandGetByIdRequested():
        return getByIdRequested(_that.id);
      case BrandBrandsUpdated():
        return brandsUpdated(_that.brands);
      case BrandWatchFailed():
        return watchFailed(_that.message);
      case BrandCreateRequested():
        return createRequested(_that.brand);
      case BrandUpdateRequested():
        return updateRequested(_that.brand);
      case BrandDeleteRequested():
        return deleteRequested(_that.id);
      case BrandSearchChanged():
        return searchChanged(_that.query);
      case BrandClearMessages():
        return clearMessages();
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
    TResult? Function(List<Brand> brands)? brandsUpdated,
    TResult? Function(String message)? watchFailed,
    TResult? Function(Brand brand)? createRequested,
    TResult? Function(Brand brand)? updateRequested,
    TResult? Function(int id)? deleteRequested,
    TResult? Function(String query)? searchChanged,
    TResult? Function()? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case BrandLoadRequested() when loadRequested != null:
        return loadRequested();
      case BrandWatchRequested() when watchRequested != null:
        return watchRequested();
      case BrandGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that.id);
      case BrandBrandsUpdated() when brandsUpdated != null:
        return brandsUpdated(_that.brands);
      case BrandWatchFailed() when watchFailed != null:
        return watchFailed(_that.message);
      case BrandCreateRequested() when createRequested != null:
        return createRequested(_that.brand);
      case BrandUpdateRequested() when updateRequested != null:
        return updateRequested(_that.brand);
      case BrandDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that.id);
      case BrandSearchChanged() when searchChanged != null:
        return searchChanged(_that.query);
      case BrandClearMessages() when clearMessages != null:
        return clearMessages();
      case _:
        return null;
    }
  }
}

/// @nodoc

class BrandLoadRequested implements BrandEvent {
  const BrandLoadRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BrandLoadRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BrandEvent.loadRequested()';
  }
}

/// @nodoc

class BrandWatchRequested implements BrandEvent {
  const BrandWatchRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BrandWatchRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BrandEvent.watchRequested()';
  }
}

/// @nodoc

class BrandGetByIdRequested implements BrandEvent {
  const BrandGetByIdRequested(this.id);

  final int id;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BrandGetByIdRequestedCopyWith<BrandGetByIdRequested> get copyWith =>
      _$BrandGetByIdRequestedCopyWithImpl<BrandGetByIdRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BrandGetByIdRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'BrandEvent.getByIdRequested(id: $id)';
  }
}

/// @nodoc
abstract mixin class $BrandGetByIdRequestedCopyWith<$Res>
    implements $BrandEventCopyWith<$Res> {
  factory $BrandGetByIdRequestedCopyWith(BrandGetByIdRequested value,
          $Res Function(BrandGetByIdRequested) _then) =
      _$BrandGetByIdRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$BrandGetByIdRequestedCopyWithImpl<$Res>
    implements $BrandGetByIdRequestedCopyWith<$Res> {
  _$BrandGetByIdRequestedCopyWithImpl(this._self, this._then);

  final BrandGetByIdRequested _self;
  final $Res Function(BrandGetByIdRequested) _then;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(BrandGetByIdRequested(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class BrandBrandsUpdated implements BrandEvent {
  const BrandBrandsUpdated(final List<Brand> brands) : _brands = brands;

  final List<Brand> _brands;
  List<Brand> get brands {
    if (_brands is EqualUnmodifiableListView) return _brands;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_brands);
  }

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BrandBrandsUpdatedCopyWith<BrandBrandsUpdated> get copyWith =>
      _$BrandBrandsUpdatedCopyWithImpl<BrandBrandsUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BrandBrandsUpdated &&
            const DeepCollectionEquality().equals(other._brands, _brands));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_brands));

  @override
  String toString() {
    return 'BrandEvent.brandsUpdated(brands: $brands)';
  }
}

/// @nodoc
abstract mixin class $BrandBrandsUpdatedCopyWith<$Res>
    implements $BrandEventCopyWith<$Res> {
  factory $BrandBrandsUpdatedCopyWith(
          BrandBrandsUpdated value, $Res Function(BrandBrandsUpdated) _then) =
      _$BrandBrandsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<Brand> brands});
}

/// @nodoc
class _$BrandBrandsUpdatedCopyWithImpl<$Res>
    implements $BrandBrandsUpdatedCopyWith<$Res> {
  _$BrandBrandsUpdatedCopyWithImpl(this._self, this._then);

  final BrandBrandsUpdated _self;
  final $Res Function(BrandBrandsUpdated) _then;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? brands = null,
  }) {
    return _then(BrandBrandsUpdated(
      null == brands
          ? _self._brands
          : brands // ignore: cast_nullable_to_non_nullable
              as List<Brand>,
    ));
  }
}

/// @nodoc

class BrandWatchFailed implements BrandEvent {
  const BrandWatchFailed(this.message);

  final String message;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BrandWatchFailedCopyWith<BrandWatchFailed> get copyWith =>
      _$BrandWatchFailedCopyWithImpl<BrandWatchFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BrandWatchFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'BrandEvent.watchFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $BrandWatchFailedCopyWith<$Res>
    implements $BrandEventCopyWith<$Res> {
  factory $BrandWatchFailedCopyWith(
          BrandWatchFailed value, $Res Function(BrandWatchFailed) _then) =
      _$BrandWatchFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$BrandWatchFailedCopyWithImpl<$Res>
    implements $BrandWatchFailedCopyWith<$Res> {
  _$BrandWatchFailedCopyWithImpl(this._self, this._then);

  final BrandWatchFailed _self;
  final $Res Function(BrandWatchFailed) _then;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(BrandWatchFailed(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class BrandCreateRequested implements BrandEvent {
  const BrandCreateRequested(this.brand);

  final Brand brand;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BrandCreateRequestedCopyWith<BrandCreateRequested> get copyWith =>
      _$BrandCreateRequestedCopyWithImpl<BrandCreateRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BrandCreateRequested &&
            (identical(other.brand, brand) || other.brand == brand));
  }

  @override
  int get hashCode => Object.hash(runtimeType, brand);

  @override
  String toString() {
    return 'BrandEvent.createRequested(brand: $brand)';
  }
}

/// @nodoc
abstract mixin class $BrandCreateRequestedCopyWith<$Res>
    implements $BrandEventCopyWith<$Res> {
  factory $BrandCreateRequestedCopyWith(BrandCreateRequested value,
          $Res Function(BrandCreateRequested) _then) =
      _$BrandCreateRequestedCopyWithImpl;
  @useResult
  $Res call({Brand brand});
}

/// @nodoc
class _$BrandCreateRequestedCopyWithImpl<$Res>
    implements $BrandCreateRequestedCopyWith<$Res> {
  _$BrandCreateRequestedCopyWithImpl(this._self, this._then);

  final BrandCreateRequested _self;
  final $Res Function(BrandCreateRequested) _then;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? brand = null,
  }) {
    return _then(BrandCreateRequested(
      null == brand
          ? _self.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as Brand,
    ));
  }
}

/// @nodoc

class BrandUpdateRequested implements BrandEvent {
  const BrandUpdateRequested(this.brand);

  final Brand brand;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BrandUpdateRequestedCopyWith<BrandUpdateRequested> get copyWith =>
      _$BrandUpdateRequestedCopyWithImpl<BrandUpdateRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BrandUpdateRequested &&
            (identical(other.brand, brand) || other.brand == brand));
  }

  @override
  int get hashCode => Object.hash(runtimeType, brand);

  @override
  String toString() {
    return 'BrandEvent.updateRequested(brand: $brand)';
  }
}

/// @nodoc
abstract mixin class $BrandUpdateRequestedCopyWith<$Res>
    implements $BrandEventCopyWith<$Res> {
  factory $BrandUpdateRequestedCopyWith(BrandUpdateRequested value,
          $Res Function(BrandUpdateRequested) _then) =
      _$BrandUpdateRequestedCopyWithImpl;
  @useResult
  $Res call({Brand brand});
}

/// @nodoc
class _$BrandUpdateRequestedCopyWithImpl<$Res>
    implements $BrandUpdateRequestedCopyWith<$Res> {
  _$BrandUpdateRequestedCopyWithImpl(this._self, this._then);

  final BrandUpdateRequested _self;
  final $Res Function(BrandUpdateRequested) _then;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? brand = null,
  }) {
    return _then(BrandUpdateRequested(
      null == brand
          ? _self.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as Brand,
    ));
  }
}

/// @nodoc

class BrandDeleteRequested implements BrandEvent {
  const BrandDeleteRequested(this.id);

  final int id;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BrandDeleteRequestedCopyWith<BrandDeleteRequested> get copyWith =>
      _$BrandDeleteRequestedCopyWithImpl<BrandDeleteRequested>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BrandDeleteRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'BrandEvent.deleteRequested(id: $id)';
  }
}

/// @nodoc
abstract mixin class $BrandDeleteRequestedCopyWith<$Res>
    implements $BrandEventCopyWith<$Res> {
  factory $BrandDeleteRequestedCopyWith(BrandDeleteRequested value,
          $Res Function(BrandDeleteRequested) _then) =
      _$BrandDeleteRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$BrandDeleteRequestedCopyWithImpl<$Res>
    implements $BrandDeleteRequestedCopyWith<$Res> {
  _$BrandDeleteRequestedCopyWithImpl(this._self, this._then);

  final BrandDeleteRequested _self;
  final $Res Function(BrandDeleteRequested) _then;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(BrandDeleteRequested(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class BrandSearchChanged implements BrandEvent {
  const BrandSearchChanged(this.query);

  final String query;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BrandSearchChangedCopyWith<BrandSearchChanged> get copyWith =>
      _$BrandSearchChangedCopyWithImpl<BrandSearchChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BrandSearchChanged &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  @override
  String toString() {
    return 'BrandEvent.searchChanged(query: $query)';
  }
}

/// @nodoc
abstract mixin class $BrandSearchChangedCopyWith<$Res>
    implements $BrandEventCopyWith<$Res> {
  factory $BrandSearchChangedCopyWith(
          BrandSearchChanged value, $Res Function(BrandSearchChanged) _then) =
      _$BrandSearchChangedCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class _$BrandSearchChangedCopyWithImpl<$Res>
    implements $BrandSearchChangedCopyWith<$Res> {
  _$BrandSearchChangedCopyWithImpl(this._self, this._then);

  final BrandSearchChanged _self;
  final $Res Function(BrandSearchChanged) _then;

  /// Create a copy of BrandEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(BrandSearchChanged(
      null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class BrandClearMessages implements BrandEvent {
  const BrandClearMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BrandClearMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BrandEvent.clearMessages()';
  }
}

// dart format on
