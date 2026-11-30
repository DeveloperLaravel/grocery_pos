// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stores_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoresState {
  StoresStatus get status;
  List<Store> get stores;
  List<Store> get activeStores;
  Store? get selectedStore;
  Store? get mainStore;
  int get totalCount;
  int get activeCount;
  bool? get storeNameExists;
  bool? get storeCodeExists;
  bool get isWatching;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of StoresState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StoresStateCopyWith<StoresState> get copyWith =>
      _$StoresStateCopyWithImpl<StoresState>(this as StoresState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StoresState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.stores, stores) &&
            const DeepCollectionEquality()
                .equals(other.activeStores, activeStores) &&
            (identical(other.selectedStore, selectedStore) ||
                other.selectedStore == selectedStore) &&
            (identical(other.mainStore, mainStore) ||
                other.mainStore == mainStore) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.activeCount, activeCount) ||
                other.activeCount == activeCount) &&
            (identical(other.storeNameExists, storeNameExists) ||
                other.storeNameExists == storeNameExists) &&
            (identical(other.storeCodeExists, storeCodeExists) ||
                other.storeCodeExists == storeCodeExists) &&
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
      status,
      const DeepCollectionEquality().hash(stores),
      const DeepCollectionEquality().hash(activeStores),
      selectedStore,
      mainStore,
      totalCount,
      activeCount,
      storeNameExists,
      storeCodeExists,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'StoresState(status: $status, stores: $stores, activeStores: $activeStores, selectedStore: $selectedStore, mainStore: $mainStore, totalCount: $totalCount, activeCount: $activeCount, storeNameExists: $storeNameExists, storeCodeExists: $storeCodeExists, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $StoresStateCopyWith<$Res> {
  factory $StoresStateCopyWith(
          StoresState value, $Res Function(StoresState) _then) =
      _$StoresStateCopyWithImpl;
  @useResult
  $Res call(
      {StoresStatus status,
      List<Store> stores,
      List<Store> activeStores,
      Store? selectedStore,
      Store? mainStore,
      int totalCount,
      int activeCount,
      bool? storeNameExists,
      bool? storeCodeExists,
      bool isWatching,
      String? errorMessage,
      String? successMessage});

  $StoreCopyWith<$Res>? get selectedStore;
  $StoreCopyWith<$Res>? get mainStore;
}

/// @nodoc
class _$StoresStateCopyWithImpl<$Res> implements $StoresStateCopyWith<$Res> {
  _$StoresStateCopyWithImpl(this._self, this._then);

  final StoresState _self;
  final $Res Function(StoresState) _then;

  /// Create a copy of StoresState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? stores = null,
    Object? activeStores = null,
    Object? selectedStore = freezed,
    Object? mainStore = freezed,
    Object? totalCount = null,
    Object? activeCount = null,
    Object? storeNameExists = freezed,
    Object? storeCodeExists = freezed,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as StoresStatus,
      stores: null == stores
          ? _self.stores
          : stores // ignore: cast_nullable_to_non_nullable
              as List<Store>,
      activeStores: null == activeStores
          ? _self.activeStores
          : activeStores // ignore: cast_nullable_to_non_nullable
              as List<Store>,
      selectedStore: freezed == selectedStore
          ? _self.selectedStore
          : selectedStore // ignore: cast_nullable_to_non_nullable
              as Store?,
      mainStore: freezed == mainStore
          ? _self.mainStore
          : mainStore // ignore: cast_nullable_to_non_nullable
              as Store?,
      totalCount: null == totalCount
          ? _self.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      activeCount: null == activeCount
          ? _self.activeCount
          : activeCount // ignore: cast_nullable_to_non_nullable
              as int,
      storeNameExists: freezed == storeNameExists
          ? _self.storeNameExists
          : storeNameExists // ignore: cast_nullable_to_non_nullable
              as bool?,
      storeCodeExists: freezed == storeCodeExists
          ? _self.storeCodeExists
          : storeCodeExists // ignore: cast_nullable_to_non_nullable
              as bool?,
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

  /// Create a copy of StoresState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StoreCopyWith<$Res>? get selectedStore {
    if (_self.selectedStore == null) {
      return null;
    }

    return $StoreCopyWith<$Res>(_self.selectedStore!, (value) {
      return _then(_self.copyWith(selectedStore: value));
    });
  }

  /// Create a copy of StoresState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StoreCopyWith<$Res>? get mainStore {
    if (_self.mainStore == null) {
      return null;
    }

    return $StoreCopyWith<$Res>(_self.mainStore!, (value) {
      return _then(_self.copyWith(mainStore: value));
    });
  }
}

/// Adds pattern-matching-related methods to [StoresState].
extension StoresStatePatterns on StoresState {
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
    TResult Function(_StoresState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StoresState() when $default != null:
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
    TResult Function(_StoresState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StoresState():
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
    TResult? Function(_StoresState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StoresState() when $default != null:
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
            StoresStatus status,
            List<Store> stores,
            List<Store> activeStores,
            Store? selectedStore,
            Store? mainStore,
            int totalCount,
            int activeCount,
            bool? storeNameExists,
            bool? storeCodeExists,
            bool isWatching,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StoresState() when $default != null:
        return $default(
            _that.status,
            _that.stores,
            _that.activeStores,
            _that.selectedStore,
            _that.mainStore,
            _that.totalCount,
            _that.activeCount,
            _that.storeNameExists,
            _that.storeCodeExists,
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
            StoresStatus status,
            List<Store> stores,
            List<Store> activeStores,
            Store? selectedStore,
            Store? mainStore,
            int totalCount,
            int activeCount,
            bool? storeNameExists,
            bool? storeCodeExists,
            bool isWatching,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StoresState():
        return $default(
            _that.status,
            _that.stores,
            _that.activeStores,
            _that.selectedStore,
            _that.mainStore,
            _that.totalCount,
            _that.activeCount,
            _that.storeNameExists,
            _that.storeCodeExists,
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
            StoresStatus status,
            List<Store> stores,
            List<Store> activeStores,
            Store? selectedStore,
            Store? mainStore,
            int totalCount,
            int activeCount,
            bool? storeNameExists,
            bool? storeCodeExists,
            bool isWatching,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StoresState() when $default != null:
        return $default(
            _that.status,
            _that.stores,
            _that.activeStores,
            _that.selectedStore,
            _that.mainStore,
            _that.totalCount,
            _that.activeCount,
            _that.storeNameExists,
            _that.storeCodeExists,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StoresState extends StoresState {
  const _StoresState(
      {this.status = StoresStatus.initial,
      final List<Store> stores = const [],
      final List<Store> activeStores = const [],
      this.selectedStore,
      this.mainStore,
      this.totalCount = 0,
      this.activeCount = 0,
      this.storeNameExists,
      this.storeCodeExists,
      this.isWatching = false,
      this.errorMessage,
      this.successMessage})
      : _stores = stores,
        _activeStores = activeStores,
        super._();

  @override
  @JsonKey()
  final StoresStatus status;
  final List<Store> _stores;
  @override
  @JsonKey()
  List<Store> get stores {
    if (_stores is EqualUnmodifiableListView) return _stores;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stores);
  }

  final List<Store> _activeStores;
  @override
  @JsonKey()
  List<Store> get activeStores {
    if (_activeStores is EqualUnmodifiableListView) return _activeStores;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeStores);
  }

  @override
  final Store? selectedStore;
  @override
  final Store? mainStore;
  @override
  @JsonKey()
  final int totalCount;
  @override
  @JsonKey()
  final int activeCount;
  @override
  final bool? storeNameExists;
  @override
  final bool? storeCodeExists;
  @override
  @JsonKey()
  final bool isWatching;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of StoresState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StoresStateCopyWith<_StoresState> get copyWith =>
      __$StoresStateCopyWithImpl<_StoresState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StoresState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._stores, _stores) &&
            const DeepCollectionEquality()
                .equals(other._activeStores, _activeStores) &&
            (identical(other.selectedStore, selectedStore) ||
                other.selectedStore == selectedStore) &&
            (identical(other.mainStore, mainStore) ||
                other.mainStore == mainStore) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.activeCount, activeCount) ||
                other.activeCount == activeCount) &&
            (identical(other.storeNameExists, storeNameExists) ||
                other.storeNameExists == storeNameExists) &&
            (identical(other.storeCodeExists, storeCodeExists) ||
                other.storeCodeExists == storeCodeExists) &&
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
      status,
      const DeepCollectionEquality().hash(_stores),
      const DeepCollectionEquality().hash(_activeStores),
      selectedStore,
      mainStore,
      totalCount,
      activeCount,
      storeNameExists,
      storeCodeExists,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'StoresState(status: $status, stores: $stores, activeStores: $activeStores, selectedStore: $selectedStore, mainStore: $mainStore, totalCount: $totalCount, activeCount: $activeCount, storeNameExists: $storeNameExists, storeCodeExists: $storeCodeExists, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$StoresStateCopyWith<$Res>
    implements $StoresStateCopyWith<$Res> {
  factory _$StoresStateCopyWith(
          _StoresState value, $Res Function(_StoresState) _then) =
      __$StoresStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {StoresStatus status,
      List<Store> stores,
      List<Store> activeStores,
      Store? selectedStore,
      Store? mainStore,
      int totalCount,
      int activeCount,
      bool? storeNameExists,
      bool? storeCodeExists,
      bool isWatching,
      String? errorMessage,
      String? successMessage});

  @override
  $StoreCopyWith<$Res>? get selectedStore;
  @override
  $StoreCopyWith<$Res>? get mainStore;
}

/// @nodoc
class __$StoresStateCopyWithImpl<$Res> implements _$StoresStateCopyWith<$Res> {
  __$StoresStateCopyWithImpl(this._self, this._then);

  final _StoresState _self;
  final $Res Function(_StoresState) _then;

  /// Create a copy of StoresState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? stores = null,
    Object? activeStores = null,
    Object? selectedStore = freezed,
    Object? mainStore = freezed,
    Object? totalCount = null,
    Object? activeCount = null,
    Object? storeNameExists = freezed,
    Object? storeCodeExists = freezed,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_StoresState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as StoresStatus,
      stores: null == stores
          ? _self._stores
          : stores // ignore: cast_nullable_to_non_nullable
              as List<Store>,
      activeStores: null == activeStores
          ? _self._activeStores
          : activeStores // ignore: cast_nullable_to_non_nullable
              as List<Store>,
      selectedStore: freezed == selectedStore
          ? _self.selectedStore
          : selectedStore // ignore: cast_nullable_to_non_nullable
              as Store?,
      mainStore: freezed == mainStore
          ? _self.mainStore
          : mainStore // ignore: cast_nullable_to_non_nullable
              as Store?,
      totalCount: null == totalCount
          ? _self.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      activeCount: null == activeCount
          ? _self.activeCount
          : activeCount // ignore: cast_nullable_to_non_nullable
              as int,
      storeNameExists: freezed == storeNameExists
          ? _self.storeNameExists
          : storeNameExists // ignore: cast_nullable_to_non_nullable
              as bool?,
      storeCodeExists: freezed == storeCodeExists
          ? _self.storeCodeExists
          : storeCodeExists // ignore: cast_nullable_to_non_nullable
              as bool?,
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

  /// Create a copy of StoresState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StoreCopyWith<$Res>? get selectedStore {
    if (_self.selectedStore == null) {
      return null;
    }

    return $StoreCopyWith<$Res>(_self.selectedStore!, (value) {
      return _then(_self.copyWith(selectedStore: value));
    });
  }

  /// Create a copy of StoresState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StoreCopyWith<$Res>? get mainStore {
    if (_self.mainStore == null) {
      return null;
    }

    return $StoreCopyWith<$Res>(_self.mainStore!, (value) {
      return _then(_self.copyWith(mainStore: value));
    });
  }
}

// dart format on
