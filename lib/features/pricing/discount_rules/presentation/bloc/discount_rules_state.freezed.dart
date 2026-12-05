// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discount_rules_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiscountRulesState {
  List<DiscountRule> get rules;
  List<DiscountRule> get activeRules;
  List<DiscountRule> get productRules;
  List<DiscountRule> get searchResults;
  DiscountRule? get selectedRule;
  bool get isLoading;
  bool get isSaving;
  bool get isWatching;
  String? get errorMessage;
  String? get successMessage;

  /// Create a copy of DiscountRulesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DiscountRulesStateCopyWith<DiscountRulesState> get copyWith =>
      _$DiscountRulesStateCopyWithImpl<DiscountRulesState>(
          this as DiscountRulesState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DiscountRulesState &&
            const DeepCollectionEquality().equals(other.rules, rules) &&
            const DeepCollectionEquality()
                .equals(other.activeRules, activeRules) &&
            const DeepCollectionEquality()
                .equals(other.productRules, productRules) &&
            const DeepCollectionEquality()
                .equals(other.searchResults, searchResults) &&
            (identical(other.selectedRule, selectedRule) ||
                other.selectedRule == selectedRule) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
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
      const DeepCollectionEquality().hash(rules),
      const DeepCollectionEquality().hash(activeRules),
      const DeepCollectionEquality().hash(productRules),
      const DeepCollectionEquality().hash(searchResults),
      selectedRule,
      isLoading,
      isSaving,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'DiscountRulesState(rules: $rules, activeRules: $activeRules, productRules: $productRules, searchResults: $searchResults, selectedRule: $selectedRule, isLoading: $isLoading, isSaving: $isSaving, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class $DiscountRulesStateCopyWith<$Res> {
  factory $DiscountRulesStateCopyWith(
          DiscountRulesState value, $Res Function(DiscountRulesState) _then) =
      _$DiscountRulesStateCopyWithImpl;
  @useResult
  $Res call(
      {List<DiscountRule> rules,
      List<DiscountRule> activeRules,
      List<DiscountRule> productRules,
      List<DiscountRule> searchResults,
      DiscountRule? selectedRule,
      bool isLoading,
      bool isSaving,
      bool isWatching,
      String? errorMessage,
      String? successMessage});

  $DiscountRuleCopyWith<$Res>? get selectedRule;
}

/// @nodoc
class _$DiscountRulesStateCopyWithImpl<$Res>
    implements $DiscountRulesStateCopyWith<$Res> {
  _$DiscountRulesStateCopyWithImpl(this._self, this._then);

  final DiscountRulesState _self;
  final $Res Function(DiscountRulesState) _then;

  /// Create a copy of DiscountRulesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rules = null,
    Object? activeRules = null,
    Object? productRules = null,
    Object? searchResults = null,
    Object? selectedRule = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_self.copyWith(
      rules: null == rules
          ? _self.rules
          : rules // ignore: cast_nullable_to_non_nullable
              as List<DiscountRule>,
      activeRules: null == activeRules
          ? _self.activeRules
          : activeRules // ignore: cast_nullable_to_non_nullable
              as List<DiscountRule>,
      productRules: null == productRules
          ? _self.productRules
          : productRules // ignore: cast_nullable_to_non_nullable
              as List<DiscountRule>,
      searchResults: null == searchResults
          ? _self.searchResults
          : searchResults // ignore: cast_nullable_to_non_nullable
              as List<DiscountRule>,
      selectedRule: freezed == selectedRule
          ? _self.selectedRule
          : selectedRule // ignore: cast_nullable_to_non_nullable
              as DiscountRule?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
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
    ));
  }

  /// Create a copy of DiscountRulesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DiscountRuleCopyWith<$Res>? get selectedRule {
    if (_self.selectedRule == null) {
      return null;
    }

    return $DiscountRuleCopyWith<$Res>(_self.selectedRule!, (value) {
      return _then(_self.copyWith(selectedRule: value));
    });
  }
}

/// Adds pattern-matching-related methods to [DiscountRulesState].
extension DiscountRulesStatePatterns on DiscountRulesState {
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
    TResult Function(_DiscountRulesState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscountRulesState() when $default != null:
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
    TResult Function(_DiscountRulesState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscountRulesState():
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
    TResult? Function(_DiscountRulesState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscountRulesState() when $default != null:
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
            List<DiscountRule> rules,
            List<DiscountRule> activeRules,
            List<DiscountRule> productRules,
            List<DiscountRule> searchResults,
            DiscountRule? selectedRule,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            String? errorMessage,
            String? successMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscountRulesState() when $default != null:
        return $default(
            _that.rules,
            _that.activeRules,
            _that.productRules,
            _that.searchResults,
            _that.selectedRule,
            _that.isLoading,
            _that.isSaving,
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
            List<DiscountRule> rules,
            List<DiscountRule> activeRules,
            List<DiscountRule> productRules,
            List<DiscountRule> searchResults,
            DiscountRule? selectedRule,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            String? errorMessage,
            String? successMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscountRulesState():
        return $default(
            _that.rules,
            _that.activeRules,
            _that.productRules,
            _that.searchResults,
            _that.selectedRule,
            _that.isLoading,
            _that.isSaving,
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
            List<DiscountRule> rules,
            List<DiscountRule> activeRules,
            List<DiscountRule> productRules,
            List<DiscountRule> searchResults,
            DiscountRule? selectedRule,
            bool isLoading,
            bool isSaving,
            bool isWatching,
            String? errorMessage,
            String? successMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscountRulesState() when $default != null:
        return $default(
            _that.rules,
            _that.activeRules,
            _that.productRules,
            _that.searchResults,
            _that.selectedRule,
            _that.isLoading,
            _that.isSaving,
            _that.isWatching,
            _that.errorMessage,
            _that.successMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DiscountRulesState implements DiscountRulesState {
  const _DiscountRulesState(
      {final List<DiscountRule> rules = const [],
      final List<DiscountRule> activeRules = const [],
      final List<DiscountRule> productRules = const [],
      final List<DiscountRule> searchResults = const [],
      this.selectedRule,
      this.isLoading = false,
      this.isSaving = false,
      this.isWatching = false,
      this.errorMessage,
      this.successMessage})
      : _rules = rules,
        _activeRules = activeRules,
        _productRules = productRules,
        _searchResults = searchResults;

  final List<DiscountRule> _rules;
  @override
  @JsonKey()
  List<DiscountRule> get rules {
    if (_rules is EqualUnmodifiableListView) return _rules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rules);
  }

  final List<DiscountRule> _activeRules;
  @override
  @JsonKey()
  List<DiscountRule> get activeRules {
    if (_activeRules is EqualUnmodifiableListView) return _activeRules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeRules);
  }

  final List<DiscountRule> _productRules;
  @override
  @JsonKey()
  List<DiscountRule> get productRules {
    if (_productRules is EqualUnmodifiableListView) return _productRules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_productRules);
  }

  final List<DiscountRule> _searchResults;
  @override
  @JsonKey()
  List<DiscountRule> get searchResults {
    if (_searchResults is EqualUnmodifiableListView) return _searchResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchResults);
  }

  @override
  final DiscountRule? selectedRule;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSaving;
  @override
  @JsonKey()
  final bool isWatching;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  /// Create a copy of DiscountRulesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DiscountRulesStateCopyWith<_DiscountRulesState> get copyWith =>
      __$DiscountRulesStateCopyWithImpl<_DiscountRulesState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DiscountRulesState &&
            const DeepCollectionEquality().equals(other._rules, _rules) &&
            const DeepCollectionEquality()
                .equals(other._activeRules, _activeRules) &&
            const DeepCollectionEquality()
                .equals(other._productRules, _productRules) &&
            const DeepCollectionEquality()
                .equals(other._searchResults, _searchResults) &&
            (identical(other.selectedRule, selectedRule) ||
                other.selectedRule == selectedRule) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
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
      const DeepCollectionEquality().hash(_rules),
      const DeepCollectionEquality().hash(_activeRules),
      const DeepCollectionEquality().hash(_productRules),
      const DeepCollectionEquality().hash(_searchResults),
      selectedRule,
      isLoading,
      isSaving,
      isWatching,
      errorMessage,
      successMessage);

  @override
  String toString() {
    return 'DiscountRulesState(rules: $rules, activeRules: $activeRules, productRules: $productRules, searchResults: $searchResults, selectedRule: $selectedRule, isLoading: $isLoading, isSaving: $isSaving, isWatching: $isWatching, errorMessage: $errorMessage, successMessage: $successMessage)';
  }
}

/// @nodoc
abstract mixin class _$DiscountRulesStateCopyWith<$Res>
    implements $DiscountRulesStateCopyWith<$Res> {
  factory _$DiscountRulesStateCopyWith(
          _DiscountRulesState value, $Res Function(_DiscountRulesState) _then) =
      __$DiscountRulesStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<DiscountRule> rules,
      List<DiscountRule> activeRules,
      List<DiscountRule> productRules,
      List<DiscountRule> searchResults,
      DiscountRule? selectedRule,
      bool isLoading,
      bool isSaving,
      bool isWatching,
      String? errorMessage,
      String? successMessage});

  @override
  $DiscountRuleCopyWith<$Res>? get selectedRule;
}

/// @nodoc
class __$DiscountRulesStateCopyWithImpl<$Res>
    implements _$DiscountRulesStateCopyWith<$Res> {
  __$DiscountRulesStateCopyWithImpl(this._self, this._then);

  final _DiscountRulesState _self;
  final $Res Function(_DiscountRulesState) _then;

  /// Create a copy of DiscountRulesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? rules = null,
    Object? activeRules = null,
    Object? productRules = null,
    Object? searchResults = null,
    Object? selectedRule = freezed,
    Object? isLoading = null,
    Object? isSaving = null,
    Object? isWatching = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_DiscountRulesState(
      rules: null == rules
          ? _self._rules
          : rules // ignore: cast_nullable_to_non_nullable
              as List<DiscountRule>,
      activeRules: null == activeRules
          ? _self._activeRules
          : activeRules // ignore: cast_nullable_to_non_nullable
              as List<DiscountRule>,
      productRules: null == productRules
          ? _self._productRules
          : productRules // ignore: cast_nullable_to_non_nullable
              as List<DiscountRule>,
      searchResults: null == searchResults
          ? _self._searchResults
          : searchResults // ignore: cast_nullable_to_non_nullable
              as List<DiscountRule>,
      selectedRule: freezed == selectedRule
          ? _self.selectedRule
          : selectedRule // ignore: cast_nullable_to_non_nullable
              as DiscountRule?,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _self.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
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
    ));
  }

  /// Create a copy of DiscountRulesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DiscountRuleCopyWith<$Res>? get selectedRule {
    if (_self.selectedRule == null) {
      return null;
    }

    return $DiscountRuleCopyWith<$Res>(_self.selectedRule!, (value) {
      return _then(_self.copyWith(selectedRule: value));
    });
  }
}

// dart format on
