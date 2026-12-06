// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupons_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CouponsState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CouponsState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponsState()';
  }
}

/// @nodoc
class $CouponsStateCopyWith<$Res> {
  $CouponsStateCopyWith(CouponsState _, $Res Function(CouponsState) __);
}

/// Adds pattern-matching-related methods to [CouponsState].
extension CouponsStatePatterns on CouponsState {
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
    TResult Function(CouponsInitial value)? initial,
    TResult Function(CouponsLoading value)? loading,
    TResult Function(CouponsLoaded value)? loaded,
    TResult Function(CouponsActiveLoaded value)? activeLoaded,
    TResult Function(CouponsSearchLoaded value)? searchLoaded,
    TResult Function(CouponSelected value)? selected,
    TResult Function(CouponValidationResult value)? validationResult,
    TResult Function(CouponsOperationSuccess value)? operationSuccess,
    TResult Function(CouponDeleted value)? deleted,
    TResult Function(CouponsError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CouponsInitial() when initial != null:
        return initial(_that);
      case CouponsLoading() when loading != null:
        return loading(_that);
      case CouponsLoaded() when loaded != null:
        return loaded(_that);
      case CouponsActiveLoaded() when activeLoaded != null:
        return activeLoaded(_that);
      case CouponsSearchLoaded() when searchLoaded != null:
        return searchLoaded(_that);
      case CouponSelected() when selected != null:
        return selected(_that);
      case CouponValidationResult() when validationResult != null:
        return validationResult(_that);
      case CouponsOperationSuccess() when operationSuccess != null:
        return operationSuccess(_that);
      case CouponDeleted() when deleted != null:
        return deleted(_that);
      case CouponsError() when error != null:
        return error(_that);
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
    required TResult Function(CouponsInitial value) initial,
    required TResult Function(CouponsLoading value) loading,
    required TResult Function(CouponsLoaded value) loaded,
    required TResult Function(CouponsActiveLoaded value) activeLoaded,
    required TResult Function(CouponsSearchLoaded value) searchLoaded,
    required TResult Function(CouponSelected value) selected,
    required TResult Function(CouponValidationResult value) validationResult,
    required TResult Function(CouponsOperationSuccess value) operationSuccess,
    required TResult Function(CouponDeleted value) deleted,
    required TResult Function(CouponsError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case CouponsInitial():
        return initial(_that);
      case CouponsLoading():
        return loading(_that);
      case CouponsLoaded():
        return loaded(_that);
      case CouponsActiveLoaded():
        return activeLoaded(_that);
      case CouponsSearchLoaded():
        return searchLoaded(_that);
      case CouponSelected():
        return selected(_that);
      case CouponValidationResult():
        return validationResult(_that);
      case CouponsOperationSuccess():
        return operationSuccess(_that);
      case CouponDeleted():
        return deleted(_that);
      case CouponsError():
        return error(_that);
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
    TResult? Function(CouponsInitial value)? initial,
    TResult? Function(CouponsLoading value)? loading,
    TResult? Function(CouponsLoaded value)? loaded,
    TResult? Function(CouponsActiveLoaded value)? activeLoaded,
    TResult? Function(CouponsSearchLoaded value)? searchLoaded,
    TResult? Function(CouponSelected value)? selected,
    TResult? Function(CouponValidationResult value)? validationResult,
    TResult? Function(CouponsOperationSuccess value)? operationSuccess,
    TResult? Function(CouponDeleted value)? deleted,
    TResult? Function(CouponsError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CouponsInitial() when initial != null:
        return initial(_that);
      case CouponsLoading() when loading != null:
        return loading(_that);
      case CouponsLoaded() when loaded != null:
        return loaded(_that);
      case CouponsActiveLoaded() when activeLoaded != null:
        return activeLoaded(_that);
      case CouponsSearchLoaded() when searchLoaded != null:
        return searchLoaded(_that);
      case CouponSelected() when selected != null:
        return selected(_that);
      case CouponValidationResult() when validationResult != null:
        return validationResult(_that);
      case CouponsOperationSuccess() when operationSuccess != null:
        return operationSuccess(_that);
      case CouponDeleted() when deleted != null:
        return deleted(_that);
      case CouponsError() when error != null:
        return error(_that);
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
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Coupon> coupons)? loaded,
    TResult Function(List<Coupon> coupons)? activeLoaded,
    TResult Function(List<Coupon> coupons, String query)? searchLoaded,
    TResult Function(Coupon? coupon)? selected,
    TResult Function(Coupon? coupon, String code)? validationResult,
    TResult Function(String message, int? id)? operationSuccess,
    TResult Function(int id)? deleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CouponsInitial() when initial != null:
        return initial();
      case CouponsLoading() when loading != null:
        return loading();
      case CouponsLoaded() when loaded != null:
        return loaded(_that.coupons);
      case CouponsActiveLoaded() when activeLoaded != null:
        return activeLoaded(_that.coupons);
      case CouponsSearchLoaded() when searchLoaded != null:
        return searchLoaded(_that.coupons, _that.query);
      case CouponSelected() when selected != null:
        return selected(_that.coupon);
      case CouponValidationResult() when validationResult != null:
        return validationResult(_that.coupon, _that.code);
      case CouponsOperationSuccess() when operationSuccess != null:
        return operationSuccess(_that.message, _that.id);
      case CouponDeleted() when deleted != null:
        return deleted(_that.id);
      case CouponsError() when error != null:
        return error(_that.message);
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
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Coupon> coupons) loaded,
    required TResult Function(List<Coupon> coupons) activeLoaded,
    required TResult Function(List<Coupon> coupons, String query) searchLoaded,
    required TResult Function(Coupon? coupon) selected,
    required TResult Function(Coupon? coupon, String code) validationResult,
    required TResult Function(String message, int? id) operationSuccess,
    required TResult Function(int id) deleted,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case CouponsInitial():
        return initial();
      case CouponsLoading():
        return loading();
      case CouponsLoaded():
        return loaded(_that.coupons);
      case CouponsActiveLoaded():
        return activeLoaded(_that.coupons);
      case CouponsSearchLoaded():
        return searchLoaded(_that.coupons, _that.query);
      case CouponSelected():
        return selected(_that.coupon);
      case CouponValidationResult():
        return validationResult(_that.coupon, _that.code);
      case CouponsOperationSuccess():
        return operationSuccess(_that.message, _that.id);
      case CouponDeleted():
        return deleted(_that.id);
      case CouponsError():
        return error(_that.message);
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
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Coupon> coupons)? loaded,
    TResult? Function(List<Coupon> coupons)? activeLoaded,
    TResult? Function(List<Coupon> coupons, String query)? searchLoaded,
    TResult? Function(Coupon? coupon)? selected,
    TResult? Function(Coupon? coupon, String code)? validationResult,
    TResult? Function(String message, int? id)? operationSuccess,
    TResult? Function(int id)? deleted,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CouponsInitial() when initial != null:
        return initial();
      case CouponsLoading() when loading != null:
        return loading();
      case CouponsLoaded() when loaded != null:
        return loaded(_that.coupons);
      case CouponsActiveLoaded() when activeLoaded != null:
        return activeLoaded(_that.coupons);
      case CouponsSearchLoaded() when searchLoaded != null:
        return searchLoaded(_that.coupons, _that.query);
      case CouponSelected() when selected != null:
        return selected(_that.coupon);
      case CouponValidationResult() when validationResult != null:
        return validationResult(_that.coupon, _that.code);
      case CouponsOperationSuccess() when operationSuccess != null:
        return operationSuccess(_that.message, _that.id);
      case CouponDeleted() when deleted != null:
        return deleted(_that.id);
      case CouponsError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CouponsInitial implements CouponsState {
  const CouponsInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CouponsInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponsState.initial()';
  }
}

/// @nodoc

class CouponsLoading implements CouponsState {
  const CouponsLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CouponsLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponsState.loading()';
  }
}

/// @nodoc

class CouponsLoaded implements CouponsState {
  const CouponsLoaded({required final List<Coupon> coupons})
      : _coupons = coupons;

  final List<Coupon> _coupons;
  List<Coupon> get coupons {
    if (_coupons is EqualUnmodifiableListView) return _coupons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_coupons);
  }

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponsLoadedCopyWith<CouponsLoaded> get copyWith =>
      _$CouponsLoadedCopyWithImpl<CouponsLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponsLoaded &&
            const DeepCollectionEquality().equals(other._coupons, _coupons));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_coupons));

  @override
  String toString() {
    return 'CouponsState.loaded(coupons: $coupons)';
  }
}

/// @nodoc
abstract mixin class $CouponsLoadedCopyWith<$Res>
    implements $CouponsStateCopyWith<$Res> {
  factory $CouponsLoadedCopyWith(
          CouponsLoaded value, $Res Function(CouponsLoaded) _then) =
      _$CouponsLoadedCopyWithImpl;
  @useResult
  $Res call({List<Coupon> coupons});
}

/// @nodoc
class _$CouponsLoadedCopyWithImpl<$Res>
    implements $CouponsLoadedCopyWith<$Res> {
  _$CouponsLoadedCopyWithImpl(this._self, this._then);

  final CouponsLoaded _self;
  final $Res Function(CouponsLoaded) _then;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coupons = null,
  }) {
    return _then(CouponsLoaded(
      coupons: null == coupons
          ? _self._coupons
          : coupons // ignore: cast_nullable_to_non_nullable
              as List<Coupon>,
    ));
  }
}

/// @nodoc

class CouponsActiveLoaded implements CouponsState {
  const CouponsActiveLoaded({required final List<Coupon> coupons})
      : _coupons = coupons;

  final List<Coupon> _coupons;
  List<Coupon> get coupons {
    if (_coupons is EqualUnmodifiableListView) return _coupons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_coupons);
  }

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponsActiveLoadedCopyWith<CouponsActiveLoaded> get copyWith =>
      _$CouponsActiveLoadedCopyWithImpl<CouponsActiveLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponsActiveLoaded &&
            const DeepCollectionEquality().equals(other._coupons, _coupons));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_coupons));

  @override
  String toString() {
    return 'CouponsState.activeLoaded(coupons: $coupons)';
  }
}

/// @nodoc
abstract mixin class $CouponsActiveLoadedCopyWith<$Res>
    implements $CouponsStateCopyWith<$Res> {
  factory $CouponsActiveLoadedCopyWith(
          CouponsActiveLoaded value, $Res Function(CouponsActiveLoaded) _then) =
      _$CouponsActiveLoadedCopyWithImpl;
  @useResult
  $Res call({List<Coupon> coupons});
}

/// @nodoc
class _$CouponsActiveLoadedCopyWithImpl<$Res>
    implements $CouponsActiveLoadedCopyWith<$Res> {
  _$CouponsActiveLoadedCopyWithImpl(this._self, this._then);

  final CouponsActiveLoaded _self;
  final $Res Function(CouponsActiveLoaded) _then;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coupons = null,
  }) {
    return _then(CouponsActiveLoaded(
      coupons: null == coupons
          ? _self._coupons
          : coupons // ignore: cast_nullable_to_non_nullable
              as List<Coupon>,
    ));
  }
}

/// @nodoc

class CouponsSearchLoaded implements CouponsState {
  const CouponsSearchLoaded(
      {required final List<Coupon> coupons, required this.query})
      : _coupons = coupons;

  final List<Coupon> _coupons;
  List<Coupon> get coupons {
    if (_coupons is EqualUnmodifiableListView) return _coupons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_coupons);
  }

  final String query;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponsSearchLoadedCopyWith<CouponsSearchLoaded> get copyWith =>
      _$CouponsSearchLoadedCopyWithImpl<CouponsSearchLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponsSearchLoaded &&
            const DeepCollectionEquality().equals(other._coupons, _coupons) &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_coupons), query);

  @override
  String toString() {
    return 'CouponsState.searchLoaded(coupons: $coupons, query: $query)';
  }
}

/// @nodoc
abstract mixin class $CouponsSearchLoadedCopyWith<$Res>
    implements $CouponsStateCopyWith<$Res> {
  factory $CouponsSearchLoadedCopyWith(
          CouponsSearchLoaded value, $Res Function(CouponsSearchLoaded) _then) =
      _$CouponsSearchLoadedCopyWithImpl;
  @useResult
  $Res call({List<Coupon> coupons, String query});
}

/// @nodoc
class _$CouponsSearchLoadedCopyWithImpl<$Res>
    implements $CouponsSearchLoadedCopyWith<$Res> {
  _$CouponsSearchLoadedCopyWithImpl(this._self, this._then);

  final CouponsSearchLoaded _self;
  final $Res Function(CouponsSearchLoaded) _then;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coupons = null,
    Object? query = null,
  }) {
    return _then(CouponsSearchLoaded(
      coupons: null == coupons
          ? _self._coupons
          : coupons // ignore: cast_nullable_to_non_nullable
              as List<Coupon>,
      query: null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CouponSelected implements CouponsState {
  const CouponSelected({required this.coupon});

  final Coupon? coupon;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponSelectedCopyWith<CouponSelected> get copyWith =>
      _$CouponSelectedCopyWithImpl<CouponSelected>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponSelected &&
            (identical(other.coupon, coupon) || other.coupon == coupon));
  }

  @override
  int get hashCode => Object.hash(runtimeType, coupon);

  @override
  String toString() {
    return 'CouponsState.selected(coupon: $coupon)';
  }
}

/// @nodoc
abstract mixin class $CouponSelectedCopyWith<$Res>
    implements $CouponsStateCopyWith<$Res> {
  factory $CouponSelectedCopyWith(
          CouponSelected value, $Res Function(CouponSelected) _then) =
      _$CouponSelectedCopyWithImpl;
  @useResult
  $Res call({Coupon? coupon});

  $CouponCopyWith<$Res>? get coupon;
}

/// @nodoc
class _$CouponSelectedCopyWithImpl<$Res>
    implements $CouponSelectedCopyWith<$Res> {
  _$CouponSelectedCopyWithImpl(this._self, this._then);

  final CouponSelected _self;
  final $Res Function(CouponSelected) _then;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coupon = freezed,
  }) {
    return _then(CouponSelected(
      coupon: freezed == coupon
          ? _self.coupon
          : coupon // ignore: cast_nullable_to_non_nullable
              as Coupon?,
    ));
  }

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CouponCopyWith<$Res>? get coupon {
    if (_self.coupon == null) {
      return null;
    }

    return $CouponCopyWith<$Res>(_self.coupon!, (value) {
      return _then(_self.copyWith(coupon: value));
    });
  }
}

/// @nodoc

class CouponValidationResult implements CouponsState {
  const CouponValidationResult({required this.coupon, required this.code});

  final Coupon? coupon;
  final String code;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponValidationResultCopyWith<CouponValidationResult> get copyWith =>
      _$CouponValidationResultCopyWithImpl<CouponValidationResult>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponValidationResult &&
            (identical(other.coupon, coupon) || other.coupon == coupon) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, coupon, code);

  @override
  String toString() {
    return 'CouponsState.validationResult(coupon: $coupon, code: $code)';
  }
}

/// @nodoc
abstract mixin class $CouponValidationResultCopyWith<$Res>
    implements $CouponsStateCopyWith<$Res> {
  factory $CouponValidationResultCopyWith(CouponValidationResult value,
          $Res Function(CouponValidationResult) _then) =
      _$CouponValidationResultCopyWithImpl;
  @useResult
  $Res call({Coupon? coupon, String code});

  $CouponCopyWith<$Res>? get coupon;
}

/// @nodoc
class _$CouponValidationResultCopyWithImpl<$Res>
    implements $CouponValidationResultCopyWith<$Res> {
  _$CouponValidationResultCopyWithImpl(this._self, this._then);

  final CouponValidationResult _self;
  final $Res Function(CouponValidationResult) _then;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coupon = freezed,
    Object? code = null,
  }) {
    return _then(CouponValidationResult(
      coupon: freezed == coupon
          ? _self.coupon
          : coupon // ignore: cast_nullable_to_non_nullable
              as Coupon?,
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CouponCopyWith<$Res>? get coupon {
    if (_self.coupon == null) {
      return null;
    }

    return $CouponCopyWith<$Res>(_self.coupon!, (value) {
      return _then(_self.copyWith(coupon: value));
    });
  }
}

/// @nodoc

class CouponsOperationSuccess implements CouponsState {
  const CouponsOperationSuccess({required this.message, this.id});

  final String message;
  final int? id;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponsOperationSuccessCopyWith<CouponsOperationSuccess> get copyWith =>
      _$CouponsOperationSuccessCopyWithImpl<CouponsOperationSuccess>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponsOperationSuccess &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, id);

  @override
  String toString() {
    return 'CouponsState.operationSuccess(message: $message, id: $id)';
  }
}

/// @nodoc
abstract mixin class $CouponsOperationSuccessCopyWith<$Res>
    implements $CouponsStateCopyWith<$Res> {
  factory $CouponsOperationSuccessCopyWith(CouponsOperationSuccess value,
          $Res Function(CouponsOperationSuccess) _then) =
      _$CouponsOperationSuccessCopyWithImpl;
  @useResult
  $Res call({String message, int? id});
}

/// @nodoc
class _$CouponsOperationSuccessCopyWithImpl<$Res>
    implements $CouponsOperationSuccessCopyWith<$Res> {
  _$CouponsOperationSuccessCopyWithImpl(this._self, this._then);

  final CouponsOperationSuccess _self;
  final $Res Function(CouponsOperationSuccess) _then;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? id = freezed,
  }) {
    return _then(CouponsOperationSuccess(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class CouponDeleted implements CouponsState {
  const CouponDeleted({required this.id});

  final int id;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponDeletedCopyWith<CouponDeleted> get copyWith =>
      _$CouponDeletedCopyWithImpl<CouponDeleted>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponDeleted &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'CouponsState.deleted(id: $id)';
  }
}

/// @nodoc
abstract mixin class $CouponDeletedCopyWith<$Res>
    implements $CouponsStateCopyWith<$Res> {
  factory $CouponDeletedCopyWith(
          CouponDeleted value, $Res Function(CouponDeleted) _then) =
      _$CouponDeletedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$CouponDeletedCopyWithImpl<$Res>
    implements $CouponDeletedCopyWith<$Res> {
  _$CouponDeletedCopyWithImpl(this._self, this._then);

  final CouponDeleted _self;
  final $Res Function(CouponDeleted) _then;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(CouponDeleted(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CouponsError implements CouponsState {
  const CouponsError({required this.message});

  final String message;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponsErrorCopyWith<CouponsError> get copyWith =>
      _$CouponsErrorCopyWithImpl<CouponsError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponsError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CouponsState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CouponsErrorCopyWith<$Res>
    implements $CouponsStateCopyWith<$Res> {
  factory $CouponsErrorCopyWith(
          CouponsError value, $Res Function(CouponsError) _then) =
      _$CouponsErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CouponsErrorCopyWithImpl<$Res> implements $CouponsErrorCopyWith<$Res> {
  _$CouponsErrorCopyWithImpl(this._self, this._then);

  final CouponsError _self;
  final $Res Function(CouponsError) _then;

  /// Create a copy of CouponsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CouponsError(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
