// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_list_items_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PriceListItemsState {
  PriceListItemsStatus get status;
  List<PriceListItem> get items;
  PriceListItem? get selectedItem;
  PriceListItem? get applicablePrice;
  bool get isSubmitting;
  bool get isChecking;
  bool? get exists;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of PriceListItemsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PriceListItemsStateCopyWith<PriceListItemsState> get copyWith =>
      _$PriceListItemsStateCopyWithImpl<PriceListItemsState>(
          this as PriceListItemsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PriceListItemsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.selectedItem, selectedItem) ||
                other.selectedItem == selectedItem) &&
            (identical(other.applicablePrice, applicablePrice) ||
                other.applicablePrice == applicablePrice) &&
            (identical(other.isSubmitting, isSubmitting) ||
                other.isSubmitting == isSubmitting) &&
            (identical(other.isChecking, isChecking) ||
                other.isChecking == isChecking) &&
            (identical(other.exists, exists) || other.exists == exists) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(items),
      selectedItem,
      applicablePrice,
      isSubmitting,
      isChecking,
      exists,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PriceListItemsState(status: $status, items: $items, selectedItem: $selectedItem, applicablePrice: $applicablePrice, isSubmitting: $isSubmitting, isChecking: $isChecking, exists: $exists, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $PriceListItemsStateCopyWith<$Res> {
  factory $PriceListItemsStateCopyWith(
          PriceListItemsState value, $Res Function(PriceListItemsState) _then) =
      _$PriceListItemsStateCopyWithImpl;
  @useResult
  $Res call(
      {PriceListItemsStatus status,
      List<PriceListItem> items,
      PriceListItem? selectedItem,
      PriceListItem? applicablePrice,
      bool isSubmitting,
      bool isChecking,
      bool? exists,
      String? errorMessage,
      String? successMessage});

  $PriceListItemCopyWith<$Res>? get selectedItem;
  $PriceListItemCopyWith<$Res>? get applicablePrice;
}

/// @nodoc
class _$PriceListItemsStateCopyWithImpl<$Res>
    implements $PriceListItemsStateCopyWith<$Res> {
  _$PriceListItemsStateCopyWithImpl(this._self, this._then);

  final PriceListItemsState _self;
  final $Res Function(PriceListItemsState) _then;

  /// Create a copy of PriceListItemsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? items = null,
    Object? selectedItem = freezed,
    Object? applicablePrice = freezed,
    Object? isSubmitting = null,
    Object? isChecking = null,
    Object? exists = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as PriceListItemsStatus,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PriceListItem>,
      selectedItem: freezed == selectedItem
          ? _self.selectedItem
          : selectedItem // ignore: cast_nullable_to_non_nullable
              as PriceListItem?,
      applicablePrice: freezed == applicablePrice
          ? _self.applicablePrice
          : applicablePrice // ignore: cast_nullable_to_non_nullable
              as PriceListItem?,
      isSubmitting: null == isSubmitting
          ? _self.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
              as bool,
      isChecking: null == isChecking
          ? _self.isChecking
          : isChecking // ignore: cast_nullable_to_non_nullable
              as bool,
      exists: freezed == exists
          ? _self.exists
          : exists // ignore: cast_nullable_to_non_nullable
              as bool?,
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

  /// Create a copy of PriceListItemsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListItemCopyWith<$Res>? get selectedItem {
    if (_self.selectedItem == null) {
      return null;
    }

    return $PriceListItemCopyWith<$Res>(_self.selectedItem!, (value) {
      return _then(_self.copyWith(selectedItem: value));
    });
  }

  /// Create a copy of PriceListItemsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListItemCopyWith<$Res>? get applicablePrice {
    if (_self.applicablePrice == null) {
      return null;
    }

    return $PriceListItemCopyWith<$Res>(_self.applicablePrice!, (value) {
      return _then(_self.copyWith(applicablePrice: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PriceListItemsState].
extension PriceListItemsStatePatterns on PriceListItemsState {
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
    TResult Function(_PriceListItemsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PriceListItemsState() when $default != null:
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
    TResult Function(_PriceListItemsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListItemsState():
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
    TResult? Function(_PriceListItemsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListItemsState() when $default != null:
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
            PriceListItemsStatus status,
            List<PriceListItem> items,
            PriceListItem? selectedItem,
            PriceListItem? applicablePrice,
            bool isSubmitting,
            bool isChecking,
            bool? exists,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PriceListItemsState() when $default != null:
        return $default(
            _that.status,
            _that.items,
            _that.selectedItem,
            _that.applicablePrice,
            _that.isSubmitting,
            _that.isChecking,
            _that.exists,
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
            PriceListItemsStatus status,
            List<PriceListItem> items,
            PriceListItem? selectedItem,
            PriceListItem? applicablePrice,
            bool isSubmitting,
            bool isChecking,
            bool? exists,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListItemsState():
        return $default(
            _that.status,
            _that.items,
            _that.selectedItem,
            _that.applicablePrice,
            _that.isSubmitting,
            _that.isChecking,
            _that.exists,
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
            PriceListItemsStatus status,
            List<PriceListItem> items,
            PriceListItem? selectedItem,
            PriceListItem? applicablePrice,
            bool isSubmitting,
            bool isChecking,
            bool? exists,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListItemsState() when $default != null:
        return $default(
            _that.status,
            _that.items,
            _that.selectedItem,
            _that.applicablePrice,
            _that.isSubmitting,
            _that.isChecking,
            _that.exists,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PriceListItemsState extends PriceListItemsState {
  const _PriceListItemsState(
      {this.status = PriceListItemsStatus.initial,
      final List<PriceListItem> items = const [],
      this.selectedItem,
      this.applicablePrice,
      this.isSubmitting = false,
      this.isChecking = false,
      this.exists,
      this.errorMessage,
      this.successMessage})
      : _items = items,
        super._();

  @override
  @JsonKey()
  final PriceListItemsStatus status;
  final List<PriceListItem> _items;
  @override
  @JsonKey()
  List<PriceListItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final PriceListItem? selectedItem;
  @override
  final PriceListItem? applicablePrice;
  @override
  @JsonKey()
  final bool isSubmitting;
  @override
  @JsonKey()
  final bool isChecking;
  @override
  final bool? exists;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of PriceListItemsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PriceListItemsStateCopyWith<_PriceListItemsState> get copyWith =>
      __$PriceListItemsStateCopyWithImpl<_PriceListItemsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PriceListItemsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.selectedItem, selectedItem) ||
                other.selectedItem == selectedItem) &&
            (identical(other.applicablePrice, applicablePrice) ||
                other.applicablePrice == applicablePrice) &&
            (identical(other.isSubmitting, isSubmitting) ||
                other.isSubmitting == isSubmitting) &&
            (identical(other.isChecking, isChecking) ||
                other.isChecking == isChecking) &&
            (identical(other.exists, exists) || other.exists == exists) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(_items),
      selectedItem,
      applicablePrice,
      isSubmitting,
      isChecking,
      exists,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PriceListItemsState(status: $status, items: $items, selectedItem: $selectedItem, applicablePrice: $applicablePrice, isSubmitting: $isSubmitting, isChecking: $isChecking, exists: $exists, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$PriceListItemsStateCopyWith<$Res>
    implements $PriceListItemsStateCopyWith<$Res> {
  factory _$PriceListItemsStateCopyWith(_PriceListItemsState value,
          $Res Function(_PriceListItemsState) _then) =
      __$PriceListItemsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {PriceListItemsStatus status,
      List<PriceListItem> items,
      PriceListItem? selectedItem,
      PriceListItem? applicablePrice,
      bool isSubmitting,
      bool isChecking,
      bool? exists,
      String? errorMessage,
      String? successMessage});

  @override
  $PriceListItemCopyWith<$Res>? get selectedItem;
  @override
  $PriceListItemCopyWith<$Res>? get applicablePrice;
}

/// @nodoc
class __$PriceListItemsStateCopyWithImpl<$Res>
    implements _$PriceListItemsStateCopyWith<$Res> {
  __$PriceListItemsStateCopyWithImpl(this._self, this._then);

  final _PriceListItemsState _self;
  final $Res Function(_PriceListItemsState) _then;

  /// Create a copy of PriceListItemsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? items = null,
    Object? selectedItem = freezed,
    Object? applicablePrice = freezed,
    Object? isSubmitting = null,
    Object? isChecking = null,
    Object? exists = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_PriceListItemsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as PriceListItemsStatus,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PriceListItem>,
      selectedItem: freezed == selectedItem
          ? _self.selectedItem
          : selectedItem // ignore: cast_nullable_to_non_nullable
              as PriceListItem?,
      applicablePrice: freezed == applicablePrice
          ? _self.applicablePrice
          : applicablePrice // ignore: cast_nullable_to_non_nullable
              as PriceListItem?,
      isSubmitting: null == isSubmitting
          ? _self.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
              as bool,
      isChecking: null == isChecking
          ? _self.isChecking
          : isChecking // ignore: cast_nullable_to_non_nullable
              as bool,
      exists: freezed == exists
          ? _self.exists
          : exists // ignore: cast_nullable_to_non_nullable
              as bool?,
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

  /// Create a copy of PriceListItemsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListItemCopyWith<$Res>? get selectedItem {
    if (_self.selectedItem == null) {
      return null;
    }

    return $PriceListItemCopyWith<$Res>(_self.selectedItem!, (value) {
      return _then(_self.copyWith(selectedItem: value));
    });
  }

  /// Create a copy of PriceListItemsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListItemCopyWith<$Res>? get applicablePrice {
    if (_self.applicablePrice == null) {
      return null;
    }

    return $PriceListItemCopyWith<$Res>(_self.applicablePrice!, (value) {
      return _then(_self.copyWith(applicablePrice: value));
    });
  }
}

// dart format on
