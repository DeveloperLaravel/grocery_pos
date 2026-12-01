// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_counts_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockCountsState {
  List<StockCount> get counts;
  StockCount? get selectedCount;
  List<StockCountItem> get items;
  StockCountItem? get selectedItem;
  int get totalItems;
  int get countedItems;
  int get pendingItems;
  bool get isLoading;
  bool get isSaving;
  bool get isDeleting;
  bool get isWatching;
  bool get isSuccess;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of StockCountsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockCountsStateCopyWith<StockCountsState> get copyWith =>
      _$StockCountsStateCopyWithImpl<StockCountsState>(
          this as StockCountsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockCountsState &&
            const DeepCollectionEquality().equals(other.counts, counts) &&
            (identical(other.selectedCount, selectedCount) ||
                other.selectedCount == selectedCount) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.selectedItem, selectedItem) ||
                other.selectedItem == selectedItem) &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.countedItems, countedItems) ||
                other.countedItems == countedItems) &&
            (identical(other.pendingItems, pendingItems) ||
                other.pendingItems == pendingItems) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(counts),
      selectedCount,
      const DeepCollectionEquality().hash(items),
      selectedItem,
      totalItems,
      countedItems,
      pendingItems,
      isLoading,
      isSaving,
      isDeleting,
      isWatching,
      isSuccess,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'StockCountsState(counts: $counts, selectedCount: $selectedCount, items: $items, selectedItem: $selectedItem, totalItems: $totalItems, countedItems: $countedItems, pendingItems: $pendingItems, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isWatching: $isWatching, isSuccess: $isSuccess, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $StockCountsStateCopyWith<$Res> {
  factory $StockCountsStateCopyWith(
          StockCountsState value, $Res Function(StockCountsState) _then) =
      _$StockCountsStateCopyWithImpl;
  @useResult
  $Res call(
      {List<StockCount> counts,
      StockCount? selectedCount,
      List<StockCountItem> items,
      StockCountItem? selectedItem,
      int totalItems,
      int countedItems,
      int pendingItems,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isWatching,
      bool isSuccess,
      String? errorMessage,
      String? successMessage});

  $StockCountCopyWith<$Res>? get selectedCount;
  $StockCountItemCopyWith<$Res>? get selectedItem;
}

/// @nodoc
class _$StockCountsStateCopyWithImpl<$Res>
    implements $StockCountsStateCopyWith<$Res> {
  _$StockCountsStateCopyWithImpl(this._self, this._then);

  final StockCountsState _self;
  final $Res Function(StockCountsState) _then;

  /// Create a copy of StockCountsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? counts = null,
    Object? selectedCount = freezed,
    Object? items = null,
    Object? selectedItem = freezed,
    Object? totalItems = null,
    Object? countedItems = null,
    Object? pendingItems = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isWatching = null,
    Object? isSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      counts: null == counts
          ? _self.counts
          : counts // ignore: cast_nullable_to_non_nullable
              as List<StockCount>,
      selectedCount: freezed == selectedCount
          ? _self.selectedCount
          : selectedCount // ignore: cast_nullable_to_non_nullable
              as StockCount?,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<StockCountItem>,
      selectedItem: freezed == selectedItem
          ? _self.selectedItem
          : selectedItem // ignore: cast_nullable_to_non_nullable
              as StockCountItem?,
      totalItems: null == totalItems
          ? _self.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int,
      countedItems: null == countedItems
          ? _self.countedItems
          : countedItems // ignore: cast_nullable_to_non_nullable
              as int,
      pendingItems: null == pendingItems
          ? _self.pendingItems
          : pendingItems // ignore: cast_nullable_to_non_nullable
              as int,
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
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of StockCountsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockCountCopyWith<$Res>? get selectedCount {
    if (_self.selectedCount == null) {
      return null;
    }

    return $StockCountCopyWith<$Res>(_self.selectedCount!, (value) {
      return _then(_self.copyWith(selectedCount: value));
    });
  }

  /// Create a copy of StockCountsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockCountItemCopyWith<$Res>? get selectedItem {
    if (_self.selectedItem == null) {
      return null;
    }

    return $StockCountItemCopyWith<$Res>(_self.selectedItem!, (value) {
      return _then(_self.copyWith(selectedItem: value));
    });
  }
}

/// Adds pattern-matching-related methods to [StockCountsState].
extension StockCountsStatePatterns on StockCountsState {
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
    TResult Function(_StockCountsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockCountsState() when $default != null:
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
    TResult Function(_StockCountsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountsState():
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
    TResult? Function(_StockCountsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountsState() when $default != null:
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
            List<StockCount> counts,
            StockCount? selectedCount,
            List<StockCountItem> items,
            StockCountItem? selectedItem,
            int totalItems,
            int countedItems,
            int pendingItems,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isWatching,
            bool isSuccess,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockCountsState() when $default != null:
        return $default(
            _that.counts,
            _that.selectedCount,
            _that.items,
            _that.selectedItem,
            _that.totalItems,
            _that.countedItems,
            _that.pendingItems,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isWatching,
            _that.isSuccess,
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
            List<StockCount> counts,
            StockCount? selectedCount,
            List<StockCountItem> items,
            StockCountItem? selectedItem,
            int totalItems,
            int countedItems,
            int pendingItems,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isWatching,
            bool isSuccess,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountsState():
        return $default(
            _that.counts,
            _that.selectedCount,
            _that.items,
            _that.selectedItem,
            _that.totalItems,
            _that.countedItems,
            _that.pendingItems,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isWatching,
            _that.isSuccess,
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
            List<StockCount> counts,
            StockCount? selectedCount,
            List<StockCountItem> items,
            StockCountItem? selectedItem,
            int totalItems,
            int countedItems,
            int pendingItems,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isWatching,
            bool isSuccess,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockCountsState() when $default != null:
        return $default(
            _that.counts,
            _that.selectedCount,
            _that.items,
            _that.selectedItem,
            _that.totalItems,
            _that.countedItems,
            _that.pendingItems,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isWatching,
            _that.isSuccess,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StockCountsState extends StockCountsState {
  const _StockCountsState(
      {final List<StockCount> counts = const [],
      this.selectedCount,
      final List<StockCountItem> items = const [],
      this.selectedItem,
      this.totalItems = 0,
      this.countedItems = 0,
      this.pendingItems = 0,
      this.isLoading = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.isWatching = false,
      this.isSuccess = false,
      this.errorMessage,
      this.successMessage})
      : _counts = counts,
        _items = items,
        super._();

  final List<StockCount> _counts;
  @override
  @JsonKey()
  List<StockCount> get counts {
    if (_counts is EqualUnmodifiableListView) return _counts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_counts);
  }

  @override
  final StockCount? selectedCount;
  final List<StockCountItem> _items;
  @override
  @JsonKey()
  List<StockCountItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final StockCountItem? selectedItem;
  @override
  @JsonKey()
  final int totalItems;
  @override
  @JsonKey()
  final int countedItems;
  @override
  @JsonKey()
  final int pendingItems;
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
  @JsonKey()
  final bool isSuccess;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of StockCountsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockCountsStateCopyWith<_StockCountsState> get copyWith =>
      __$StockCountsStateCopyWithImpl<_StockCountsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockCountsState &&
            const DeepCollectionEquality().equals(other._counts, _counts) &&
            (identical(other.selectedCount, selectedCount) ||
                other.selectedCount == selectedCount) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.selectedItem, selectedItem) ||
                other.selectedItem == selectedItem) &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.countedItems, countedItems) ||
                other.countedItems == countedItems) &&
            (identical(other.pendingItems, pendingItems) ||
                other.pendingItems == pendingItems) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_counts),
      selectedCount,
      const DeepCollectionEquality().hash(_items),
      selectedItem,
      totalItems,
      countedItems,
      pendingItems,
      isLoading,
      isSaving,
      isDeleting,
      isWatching,
      isSuccess,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'StockCountsState(counts: $counts, selectedCount: $selectedCount, items: $items, selectedItem: $selectedItem, totalItems: $totalItems, countedItems: $countedItems, pendingItems: $pendingItems, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isWatching: $isWatching, isSuccess: $isSuccess, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$StockCountsStateCopyWith<$Res>
    implements $StockCountsStateCopyWith<$Res> {
  factory _$StockCountsStateCopyWith(
          _StockCountsState value, $Res Function(_StockCountsState) _then) =
      __$StockCountsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<StockCount> counts,
      StockCount? selectedCount,
      List<StockCountItem> items,
      StockCountItem? selectedItem,
      int totalItems,
      int countedItems,
      int pendingItems,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isWatching,
      bool isSuccess,
      String? errorMessage,
      String? successMessage});

  @override
  $StockCountCopyWith<$Res>? get selectedCount;
  @override
  $StockCountItemCopyWith<$Res>? get selectedItem;
}

/// @nodoc
class __$StockCountsStateCopyWithImpl<$Res>
    implements _$StockCountsStateCopyWith<$Res> {
  __$StockCountsStateCopyWithImpl(this._self, this._then);

  final _StockCountsState _self;
  final $Res Function(_StockCountsState) _then;

  /// Create a copy of StockCountsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? counts = null,
    Object? selectedCount = freezed,
    Object? items = null,
    Object? selectedItem = freezed,
    Object? totalItems = null,
    Object? countedItems = null,
    Object? pendingItems = null,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isWatching = null,
    Object? isSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_StockCountsState(
      counts: null == counts
          ? _self._counts
          : counts // ignore: cast_nullable_to_non_nullable
              as List<StockCount>,
      selectedCount: freezed == selectedCount
          ? _self.selectedCount
          : selectedCount // ignore: cast_nullable_to_non_nullable
              as StockCount?,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<StockCountItem>,
      selectedItem: freezed == selectedItem
          ? _self.selectedItem
          : selectedItem // ignore: cast_nullable_to_non_nullable
              as StockCountItem?,
      totalItems: null == totalItems
          ? _self.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int,
      countedItems: null == countedItems
          ? _self.countedItems
          : countedItems // ignore: cast_nullable_to_non_nullable
              as int,
      pendingItems: null == pendingItems
          ? _self.pendingItems
          : pendingItems // ignore: cast_nullable_to_non_nullable
              as int,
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
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of StockCountsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockCountCopyWith<$Res>? get selectedCount {
    if (_self.selectedCount == null) {
      return null;
    }

    return $StockCountCopyWith<$Res>(_self.selectedCount!, (value) {
      return _then(_self.copyWith(selectedCount: value));
    });
  }

  /// Create a copy of StockCountsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockCountItemCopyWith<$Res>? get selectedItem {
    if (_self.selectedItem == null) {
      return null;
    }

    return $StockCountItemCopyWith<$Res>(_self.selectedItem!, (value) {
      return _then(_self.copyWith(selectedItem: value));
    });
  }
}

// dart format on
