// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon_usages_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CouponUsagesState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CouponUsagesState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponUsagesState()';
  }
}

/// @nodoc
class $CouponUsagesStateCopyWith<$Res> {
  $CouponUsagesStateCopyWith(
      CouponUsagesState _, $Res Function(CouponUsagesState) __);
}

/// Adds pattern-matching-related methods to [CouponUsagesState].
extension CouponUsagesStatePatterns on CouponUsagesState {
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
    TResult Function(CouponUsagesInitial value)? initial,
    TResult Function(CouponUsagesLoading value)? loading,
    TResult Function(CouponUsagesLoaded value)? loaded,
    TResult Function(CouponUsageCountLoaded value)? countLoaded,
    TResult Function(CouponUsagesOperationSuccess value)? operationSuccess,
    TResult Function(CouponUsageReversed value)? reversed,
    TResult Function(CouponUsagesError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CouponUsagesInitial() when initial != null:
        return initial(_that);
      case CouponUsagesLoading() when loading != null:
        return loading(_that);
      case CouponUsagesLoaded() when loaded != null:
        return loaded(_that);
      case CouponUsageCountLoaded() when countLoaded != null:
        return countLoaded(_that);
      case CouponUsagesOperationSuccess() when operationSuccess != null:
        return operationSuccess(_that);
      case CouponUsageReversed() when reversed != null:
        return reversed(_that);
      case CouponUsagesError() when error != null:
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
    required TResult Function(CouponUsagesInitial value) initial,
    required TResult Function(CouponUsagesLoading value) loading,
    required TResult Function(CouponUsagesLoaded value) loaded,
    required TResult Function(CouponUsageCountLoaded value) countLoaded,
    required TResult Function(CouponUsagesOperationSuccess value)
        operationSuccess,
    required TResult Function(CouponUsageReversed value) reversed,
    required TResult Function(CouponUsagesError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case CouponUsagesInitial():
        return initial(_that);
      case CouponUsagesLoading():
        return loading(_that);
      case CouponUsagesLoaded():
        return loaded(_that);
      case CouponUsageCountLoaded():
        return countLoaded(_that);
      case CouponUsagesOperationSuccess():
        return operationSuccess(_that);
      case CouponUsageReversed():
        return reversed(_that);
      case CouponUsagesError():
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
    TResult? Function(CouponUsagesInitial value)? initial,
    TResult? Function(CouponUsagesLoading value)? loading,
    TResult? Function(CouponUsagesLoaded value)? loaded,
    TResult? Function(CouponUsageCountLoaded value)? countLoaded,
    TResult? Function(CouponUsagesOperationSuccess value)? operationSuccess,
    TResult? Function(CouponUsageReversed value)? reversed,
    TResult? Function(CouponUsagesError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CouponUsagesInitial() when initial != null:
        return initial(_that);
      case CouponUsagesLoading() when loading != null:
        return loading(_that);
      case CouponUsagesLoaded() when loaded != null:
        return loaded(_that);
      case CouponUsageCountLoaded() when countLoaded != null:
        return countLoaded(_that);
      case CouponUsagesOperationSuccess() when operationSuccess != null:
        return operationSuccess(_that);
      case CouponUsageReversed() when reversed != null:
        return reversed(_that);
      case CouponUsagesError() when error != null:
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
    TResult Function(List<CouponUsage> usages)? loaded,
    TResult Function(int count, int couponId, int? customerId)? countLoaded,
    TResult Function(String message, int? id)? operationSuccess,
    TResult Function(int usageId)? reversed,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CouponUsagesInitial() when initial != null:
        return initial();
      case CouponUsagesLoading() when loading != null:
        return loading();
      case CouponUsagesLoaded() when loaded != null:
        return loaded(_that.usages);
      case CouponUsageCountLoaded() when countLoaded != null:
        return countLoaded(_that.count, _that.couponId, _that.customerId);
      case CouponUsagesOperationSuccess() when operationSuccess != null:
        return operationSuccess(_that.message, _that.id);
      case CouponUsageReversed() when reversed != null:
        return reversed(_that.usageId);
      case CouponUsagesError() when error != null:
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
    required TResult Function(List<CouponUsage> usages) loaded,
    required TResult Function(int count, int couponId, int? customerId)
        countLoaded,
    required TResult Function(String message, int? id) operationSuccess,
    required TResult Function(int usageId) reversed,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case CouponUsagesInitial():
        return initial();
      case CouponUsagesLoading():
        return loading();
      case CouponUsagesLoaded():
        return loaded(_that.usages);
      case CouponUsageCountLoaded():
        return countLoaded(_that.count, _that.couponId, _that.customerId);
      case CouponUsagesOperationSuccess():
        return operationSuccess(_that.message, _that.id);
      case CouponUsageReversed():
        return reversed(_that.usageId);
      case CouponUsagesError():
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
    TResult? Function(List<CouponUsage> usages)? loaded,
    TResult? Function(int count, int couponId, int? customerId)? countLoaded,
    TResult? Function(String message, int? id)? operationSuccess,
    TResult? Function(int usageId)? reversed,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CouponUsagesInitial() when initial != null:
        return initial();
      case CouponUsagesLoading() when loading != null:
        return loading();
      case CouponUsagesLoaded() when loaded != null:
        return loaded(_that.usages);
      case CouponUsageCountLoaded() when countLoaded != null:
        return countLoaded(_that.count, _that.couponId, _that.customerId);
      case CouponUsagesOperationSuccess() when operationSuccess != null:
        return operationSuccess(_that.message, _that.id);
      case CouponUsageReversed() when reversed != null:
        return reversed(_that.usageId);
      case CouponUsagesError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CouponUsagesInitial implements CouponUsagesState {
  const CouponUsagesInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CouponUsagesInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponUsagesState.initial()';
  }
}

/// @nodoc

class CouponUsagesLoading implements CouponUsagesState {
  const CouponUsagesLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CouponUsagesLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CouponUsagesState.loading()';
  }
}

/// @nodoc

class CouponUsagesLoaded implements CouponUsagesState {
  const CouponUsagesLoaded({required final List<CouponUsage> usages})
      : _usages = usages;

  final List<CouponUsage> _usages;
  List<CouponUsage> get usages {
    if (_usages is EqualUnmodifiableListView) return _usages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_usages);
  }

  /// Create a copy of CouponUsagesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponUsagesLoadedCopyWith<CouponUsagesLoaded> get copyWith =>
      _$CouponUsagesLoadedCopyWithImpl<CouponUsagesLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponUsagesLoaded &&
            const DeepCollectionEquality().equals(other._usages, _usages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_usages));

  @override
  String toString() {
    return 'CouponUsagesState.loaded(usages: $usages)';
  }
}

/// @nodoc
abstract mixin class $CouponUsagesLoadedCopyWith<$Res>
    implements $CouponUsagesStateCopyWith<$Res> {
  factory $CouponUsagesLoadedCopyWith(
          CouponUsagesLoaded value, $Res Function(CouponUsagesLoaded) _then) =
      _$CouponUsagesLoadedCopyWithImpl;
  @useResult
  $Res call({List<CouponUsage> usages});
}

/// @nodoc
class _$CouponUsagesLoadedCopyWithImpl<$Res>
    implements $CouponUsagesLoadedCopyWith<$Res> {
  _$CouponUsagesLoadedCopyWithImpl(this._self, this._then);

  final CouponUsagesLoaded _self;
  final $Res Function(CouponUsagesLoaded) _then;

  /// Create a copy of CouponUsagesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? usages = null,
  }) {
    return _then(CouponUsagesLoaded(
      usages: null == usages
          ? _self._usages
          : usages // ignore: cast_nullable_to_non_nullable
              as List<CouponUsage>,
    ));
  }
}

/// @nodoc

class CouponUsageCountLoaded implements CouponUsagesState {
  const CouponUsageCountLoaded(
      {required this.count, required this.couponId, this.customerId});

  final int count;
  final int couponId;
  final int? customerId;

  /// Create a copy of CouponUsagesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponUsageCountLoadedCopyWith<CouponUsageCountLoaded> get copyWith =>
      _$CouponUsageCountLoadedCopyWithImpl<CouponUsageCountLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponUsageCountLoaded &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.couponId, couponId) ||
                other.couponId == couponId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, count, couponId, customerId);

  @override
  String toString() {
    return 'CouponUsagesState.countLoaded(count: $count, couponId: $couponId, customerId: $customerId)';
  }
}

/// @nodoc
abstract mixin class $CouponUsageCountLoadedCopyWith<$Res>
    implements $CouponUsagesStateCopyWith<$Res> {
  factory $CouponUsageCountLoadedCopyWith(CouponUsageCountLoaded value,
          $Res Function(CouponUsageCountLoaded) _then) =
      _$CouponUsageCountLoadedCopyWithImpl;
  @useResult
  $Res call({int count, int couponId, int? customerId});
}

/// @nodoc
class _$CouponUsageCountLoadedCopyWithImpl<$Res>
    implements $CouponUsageCountLoadedCopyWith<$Res> {
  _$CouponUsageCountLoadedCopyWithImpl(this._self, this._then);

  final CouponUsageCountLoaded _self;
  final $Res Function(CouponUsageCountLoaded) _then;

  /// Create a copy of CouponUsagesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? count = null,
    Object? couponId = null,
    Object? customerId = freezed,
  }) {
    return _then(CouponUsageCountLoaded(
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      couponId: null == couponId
          ? _self.couponId
          : couponId // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: freezed == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class CouponUsagesOperationSuccess implements CouponUsagesState {
  const CouponUsagesOperationSuccess({required this.message, this.id});

  final String message;
  final int? id;

  /// Create a copy of CouponUsagesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponUsagesOperationSuccessCopyWith<CouponUsagesOperationSuccess>
      get copyWith => _$CouponUsagesOperationSuccessCopyWithImpl<
          CouponUsagesOperationSuccess>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponUsagesOperationSuccess &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, id);

  @override
  String toString() {
    return 'CouponUsagesState.operationSuccess(message: $message, id: $id)';
  }
}

/// @nodoc
abstract mixin class $CouponUsagesOperationSuccessCopyWith<$Res>
    implements $CouponUsagesStateCopyWith<$Res> {
  factory $CouponUsagesOperationSuccessCopyWith(
          CouponUsagesOperationSuccess value,
          $Res Function(CouponUsagesOperationSuccess) _then) =
      _$CouponUsagesOperationSuccessCopyWithImpl;
  @useResult
  $Res call({String message, int? id});
}

/// @nodoc
class _$CouponUsagesOperationSuccessCopyWithImpl<$Res>
    implements $CouponUsagesOperationSuccessCopyWith<$Res> {
  _$CouponUsagesOperationSuccessCopyWithImpl(this._self, this._then);

  final CouponUsagesOperationSuccess _self;
  final $Res Function(CouponUsagesOperationSuccess) _then;

  /// Create a copy of CouponUsagesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? id = freezed,
  }) {
    return _then(CouponUsagesOperationSuccess(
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

class CouponUsageReversed implements CouponUsagesState {
  const CouponUsageReversed({required this.usageId});

  final int usageId;

  /// Create a copy of CouponUsagesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponUsageReversedCopyWith<CouponUsageReversed> get copyWith =>
      _$CouponUsageReversedCopyWithImpl<CouponUsageReversed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponUsageReversed &&
            (identical(other.usageId, usageId) || other.usageId == usageId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, usageId);

  @override
  String toString() {
    return 'CouponUsagesState.reversed(usageId: $usageId)';
  }
}

/// @nodoc
abstract mixin class $CouponUsageReversedCopyWith<$Res>
    implements $CouponUsagesStateCopyWith<$Res> {
  factory $CouponUsageReversedCopyWith(
          CouponUsageReversed value, $Res Function(CouponUsageReversed) _then) =
      _$CouponUsageReversedCopyWithImpl;
  @useResult
  $Res call({int usageId});
}

/// @nodoc
class _$CouponUsageReversedCopyWithImpl<$Res>
    implements $CouponUsageReversedCopyWith<$Res> {
  _$CouponUsageReversedCopyWithImpl(this._self, this._then);

  final CouponUsageReversed _self;
  final $Res Function(CouponUsageReversed) _then;

  /// Create a copy of CouponUsagesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? usageId = null,
  }) {
    return _then(CouponUsageReversed(
      usageId: null == usageId
          ? _self.usageId
          : usageId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CouponUsagesError implements CouponUsagesState {
  const CouponUsagesError({required this.message});

  final String message;

  /// Create a copy of CouponUsagesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CouponUsagesErrorCopyWith<CouponUsagesError> get copyWith =>
      _$CouponUsagesErrorCopyWithImpl<CouponUsagesError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CouponUsagesError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CouponUsagesState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CouponUsagesErrorCopyWith<$Res>
    implements $CouponUsagesStateCopyWith<$Res> {
  factory $CouponUsagesErrorCopyWith(
          CouponUsagesError value, $Res Function(CouponUsagesError) _then) =
      _$CouponUsagesErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CouponUsagesErrorCopyWithImpl<$Res>
    implements $CouponUsagesErrorCopyWith<$Res> {
  _$CouponUsagesErrorCopyWithImpl(this._self, this._then);

  final CouponUsagesError _self;
  final $Res Function(CouponUsagesError) _then;

  /// Create a copy of CouponUsagesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CouponUsagesError(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
