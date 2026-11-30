// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_receipt_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseReceiptState {
  List<PurchaseReceipt> get receipts;
  PurchaseReceipt? get selectedReceipt;
  bool get isLoading;
  bool get isSubmitting;
  bool get isWatching;
  String? get errorMessage;
  String? get successMessage;
  bool get isLoaded;

  /// Create a copy of PurchaseReceiptState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseReceiptStateCopyWith<PurchaseReceiptState> get copyWith =>
      _$PurchaseReceiptStateCopyWithImpl<PurchaseReceiptState>(
          this as PurchaseReceiptState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseReceiptState &&
            const DeepCollectionEquality().equals(other.receipts, receipts) &&
            (identical(other.selectedReceipt, selectedReceipt) ||
                other.selectedReceipt == selectedReceipt) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSubmitting, isSubmitting) ||
                other.isSubmitting == isSubmitting) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.isLoaded, isLoaded) ||
                other.isLoaded == isLoaded));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(receipts),
      selectedReceipt,
      isLoading,
      isSubmitting,
      isWatching,
      errorMessage,
      successMessage,
      isLoaded);

  @override
  String toString() {
    return 'PurchaseReceiptState(receipts: $receipts, selectedReceipt: $selectedReceipt, isLoading: $isLoading, isSubmitting: $isSubmitting, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage, isLoaded: $isLoaded)';
  }
}

/// @nodoc
abstract mixin class $PurchaseReceiptStateCopyWith<$Res> {
  factory $PurchaseReceiptStateCopyWith(PurchaseReceiptState value,
          $Res Function(PurchaseReceiptState) _then) =
      _$PurchaseReceiptStateCopyWithImpl;
  @useResult
  $Res call(
      {List<PurchaseReceipt> receipts,
      PurchaseReceipt? selectedReceipt,
      bool isLoading,
      bool isSubmitting,
      bool isWatching,
      String? errorMessage,
      String? successMessage,
      bool isLoaded});

  $PurchaseReceiptCopyWith<$Res>? get selectedReceipt;
}

/// @nodoc
class _$PurchaseReceiptStateCopyWithImpl<$Res>
    implements $PurchaseReceiptStateCopyWith<$Res> {
  _$PurchaseReceiptStateCopyWithImpl(this._self, this._then);

  final PurchaseReceiptState _self;
  final $Res Function(PurchaseReceiptState) _then;

  /// Create a copy of PurchaseReceiptState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? receipts = null,
    Object? selectedReceipt = freezed,
    Object? isLoading = null,
    Object? isSubmitting = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? isLoaded = null,
  }) {
    return _then(_self.copyWith(
      receipts: null == receipts
          ? _self.receipts
          : receipts // ignore: cast_nullable_to_non_nullable
              as List<PurchaseReceipt>,
      selectedReceipt: freezed == selectedReceipt
          ? _self.selectedReceipt
          : selectedReceipt // ignore: cast_nullable_to_non_nullable
              as PurchaseReceipt?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSubmitting: null == isSubmitting
          ? _self.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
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
      isLoaded: null == isLoaded
          ? _self.isLoaded
          : isLoaded // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of PurchaseReceiptState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PurchaseReceiptCopyWith<$Res>? get selectedReceipt {
    if (_self.selectedReceipt == null) {
      return null;
    }

    return $PurchaseReceiptCopyWith<$Res>(_self.selectedReceipt!, (value) {
      return _then(_self.copyWith(selectedReceipt: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PurchaseReceiptState].
extension PurchaseReceiptStatePatterns on PurchaseReceiptState {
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
    TResult Function(_PurchaseReceiptState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptState() when $default != null:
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
    TResult Function(_PurchaseReceiptState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptState():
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
    TResult? Function(_PurchaseReceiptState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptState() when $default != null:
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
            List<PurchaseReceipt> receipts,
            PurchaseReceipt? selectedReceipt,
            bool isLoading,
            bool isSubmitting,
            bool isWatching,
            String? errorMessage,
            String? successMessage,
            bool isLoaded)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptState() when $default != null:
        return $default(
            _that.receipts,
            _that.selectedReceipt,
            _that.isLoading,
            _that.isSubmitting,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage,
            _that.isLoaded);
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
            List<PurchaseReceipt> receipts,
            PurchaseReceipt? selectedReceipt,
            bool isLoading,
            bool isSubmitting,
            bool isWatching,
            String? errorMessage,
            String? successMessage,
            bool isLoaded)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptState():
        return $default(
            _that.receipts,
            _that.selectedReceipt,
            _that.isLoading,
            _that.isSubmitting,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage,
            _that.isLoaded);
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
            List<PurchaseReceipt> receipts,
            PurchaseReceipt? selectedReceipt,
            bool isLoading,
            bool isSubmitting,
            bool isWatching,
            String? errorMessage,
            String? successMessage,
            bool isLoaded)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PurchaseReceiptState() when $default != null:
        return $default(
            _that.receipts,
            _that.selectedReceipt,
            _that.isLoading,
            _that.isSubmitting,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage,
            _that.isLoaded);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PurchaseReceiptState implements PurchaseReceiptState {
  const _PurchaseReceiptState(
      {final List<PurchaseReceipt> receipts = const [],
      this.selectedReceipt,
      this.isLoading = false,
      this.isSubmitting = false,
      this.isWatching = false,
      this.errorMessage,
      this.successMessage,
      this.isLoaded = false})
      : _receipts = receipts;

  final List<PurchaseReceipt> _receipts;
  @override
  @JsonKey()
  List<PurchaseReceipt> get receipts {
    if (_receipts is EqualUnmodifiableListView) return _receipts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_receipts);
  }

  @override
  final PurchaseReceipt? selectedReceipt;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSubmitting;
  @override
  @JsonKey()
  final bool isWatching;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;
  @override
  @JsonKey()
  final bool isLoaded;

  /// Create a copy of PurchaseReceiptState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PurchaseReceiptStateCopyWith<_PurchaseReceiptState> get copyWith =>
      __$PurchaseReceiptStateCopyWithImpl<_PurchaseReceiptState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PurchaseReceiptState &&
            const DeepCollectionEquality().equals(other._receipts, _receipts) &&
            (identical(other.selectedReceipt, selectedReceipt) ||
                other.selectedReceipt == selectedReceipt) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSubmitting, isSubmitting) ||
                other.isSubmitting == isSubmitting) &&
            (identical(other.isWatching, isWatching) ||
                other.isWatching == isWatching) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.isLoaded, isLoaded) ||
                other.isLoaded == isLoaded));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_receipts),
      selectedReceipt,
      isLoading,
      isSubmitting,
      isWatching,
      errorMessage,
      successMessage,
      isLoaded);

  @override
  String toString() {
    return 'PurchaseReceiptState(receipts: $receipts, selectedReceipt: $selectedReceipt, isLoading: $isLoading, isSubmitting: $isSubmitting, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage, isLoaded: $isLoaded)';
  }
}

/// @nodoc
abstract mixin class _$PurchaseReceiptStateCopyWith<$Res>
    implements $PurchaseReceiptStateCopyWith<$Res> {
  factory _$PurchaseReceiptStateCopyWith(_PurchaseReceiptState value,
          $Res Function(_PurchaseReceiptState) _then) =
      __$PurchaseReceiptStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<PurchaseReceipt> receipts,
      PurchaseReceipt? selectedReceipt,
      bool isLoading,
      bool isSubmitting,
      bool isWatching,
      String? errorMessage,
      String? successMessage,
      bool isLoaded});

  @override
  $PurchaseReceiptCopyWith<$Res>? get selectedReceipt;
}

/// @nodoc
class __$PurchaseReceiptStateCopyWithImpl<$Res>
    implements _$PurchaseReceiptStateCopyWith<$Res> {
  __$PurchaseReceiptStateCopyWithImpl(this._self, this._then);

  final _PurchaseReceiptState _self;
  final $Res Function(_PurchaseReceiptState) _then;

  /// Create a copy of PurchaseReceiptState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? receipts = null,
    Object? selectedReceipt = freezed,
    Object? isLoading = null,
    Object? isSubmitting = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? isLoaded = null,
  }) {
    return _then(_PurchaseReceiptState(
      receipts: null == receipts
          ? _self._receipts
          : receipts // ignore: cast_nullable_to_non_nullable
              as List<PurchaseReceipt>,
      selectedReceipt: freezed == selectedReceipt
          ? _self.selectedReceipt
          : selectedReceipt // ignore: cast_nullable_to_non_nullable
              as PurchaseReceipt?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSubmitting: null == isSubmitting
          ? _self.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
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
      isLoaded: null == isLoaded
          ? _self.isLoaded
          : isLoaded // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of PurchaseReceiptState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PurchaseReceiptCopyWith<$Res>? get selectedReceipt {
    if (_self.selectedReceipt == null) {
      return null;
    }

    return $PurchaseReceiptCopyWith<$Res>(_self.selectedReceipt!, (value) {
      return _then(_self.copyWith(selectedReceipt: value));
    });
  }
}

// dart format on
