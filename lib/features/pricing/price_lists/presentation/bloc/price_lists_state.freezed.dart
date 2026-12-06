// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_lists_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PriceListsState {
  PriceListsStatus get status;
  List<PriceList> get priceLists;
  PriceList? get selectedPriceList;
  PriceList? get defaultPriceList;
  List<PriceList> get searchResults;
  bool get isSearching;
  bool get isSubmitting;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of PriceListsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PriceListsStateCopyWith<PriceListsState> get copyWith =>
      _$PriceListsStateCopyWithImpl<PriceListsState>(
          this as PriceListsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PriceListsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other.priceLists, priceLists) &&
            (identical(other.selectedPriceList, selectedPriceList) ||
                other.selectedPriceList == selectedPriceList) &&
            (identical(other.defaultPriceList, defaultPriceList) ||
                other.defaultPriceList == defaultPriceList) &&
            const DeepCollectionEquality()
                .equals(other.searchResults, searchResults) &&
            (identical(other.isSearching, isSearching) ||
                other.isSearching == isSearching) &&
            (identical(other.isSubmitting, isSubmitting) ||
                other.isSubmitting == isSubmitting) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(priceLists),
      selectedPriceList,
      defaultPriceList,
      const DeepCollectionEquality().hash(searchResults),
      isSearching,
      isSubmitting,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PriceListsState(status: $status, priceLists: $priceLists, selectedPriceList: $selectedPriceList, defaultPriceList: $defaultPriceList, searchResults: $searchResults, isSearching: $isSearching, isSubmitting: $isSubmitting, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $PriceListsStateCopyWith<$Res> {
  factory $PriceListsStateCopyWith(
          PriceListsState value, $Res Function(PriceListsState) _then) =
      _$PriceListsStateCopyWithImpl;
  @useResult
  $Res call(
      {PriceListsStatus status,
      List<PriceList> priceLists,
      PriceList? selectedPriceList,
      PriceList? defaultPriceList,
      List<PriceList> searchResults,
      bool isSearching,
      bool isSubmitting,
      String? errorMessage,
      String? successMessage});

  $PriceListCopyWith<$Res>? get selectedPriceList;
  $PriceListCopyWith<$Res>? get defaultPriceList;
}

/// @nodoc
class _$PriceListsStateCopyWithImpl<$Res>
    implements $PriceListsStateCopyWith<$Res> {
  _$PriceListsStateCopyWithImpl(this._self, this._then);

  final PriceListsState _self;
  final $Res Function(PriceListsState) _then;

  /// Create a copy of PriceListsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? priceLists = null,
    Object? selectedPriceList = freezed,
    Object? defaultPriceList = freezed,
    Object? searchResults = null,
    Object? isSearching = null,
    Object? isSubmitting = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as PriceListsStatus,
      priceLists: null == priceLists
          ? _self.priceLists
          : priceLists // ignore: cast_nullable_to_non_nullable
              as List<PriceList>,
      selectedPriceList: freezed == selectedPriceList
          ? _self.selectedPriceList
          : selectedPriceList // ignore: cast_nullable_to_non_nullable
              as PriceList?,
      defaultPriceList: freezed == defaultPriceList
          ? _self.defaultPriceList
          : defaultPriceList // ignore: cast_nullable_to_non_nullable
              as PriceList?,
      searchResults: null == searchResults
          ? _self.searchResults
          : searchResults // ignore: cast_nullable_to_non_nullable
              as List<PriceList>,
      isSearching: null == isSearching
          ? _self.isSearching
          : isSearching // ignore: cast_nullable_to_non_nullable
              as bool,
      isSubmitting: null == isSubmitting
          ? _self.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of PriceListsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListCopyWith<$Res>? get selectedPriceList {
    if (_self.selectedPriceList == null) {
      return null;
    }

    return $PriceListCopyWith<$Res>(_self.selectedPriceList!, (value) {
      return _then(_self.copyWith(selectedPriceList: value));
    });
  }

  /// Create a copy of PriceListsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListCopyWith<$Res>? get defaultPriceList {
    if (_self.defaultPriceList == null) {
      return null;
    }

    return $PriceListCopyWith<$Res>(_self.defaultPriceList!, (value) {
      return _then(_self.copyWith(defaultPriceList: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PriceListsState].
extension PriceListsStatePatterns on PriceListsState {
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
    TResult Function(_PriceListsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PriceListsState() when $default != null:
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
    TResult Function(_PriceListsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListsState():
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
    TResult? Function(_PriceListsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListsState() when $default != null:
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
            PriceListsStatus status,
            List<PriceList> priceLists,
            PriceList? selectedPriceList,
            PriceList? defaultPriceList,
            List<PriceList> searchResults,
            bool isSearching,
            bool isSubmitting,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PriceListsState() when $default != null:
        return $default(
            _that.status,
            _that.priceLists,
            _that.selectedPriceList,
            _that.defaultPriceList,
            _that.searchResults,
            _that.isSearching,
            _that.isSubmitting,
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
            PriceListsStatus status,
            List<PriceList> priceLists,
            PriceList? selectedPriceList,
            PriceList? defaultPriceList,
            List<PriceList> searchResults,
            bool isSearching,
            bool isSubmitting,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListsState():
        return $default(
            _that.status,
            _that.priceLists,
            _that.selectedPriceList,
            _that.defaultPriceList,
            _that.searchResults,
            _that.isSearching,
            _that.isSubmitting,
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
            PriceListsStatus status,
            List<PriceList> priceLists,
            PriceList? selectedPriceList,
            PriceList? defaultPriceList,
            List<PriceList> searchResults,
            bool isSearching,
            bool isSubmitting,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PriceListsState() when $default != null:
        return $default(
            _that.status,
            _that.priceLists,
            _that.selectedPriceList,
            _that.defaultPriceList,
            _that.searchResults,
            _that.isSearching,
            _that.isSubmitting,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PriceListsState extends PriceListsState {
  const _PriceListsState(
      {this.status = PriceListsStatus.initial,
      final List<PriceList> priceLists = const [],
      this.selectedPriceList,
      this.defaultPriceList,
      final List<PriceList> searchResults = const [],
      this.isSearching = false,
      this.isSubmitting = false,
      this.errorMessage,
      this.successMessage})
      : _priceLists = priceLists,
        _searchResults = searchResults,
        super._();

  @override
  @JsonKey()
  final PriceListsStatus status;
  final List<PriceList> _priceLists;
  @override
  @JsonKey()
  List<PriceList> get priceLists {
    if (_priceLists is EqualUnmodifiableListView) return _priceLists;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_priceLists);
  }

  @override
  final PriceList? selectedPriceList;
  @override
  final PriceList? defaultPriceList;
  final List<PriceList> _searchResults;
  @override
  @JsonKey()
  List<PriceList> get searchResults {
    if (_searchResults is EqualUnmodifiableListView) return _searchResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchResults);
  }

  @override
  @JsonKey()
  final bool isSearching;
  @override
  @JsonKey()
  final bool isSubmitting;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of PriceListsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PriceListsStateCopyWith<_PriceListsState> get copyWith =>
      __$PriceListsStateCopyWithImpl<_PriceListsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PriceListsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._priceLists, _priceLists) &&
            (identical(other.selectedPriceList, selectedPriceList) ||
                other.selectedPriceList == selectedPriceList) &&
            (identical(other.defaultPriceList, defaultPriceList) ||
                other.defaultPriceList == defaultPriceList) &&
            const DeepCollectionEquality()
                .equals(other._searchResults, _searchResults) &&
            (identical(other.isSearching, isSearching) ||
                other.isSearching == isSearching) &&
            (identical(other.isSubmitting, isSubmitting) ||
                other.isSubmitting == isSubmitting) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(_priceLists),
      selectedPriceList,
      defaultPriceList,
      const DeepCollectionEquality().hash(_searchResults),
      isSearching,
      isSubmitting,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'PriceListsState(status: $status, priceLists: $priceLists, selectedPriceList: $selectedPriceList, defaultPriceList: $defaultPriceList, searchResults: $searchResults, isSearching: $isSearching, isSubmitting: $isSubmitting, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$PriceListsStateCopyWith<$Res>
    implements $PriceListsStateCopyWith<$Res> {
  factory _$PriceListsStateCopyWith(
          _PriceListsState value, $Res Function(_PriceListsState) _then) =
      __$PriceListsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {PriceListsStatus status,
      List<PriceList> priceLists,
      PriceList? selectedPriceList,
      PriceList? defaultPriceList,
      List<PriceList> searchResults,
      bool isSearching,
      bool isSubmitting,
      String? errorMessage,
      String? successMessage});

  @override
  $PriceListCopyWith<$Res>? get selectedPriceList;
  @override
  $PriceListCopyWith<$Res>? get defaultPriceList;
}

/// @nodoc
class __$PriceListsStateCopyWithImpl<$Res>
    implements _$PriceListsStateCopyWith<$Res> {
  __$PriceListsStateCopyWithImpl(this._self, this._then);

  final _PriceListsState _self;
  final $Res Function(_PriceListsState) _then;

  /// Create a copy of PriceListsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? priceLists = null,
    Object? selectedPriceList = freezed,
    Object? defaultPriceList = freezed,
    Object? searchResults = null,
    Object? isSearching = null,
    Object? isSubmitting = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_PriceListsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as PriceListsStatus,
      priceLists: null == priceLists
          ? _self._priceLists
          : priceLists // ignore: cast_nullable_to_non_nullable
              as List<PriceList>,
      selectedPriceList: freezed == selectedPriceList
          ? _self.selectedPriceList
          : selectedPriceList // ignore: cast_nullable_to_non_nullable
              as PriceList?,
      defaultPriceList: freezed == defaultPriceList
          ? _self.defaultPriceList
          : defaultPriceList // ignore: cast_nullable_to_non_nullable
              as PriceList?,
      searchResults: null == searchResults
          ? _self._searchResults
          : searchResults // ignore: cast_nullable_to_non_nullable
              as List<PriceList>,
      isSearching: null == isSearching
          ? _self.isSearching
          : isSearching // ignore: cast_nullable_to_non_nullable
              as bool,
      isSubmitting: null == isSubmitting
          ? _self.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of PriceListsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListCopyWith<$Res>? get selectedPriceList {
    if (_self.selectedPriceList == null) {
      return null;
    }

    return $PriceListCopyWith<$Res>(_self.selectedPriceList!, (value) {
      return _then(_self.copyWith(selectedPriceList: value));
    });
  }

  /// Create a copy of PriceListsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PriceListCopyWith<$Res>? get defaultPriceList {
    if (_self.defaultPriceList == null) {
      return null;
    }

    return $PriceListCopyWith<$Res>(_self.defaultPriceList!, (value) {
      return _then(_self.copyWith(defaultPriceList: value));
    });
  }
}

// dart format on
