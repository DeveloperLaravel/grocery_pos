// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_items_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnItemsState {
  List<ReturnItemEntity> get items;
  ReturnItemEntity? get selectedItem;
  bool get isLoading;
  bool get isSaving;
  bool get isDeleting;
  bool get isProcessing;
  int get itemsCount;
  double get totalQuantity;
  double get totalBaseQuantity;
  double get totalAmount;
  double get previouslyReturnedQuantity;
  double get availableQuantity;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of ReturnItemsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnItemsStateCopyWith<ReturnItemsState> get copyWith =>
      _$ReturnItemsStateCopyWithImpl<ReturnItemsState>(
          this as ReturnItemsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnItemsState &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.selectedItem, selectedItem) ||
                other.selectedItem == selectedItem) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isProcessing, isProcessing) ||
                other.isProcessing == isProcessing) &&
            (identical(other.itemsCount, itemsCount) ||
                other.itemsCount == itemsCount) &&
            (identical(other.totalQuantity, totalQuantity) ||
                other.totalQuantity == totalQuantity) &&
            (identical(other.totalBaseQuantity, totalBaseQuantity) ||
                other.totalBaseQuantity == totalBaseQuantity) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.previouslyReturnedQuantity,
                    previouslyReturnedQuantity) ||
                other.previouslyReturnedQuantity ==
                    previouslyReturnedQuantity) &&
            (identical(other.availableQuantity, availableQuantity) ||
                other.availableQuantity == availableQuantity) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(items),
      selectedItem,
      isLoading,
      isSaving,
      isDeleting,
      isProcessing,
      itemsCount,
      totalQuantity,
      totalBaseQuantity,
      totalAmount,
      previouslyReturnedQuantity,
      availableQuantity,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'ReturnItemsState(items: $items, selectedItem: $selectedItem, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isProcessing: $isProcessing, itemsCount: $itemsCount, totalQuantity: $totalQuantity, totalBaseQuantity: $totalBaseQuantity, totalAmount: $totalAmount, previouslyReturnedQuantity: $previouslyReturnedQuantity, availableQuantity: $availableQuantity, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $ReturnItemsStateCopyWith<$Res> {
  factory $ReturnItemsStateCopyWith(
          ReturnItemsState value, $Res Function(ReturnItemsState) _then) =
      _$ReturnItemsStateCopyWithImpl;
  @useResult
  $Res call(
      {List<ReturnItemEntity> items,
      ReturnItemEntity? selectedItem,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isProcessing,
      int itemsCount,
      double totalQuantity,
      double totalBaseQuantity,
      double totalAmount,
      double previouslyReturnedQuantity,
      double availableQuantity,
      String? errorMessage,
      String? successMessage});

  $ReturnItemEntityCopyWith<$Res>? get selectedItem;
}

/// @nodoc
class _$ReturnItemsStateCopyWithImpl<$Res>
    implements $ReturnItemsStateCopyWith<$Res> {
  _$ReturnItemsStateCopyWithImpl(this._self, this._then);

  final ReturnItemsState _self;
  final $Res Function(ReturnItemsState) _then;

  /// Create a copy of ReturnItemsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? selectedItem = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isProcessing = null,
    Object? itemsCount = null,
    Object? totalQuantity = null,
    Object? totalBaseQuantity = null,
    Object? totalAmount = null,
    Object? previouslyReturnedQuantity = null,
    Object? availableQuantity = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ReturnItemEntity>,
      selectedItem: freezed == selectedItem
          ? _self.selectedItem
          : selectedItem // ignore: cast_nullable_to_non_nullable
              as ReturnItemEntity?,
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
      isProcessing: null == isProcessing
          ? _self.isProcessing
          : isProcessing // ignore: cast_nullable_to_non_nullable
              as bool,
      itemsCount: null == itemsCount
          ? _self.itemsCount
          : itemsCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuantity: null == totalQuantity
          ? _self.totalQuantity
          : totalQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      totalBaseQuantity: null == totalBaseQuantity
          ? _self.totalBaseQuantity
          : totalBaseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      previouslyReturnedQuantity: null == previouslyReturnedQuantity
          ? _self.previouslyReturnedQuantity
          : previouslyReturnedQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      availableQuantity: null == availableQuantity
          ? _self.availableQuantity
          : availableQuantity // ignore: cast_nullable_to_non_nullable
              as double,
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

  /// Create a copy of ReturnItemsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReturnItemEntityCopyWith<$Res>? get selectedItem {
    if (_self.selectedItem == null) {
      return null;
    }

    return $ReturnItemEntityCopyWith<$Res>(_self.selectedItem!, (value) {
      return _then(_self.copyWith(selectedItem: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ReturnItemsState].
extension ReturnItemsStatePatterns on ReturnItemsState {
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
    TResult Function(_ReturnItemsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReturnItemsState() when $default != null:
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
    TResult Function(_ReturnItemsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnItemsState():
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
    TResult? Function(_ReturnItemsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnItemsState() when $default != null:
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
            List<ReturnItemEntity> items,
            ReturnItemEntity? selectedItem,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isProcessing,
            int itemsCount,
            double totalQuantity,
            double totalBaseQuantity,
            double totalAmount,
            double previouslyReturnedQuantity,
            double availableQuantity,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReturnItemsState() when $default != null:
        return $default(
            _that.items,
            _that.selectedItem,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isProcessing,
            _that.itemsCount,
            _that.totalQuantity,
            _that.totalBaseQuantity,
            _that.totalAmount,
            _that.previouslyReturnedQuantity,
            _that.availableQuantity,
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
            List<ReturnItemEntity> items,
            ReturnItemEntity? selectedItem,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isProcessing,
            int itemsCount,
            double totalQuantity,
            double totalBaseQuantity,
            double totalAmount,
            double previouslyReturnedQuantity,
            double availableQuantity,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnItemsState():
        return $default(
            _that.items,
            _that.selectedItem,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isProcessing,
            _that.itemsCount,
            _that.totalQuantity,
            _that.totalBaseQuantity,
            _that.totalAmount,
            _that.previouslyReturnedQuantity,
            _that.availableQuantity,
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
            List<ReturnItemEntity> items,
            ReturnItemEntity? selectedItem,
            bool isLoading,
            bool isSaving,
            bool isDeleting,
            bool isProcessing,
            int itemsCount,
            double totalQuantity,
            double totalBaseQuantity,
            double totalAmount,
            double previouslyReturnedQuantity,
            double availableQuantity,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReturnItemsState() when $default != null:
        return $default(
            _that.items,
            _that.selectedItem,
            _that.isLoading,
            _that.isSaving,
            _that.isDeleting,
            _that.isProcessing,
            _that.itemsCount,
            _that.totalQuantity,
            _that.totalBaseQuantity,
            _that.totalAmount,
            _that.previouslyReturnedQuantity,
            _that.availableQuantity,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReturnItemsState implements ReturnItemsState {
  const _ReturnItemsState(
      {final List<ReturnItemEntity> items = const [],
      this.selectedItem,
      this.isLoading = false,
      this.isSaving = false,
      this.isDeleting = false,
      this.isProcessing = false,
      this.itemsCount = 0,
      this.totalQuantity = 0.0,
      this.totalBaseQuantity = 0.0,
      this.totalAmount = 0.0,
      this.previouslyReturnedQuantity = 0.0,
      this.availableQuantity = 0.0,
      this.errorMessage,
      this.successMessage})
      : _items = items;

  final List<ReturnItemEntity> _items;
  @override
  @JsonKey()
  List<ReturnItemEntity> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final ReturnItemEntity? selectedItem;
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
  final bool isProcessing;
  @override
  @JsonKey()
  final int itemsCount;
  @override
  @JsonKey()
  final double totalQuantity;
  @override
  @JsonKey()
  final double totalBaseQuantity;
  @override
  @JsonKey()
  final double totalAmount;
  @override
  @JsonKey()
  final double previouslyReturnedQuantity;
  @override
  @JsonKey()
  final double availableQuantity;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of ReturnItemsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReturnItemsStateCopyWith<_ReturnItemsState> get copyWith =>
      __$ReturnItemsStateCopyWithImpl<_ReturnItemsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReturnItemsState &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.selectedItem, selectedItem) ||
                other.selectedItem == selectedItem) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.isDeleting, isDeleting) ||
                other.isDeleting == isDeleting) &&
            (identical(other.isProcessing, isProcessing) ||
                other.isProcessing == isProcessing) &&
            (identical(other.itemsCount, itemsCount) ||
                other.itemsCount == itemsCount) &&
            (identical(other.totalQuantity, totalQuantity) ||
                other.totalQuantity == totalQuantity) &&
            (identical(other.totalBaseQuantity, totalBaseQuantity) ||
                other.totalBaseQuantity == totalBaseQuantity) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.previouslyReturnedQuantity,
                    previouslyReturnedQuantity) ||
                other.previouslyReturnedQuantity ==
                    previouslyReturnedQuantity) &&
            (identical(other.availableQuantity, availableQuantity) ||
                other.availableQuantity == availableQuantity) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_items),
      selectedItem,
      isLoading,
      isSaving,
      isDeleting,
      isProcessing,
      itemsCount,
      totalQuantity,
      totalBaseQuantity,
      totalAmount,
      previouslyReturnedQuantity,
      availableQuantity,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'ReturnItemsState(items: $items, selectedItem: $selectedItem, isLoading: $isLoading, isSaving: $isSaving, isDeleting: $isDeleting, isProcessing: $isProcessing, itemsCount: $itemsCount, totalQuantity: $totalQuantity, totalBaseQuantity: $totalBaseQuantity, totalAmount: $totalAmount, previouslyReturnedQuantity: $previouslyReturnedQuantity, availableQuantity: $availableQuantity, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$ReturnItemsStateCopyWith<$Res>
    implements $ReturnItemsStateCopyWith<$Res> {
  factory _$ReturnItemsStateCopyWith(
          _ReturnItemsState value, $Res Function(_ReturnItemsState) _then) =
      __$ReturnItemsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<ReturnItemEntity> items,
      ReturnItemEntity? selectedItem,
      bool isLoading,
      bool isSaving,
      bool isDeleting,
      bool isProcessing,
      int itemsCount,
      double totalQuantity,
      double totalBaseQuantity,
      double totalAmount,
      double previouslyReturnedQuantity,
      double availableQuantity,
      String? errorMessage,
      String? successMessage});

  @override
  $ReturnItemEntityCopyWith<$Res>? get selectedItem;
}

/// @nodoc
class __$ReturnItemsStateCopyWithImpl<$Res>
    implements _$ReturnItemsStateCopyWith<$Res> {
  __$ReturnItemsStateCopyWithImpl(this._self, this._then);

  final _ReturnItemsState _self;
  final $Res Function(_ReturnItemsState) _then;

  /// Create a copy of ReturnItemsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
    Object? selectedItem = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isDeleting = null,
    Object? isProcessing = null,
    Object? itemsCount = null,
    Object? totalQuantity = null,
    Object? totalBaseQuantity = null,
    Object? totalAmount = null,
    Object? previouslyReturnedQuantity = null,
    Object? availableQuantity = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_ReturnItemsState(
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ReturnItemEntity>,
      selectedItem: freezed == selectedItem
          ? _self.selectedItem
          : selectedItem // ignore: cast_nullable_to_non_nullable
              as ReturnItemEntity?,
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
      isProcessing: null == isProcessing
          ? _self.isProcessing
          : isProcessing // ignore: cast_nullable_to_non_nullable
              as bool,
      itemsCount: null == itemsCount
          ? _self.itemsCount
          : itemsCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuantity: null == totalQuantity
          ? _self.totalQuantity
          : totalQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      totalBaseQuantity: null == totalBaseQuantity
          ? _self.totalBaseQuantity
          : totalBaseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      previouslyReturnedQuantity: null == previouslyReturnedQuantity
          ? _self.previouslyReturnedQuantity
          : previouslyReturnedQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      availableQuantity: null == availableQuantity
          ? _self.availableQuantity
          : availableQuantity // ignore: cast_nullable_to_non_nullable
              as double,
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

  /// Create a copy of ReturnItemsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReturnItemEntityCopyWith<$Res>? get selectedItem {
    if (_self.selectedItem == null) {
      return null;
    }

    return $ReturnItemEntityCopyWith<$Res>(_self.selectedItem!, (value) {
      return _then(_self.copyWith(selectedItem: value));
    });
  }
}

// dart format on
