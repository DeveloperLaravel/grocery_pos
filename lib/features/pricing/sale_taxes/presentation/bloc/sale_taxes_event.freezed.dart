// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sale_taxes_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SaleTaxesEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SaleTaxesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SaleTaxesEvent()';
  }
}

/// @nodoc
class $SaleTaxesEventCopyWith<$Res> {
  $SaleTaxesEventCopyWith(SaleTaxesEvent _, $Res Function(SaleTaxesEvent) __);
}

/// Adds pattern-matching-related methods to [SaleTaxesEvent].
extension SaleTaxesEventPatterns on SaleTaxesEvent {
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
    TResult Function(_Load value)? load,
    TResult Function(_Watch value)? watch,
    TResult Function(_GetById value)? getById,
    TResult Function(_GetByProduct value)? getByProduct,
    TResult Function(_GetTotal value)? getTotal,
    TResult Function(_Insert value)? insert,
    TResult Function(_InsertMany value)? insertMany,
    TResult Function(_Replace value)? replace,
    TResult Function(_WatchUpdated value)? watchUpdated,
    TResult Function(_WatchError value)? watchError,
    TResult Function(_DeleteBySale value)? deleteBySale,
    TResult Function(_Clear value)? clear,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Load() when load != null:
        return load(_that);
      case _Watch() when watch != null:
        return watch(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _GetByProduct() when getByProduct != null:
        return getByProduct(_that);
      case _GetTotal() when getTotal != null:
        return getTotal(_that);
      case _Insert() when insert != null:
        return insert(_that);
      case _InsertMany() when insertMany != null:
        return insertMany(_that);
      case _Replace() when replace != null:
        return replace(_that);
      case _WatchUpdated() when watchUpdated != null:
        return watchUpdated(_that);
      case _WatchError() when watchError != null:
        return watchError(_that);
      case _DeleteBySale() when deleteBySale != null:
        return deleteBySale(_that);
      case _Clear() when clear != null:
        return clear(_that);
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
    required TResult Function(_Load value) load,
    required TResult Function(_Watch value) watch,
    required TResult Function(_GetById value) getById,
    required TResult Function(_GetByProduct value) getByProduct,
    required TResult Function(_GetTotal value) getTotal,
    required TResult Function(_Insert value) insert,
    required TResult Function(_InsertMany value) insertMany,
    required TResult Function(_Replace value) replace,
    required TResult Function(_WatchUpdated value) watchUpdated,
    required TResult Function(_WatchError value) watchError,
    required TResult Function(_DeleteBySale value) deleteBySale,
    required TResult Function(_Clear value) clear,
  }) {
    final _that = this;
    switch (_that) {
      case _Load():
        return load(_that);
      case _Watch():
        return watch(_that);
      case _GetById():
        return getById(_that);
      case _GetByProduct():
        return getByProduct(_that);
      case _GetTotal():
        return getTotal(_that);
      case _Insert():
        return insert(_that);
      case _InsertMany():
        return insertMany(_that);
      case _Replace():
        return replace(_that);
      case _WatchUpdated():
        return watchUpdated(_that);
      case _WatchError():
        return watchError(_that);
      case _DeleteBySale():
        return deleteBySale(_that);
      case _Clear():
        return clear(_that);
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
    TResult? Function(_Load value)? load,
    TResult? Function(_Watch value)? watch,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_GetByProduct value)? getByProduct,
    TResult? Function(_GetTotal value)? getTotal,
    TResult? Function(_Insert value)? insert,
    TResult? Function(_InsertMany value)? insertMany,
    TResult? Function(_Replace value)? replace,
    TResult? Function(_WatchUpdated value)? watchUpdated,
    TResult? Function(_WatchError value)? watchError,
    TResult? Function(_DeleteBySale value)? deleteBySale,
    TResult? Function(_Clear value)? clear,
  }) {
    final _that = this;
    switch (_that) {
      case _Load() when load != null:
        return load(_that);
      case _Watch() when watch != null:
        return watch(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _GetByProduct() when getByProduct != null:
        return getByProduct(_that);
      case _GetTotal() when getTotal != null:
        return getTotal(_that);
      case _Insert() when insert != null:
        return insert(_that);
      case _InsertMany() when insertMany != null:
        return insertMany(_that);
      case _Replace() when replace != null:
        return replace(_that);
      case _WatchUpdated() when watchUpdated != null:
        return watchUpdated(_that);
      case _WatchError() when watchError != null:
        return watchError(_that);
      case _DeleteBySale() when deleteBySale != null:
        return deleteBySale(_that);
      case _Clear() when clear != null:
        return clear(_that);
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
    TResult Function(int saleId)? load,
    TResult Function(int saleId)? watch,
    TResult Function(int id)? getById,
    TResult Function(int productId)? getByProduct,
    TResult Function(int saleId)? getTotal,
    TResult Function(SaleTax tax)? insert,
    TResult Function(List<SaleTax> taxes)? insertMany,
    TResult Function(int saleId, List<SaleTax> taxes)? replace,
    TResult Function(List<SaleTax> taxes)? watchUpdated,
    TResult Function(String message)? watchError,
    TResult Function(int saleId)? deleteBySale,
    TResult Function()? clear,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Load() when load != null:
        return load(_that.saleId);
      case _Watch() when watch != null:
        return watch(_that.saleId);
      case _GetById() when getById != null:
        return getById(_that.id);
      case _GetByProduct() when getByProduct != null:
        return getByProduct(_that.productId);
      case _GetTotal() when getTotal != null:
        return getTotal(_that.saleId);
      case _Insert() when insert != null:
        return insert(_that.tax);
      case _InsertMany() when insertMany != null:
        return insertMany(_that.taxes);
      case _Replace() when replace != null:
        return replace(_that.saleId, _that.taxes);
      case _WatchUpdated() when watchUpdated != null:
        return watchUpdated(_that.taxes);
      case _WatchError() when watchError != null:
        return watchError(_that.message);
      case _DeleteBySale() when deleteBySale != null:
        return deleteBySale(_that.saleId);
      case _Clear() when clear != null:
        return clear();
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
    required TResult Function(int saleId) load,
    required TResult Function(int saleId) watch,
    required TResult Function(int id) getById,
    required TResult Function(int productId) getByProduct,
    required TResult Function(int saleId) getTotal,
    required TResult Function(SaleTax tax) insert,
    required TResult Function(List<SaleTax> taxes) insertMany,
    required TResult Function(int saleId, List<SaleTax> taxes) replace,
    required TResult Function(List<SaleTax> taxes) watchUpdated,
    required TResult Function(String message) watchError,
    required TResult Function(int saleId) deleteBySale,
    required TResult Function() clear,
  }) {
    final _that = this;
    switch (_that) {
      case _Load():
        return load(_that.saleId);
      case _Watch():
        return watch(_that.saleId);
      case _GetById():
        return getById(_that.id);
      case _GetByProduct():
        return getByProduct(_that.productId);
      case _GetTotal():
        return getTotal(_that.saleId);
      case _Insert():
        return insert(_that.tax);
      case _InsertMany():
        return insertMany(_that.taxes);
      case _Replace():
        return replace(_that.saleId, _that.taxes);
      case _WatchUpdated():
        return watchUpdated(_that.taxes);
      case _WatchError():
        return watchError(_that.message);
      case _DeleteBySale():
        return deleteBySale(_that.saleId);
      case _Clear():
        return clear();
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
    TResult? Function(int saleId)? load,
    TResult? Function(int saleId)? watch,
    TResult? Function(int id)? getById,
    TResult? Function(int productId)? getByProduct,
    TResult? Function(int saleId)? getTotal,
    TResult? Function(SaleTax tax)? insert,
    TResult? Function(List<SaleTax> taxes)? insertMany,
    TResult? Function(int saleId, List<SaleTax> taxes)? replace,
    TResult? Function(List<SaleTax> taxes)? watchUpdated,
    TResult? Function(String message)? watchError,
    TResult? Function(int saleId)? deleteBySale,
    TResult? Function()? clear,
  }) {
    final _that = this;
    switch (_that) {
      case _Load() when load != null:
        return load(_that.saleId);
      case _Watch() when watch != null:
        return watch(_that.saleId);
      case _GetById() when getById != null:
        return getById(_that.id);
      case _GetByProduct() when getByProduct != null:
        return getByProduct(_that.productId);
      case _GetTotal() when getTotal != null:
        return getTotal(_that.saleId);
      case _Insert() when insert != null:
        return insert(_that.tax);
      case _InsertMany() when insertMany != null:
        return insertMany(_that.taxes);
      case _Replace() when replace != null:
        return replace(_that.saleId, _that.taxes);
      case _WatchUpdated() when watchUpdated != null:
        return watchUpdated(_that.taxes);
      case _WatchError() when watchError != null:
        return watchError(_that.message);
      case _DeleteBySale() when deleteBySale != null:
        return deleteBySale(_that.saleId);
      case _Clear() when clear != null:
        return clear();
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Load implements SaleTaxesEvent {
  const _Load(this.saleId);

  final int saleId;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoadCopyWith<_Load> get copyWith =>
      __$LoadCopyWithImpl<_Load>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Load &&
            (identical(other.saleId, saleId) || other.saleId == saleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, saleId);

  @override
  String toString() {
    return 'SaleTaxesEvent.load(saleId: $saleId)';
  }
}

/// @nodoc
abstract mixin class _$LoadCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$LoadCopyWith(_Load value, $Res Function(_Load) _then) =
      __$LoadCopyWithImpl;
  @useResult
  $Res call({int saleId});
}

/// @nodoc
class __$LoadCopyWithImpl<$Res> implements _$LoadCopyWith<$Res> {
  __$LoadCopyWithImpl(this._self, this._then);

  final _Load _self;
  final $Res Function(_Load) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleId = null,
  }) {
    return _then(_Load(
      null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _Watch implements SaleTaxesEvent {
  const _Watch(this.saleId);

  final int saleId;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WatchCopyWith<_Watch> get copyWith =>
      __$WatchCopyWithImpl<_Watch>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Watch &&
            (identical(other.saleId, saleId) || other.saleId == saleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, saleId);

  @override
  String toString() {
    return 'SaleTaxesEvent.watch(saleId: $saleId)';
  }
}

/// @nodoc
abstract mixin class _$WatchCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$WatchCopyWith(_Watch value, $Res Function(_Watch) _then) =
      __$WatchCopyWithImpl;
  @useResult
  $Res call({int saleId});
}

/// @nodoc
class __$WatchCopyWithImpl<$Res> implements _$WatchCopyWith<$Res> {
  __$WatchCopyWithImpl(this._self, this._then);

  final _Watch _self;
  final $Res Function(_Watch) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleId = null,
  }) {
    return _then(_Watch(
      null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _GetById implements SaleTaxesEvent {
  const _GetById(this.id);

  final int id;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetByIdCopyWith<_GetById> get copyWith =>
      __$GetByIdCopyWithImpl<_GetById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'SaleTaxesEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class _$GetByIdCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$GetByIdCopyWith(_GetById value, $Res Function(_GetById) _then) =
      __$GetByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$GetByIdCopyWithImpl<$Res> implements _$GetByIdCopyWith<$Res> {
  __$GetByIdCopyWithImpl(this._self, this._then);

  final _GetById _self;
  final $Res Function(_GetById) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(_GetById(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _GetByProduct implements SaleTaxesEvent {
  const _GetByProduct(this.productId);

  final int productId;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetByProductCopyWith<_GetByProduct> get copyWith =>
      __$GetByProductCopyWithImpl<_GetByProduct>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetByProduct &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'SaleTaxesEvent.getByProduct(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class _$GetByProductCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$GetByProductCopyWith(
          _GetByProduct value, $Res Function(_GetByProduct) _then) =
      __$GetByProductCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class __$GetByProductCopyWithImpl<$Res>
    implements _$GetByProductCopyWith<$Res> {
  __$GetByProductCopyWithImpl(this._self, this._then);

  final _GetByProduct _self;
  final $Res Function(_GetByProduct) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(_GetByProduct(
      null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _GetTotal implements SaleTaxesEvent {
  const _GetTotal(this.saleId);

  final int saleId;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetTotalCopyWith<_GetTotal> get copyWith =>
      __$GetTotalCopyWithImpl<_GetTotal>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetTotal &&
            (identical(other.saleId, saleId) || other.saleId == saleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, saleId);

  @override
  String toString() {
    return 'SaleTaxesEvent.getTotal(saleId: $saleId)';
  }
}

/// @nodoc
abstract mixin class _$GetTotalCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$GetTotalCopyWith(_GetTotal value, $Res Function(_GetTotal) _then) =
      __$GetTotalCopyWithImpl;
  @useResult
  $Res call({int saleId});
}

/// @nodoc
class __$GetTotalCopyWithImpl<$Res> implements _$GetTotalCopyWith<$Res> {
  __$GetTotalCopyWithImpl(this._self, this._then);

  final _GetTotal _self;
  final $Res Function(_GetTotal) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleId = null,
  }) {
    return _then(_GetTotal(
      null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _Insert implements SaleTaxesEvent {
  const _Insert(this.tax);

  final SaleTax tax;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InsertCopyWith<_Insert> get copyWith =>
      __$InsertCopyWithImpl<_Insert>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Insert &&
            (identical(other.tax, tax) || other.tax == tax));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tax);

  @override
  String toString() {
    return 'SaleTaxesEvent.insert(tax: $tax)';
  }
}

/// @nodoc
abstract mixin class _$InsertCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$InsertCopyWith(_Insert value, $Res Function(_Insert) _then) =
      __$InsertCopyWithImpl;
  @useResult
  $Res call({SaleTax tax});

  $SaleTaxCopyWith<$Res> get tax;
}

/// @nodoc
class __$InsertCopyWithImpl<$Res> implements _$InsertCopyWith<$Res> {
  __$InsertCopyWithImpl(this._self, this._then);

  final _Insert _self;
  final $Res Function(_Insert) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tax = null,
  }) {
    return _then(_Insert(
      null == tax
          ? _self.tax
          : tax // ignore: cast_nullable_to_non_nullable
              as SaleTax,
    ));
  }

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SaleTaxCopyWith<$Res> get tax {
    return $SaleTaxCopyWith<$Res>(_self.tax, (value) {
      return _then(_self.copyWith(tax: value));
    });
  }
}

/// @nodoc

class _InsertMany implements SaleTaxesEvent {
  const _InsertMany(final List<SaleTax> taxes) : _taxes = taxes;

  final List<SaleTax> _taxes;
  List<SaleTax> get taxes {
    if (_taxes is EqualUnmodifiableListView) return _taxes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_taxes);
  }

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InsertManyCopyWith<_InsertMany> get copyWith =>
      __$InsertManyCopyWithImpl<_InsertMany>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _InsertMany &&
            const DeepCollectionEquality().equals(other._taxes, _taxes));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_taxes));

  @override
  String toString() {
    return 'SaleTaxesEvent.insertMany(taxes: $taxes)';
  }
}

/// @nodoc
abstract mixin class _$InsertManyCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$InsertManyCopyWith(
          _InsertMany value, $Res Function(_InsertMany) _then) =
      __$InsertManyCopyWithImpl;
  @useResult
  $Res call({List<SaleTax> taxes});
}

/// @nodoc
class __$InsertManyCopyWithImpl<$Res> implements _$InsertManyCopyWith<$Res> {
  __$InsertManyCopyWithImpl(this._self, this._then);

  final _InsertMany _self;
  final $Res Function(_InsertMany) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? taxes = null,
  }) {
    return _then(_InsertMany(
      null == taxes
          ? _self._taxes
          : taxes // ignore: cast_nullable_to_non_nullable
              as List<SaleTax>,
    ));
  }
}

/// @nodoc

class _Replace implements SaleTaxesEvent {
  const _Replace({required this.saleId, required final List<SaleTax> taxes})
      : _taxes = taxes;

  final int saleId;
  final List<SaleTax> _taxes;
  List<SaleTax> get taxes {
    if (_taxes is EqualUnmodifiableListView) return _taxes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_taxes);
  }

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReplaceCopyWith<_Replace> get copyWith =>
      __$ReplaceCopyWithImpl<_Replace>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Replace &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            const DeepCollectionEquality().equals(other._taxes, _taxes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, saleId, const DeepCollectionEquality().hash(_taxes));

  @override
  String toString() {
    return 'SaleTaxesEvent.replace(saleId: $saleId, taxes: $taxes)';
  }
}

/// @nodoc
abstract mixin class _$ReplaceCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$ReplaceCopyWith(_Replace value, $Res Function(_Replace) _then) =
      __$ReplaceCopyWithImpl;
  @useResult
  $Res call({int saleId, List<SaleTax> taxes});
}

/// @nodoc
class __$ReplaceCopyWithImpl<$Res> implements _$ReplaceCopyWith<$Res> {
  __$ReplaceCopyWithImpl(this._self, this._then);

  final _Replace _self;
  final $Res Function(_Replace) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleId = null,
    Object? taxes = null,
  }) {
    return _then(_Replace(
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      taxes: null == taxes
          ? _self._taxes
          : taxes // ignore: cast_nullable_to_non_nullable
              as List<SaleTax>,
    ));
  }
}

/// @nodoc

class _WatchUpdated implements SaleTaxesEvent {
  const _WatchUpdated(final List<SaleTax> taxes) : _taxes = taxes;

  final List<SaleTax> _taxes;
  List<SaleTax> get taxes {
    if (_taxes is EqualUnmodifiableListView) return _taxes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_taxes);
  }

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WatchUpdatedCopyWith<_WatchUpdated> get copyWith =>
      __$WatchUpdatedCopyWithImpl<_WatchUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WatchUpdated &&
            const DeepCollectionEquality().equals(other._taxes, _taxes));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_taxes));

  @override
  String toString() {
    return 'SaleTaxesEvent.watchUpdated(taxes: $taxes)';
  }
}

/// @nodoc
abstract mixin class _$WatchUpdatedCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$WatchUpdatedCopyWith(
          _WatchUpdated value, $Res Function(_WatchUpdated) _then) =
      __$WatchUpdatedCopyWithImpl;
  @useResult
  $Res call({List<SaleTax> taxes});
}

/// @nodoc
class __$WatchUpdatedCopyWithImpl<$Res>
    implements _$WatchUpdatedCopyWith<$Res> {
  __$WatchUpdatedCopyWithImpl(this._self, this._then);

  final _WatchUpdated _self;
  final $Res Function(_WatchUpdated) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? taxes = null,
  }) {
    return _then(_WatchUpdated(
      null == taxes
          ? _self._taxes
          : taxes // ignore: cast_nullable_to_non_nullable
              as List<SaleTax>,
    ));
  }
}

/// @nodoc

class _WatchError implements SaleTaxesEvent {
  const _WatchError(this.message);

  final String message;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WatchErrorCopyWith<_WatchError> get copyWith =>
      __$WatchErrorCopyWithImpl<_WatchError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WatchError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'SaleTaxesEvent.watchError(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$WatchErrorCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$WatchErrorCopyWith(
          _WatchError value, $Res Function(_WatchError) _then) =
      __$WatchErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$WatchErrorCopyWithImpl<$Res> implements _$WatchErrorCopyWith<$Res> {
  __$WatchErrorCopyWithImpl(this._self, this._then);

  final _WatchError _self;
  final $Res Function(_WatchError) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(_WatchError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _DeleteBySale implements SaleTaxesEvent {
  const _DeleteBySale(this.saleId);

  final int saleId;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeleteBySaleCopyWith<_DeleteBySale> get copyWith =>
      __$DeleteBySaleCopyWithImpl<_DeleteBySale>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DeleteBySale &&
            (identical(other.saleId, saleId) || other.saleId == saleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, saleId);

  @override
  String toString() {
    return 'SaleTaxesEvent.deleteBySale(saleId: $saleId)';
  }
}

/// @nodoc
abstract mixin class _$DeleteBySaleCopyWith<$Res>
    implements $SaleTaxesEventCopyWith<$Res> {
  factory _$DeleteBySaleCopyWith(
          _DeleteBySale value, $Res Function(_DeleteBySale) _then) =
      __$DeleteBySaleCopyWithImpl;
  @useResult
  $Res call({int saleId});
}

/// @nodoc
class __$DeleteBySaleCopyWithImpl<$Res>
    implements _$DeleteBySaleCopyWith<$Res> {
  __$DeleteBySaleCopyWithImpl(this._self, this._then);

  final _DeleteBySale _self;
  final $Res Function(_DeleteBySale) _then;

  /// Create a copy of SaleTaxesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleId = null,
  }) {
    return _then(_DeleteBySale(
      null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _Clear implements SaleTaxesEvent {
  const _Clear();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Clear);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SaleTaxesEvent.clear()';
  }
}

// dart format on
