// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_held_sale_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PosHeldSaleDetails {
  PosHeldSale get sale;
  List<PosHeldSaleItem> get items;

  /// Create a copy of PosHeldSaleDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PosHeldSaleDetailsCopyWith<PosHeldSaleDetails> get copyWith =>
      _$PosHeldSaleDetailsCopyWithImpl<PosHeldSaleDetails>(
          this as PosHeldSaleDetails, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PosHeldSaleDetails &&
            (identical(other.sale, sale) || other.sale == sale) &&
            const DeepCollectionEquality().equals(other.items, items));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, sale, const DeepCollectionEquality().hash(items));

  @override
  String toString() {
    return 'PosHeldSaleDetails(sale: $sale, items: $items)';
  }
}

/// @nodoc
abstract mixin class $PosHeldSaleDetailsCopyWith<$Res> {
  factory $PosHeldSaleDetailsCopyWith(
          PosHeldSaleDetails value, $Res Function(PosHeldSaleDetails) _then) =
      _$PosHeldSaleDetailsCopyWithImpl;
  @useResult
  $Res call({PosHeldSale sale, List<PosHeldSaleItem> items});

  $PosHeldSaleCopyWith<$Res> get sale;
}

/// @nodoc
class _$PosHeldSaleDetailsCopyWithImpl<$Res>
    implements $PosHeldSaleDetailsCopyWith<$Res> {
  _$PosHeldSaleDetailsCopyWithImpl(this._self, this._then);

  final PosHeldSaleDetails _self;
  final $Res Function(PosHeldSaleDetails) _then;

  /// Create a copy of PosHeldSaleDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sale = null,
    Object? items = null,
  }) {
    return _then(_self.copyWith(
      sale: null == sale
          ? _self.sale
          : sale // ignore: cast_nullable_to_non_nullable
              as PosHeldSale,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PosHeldSaleItem>,
    ));
  }

  /// Create a copy of PosHeldSaleDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleCopyWith<$Res> get sale {
    return $PosHeldSaleCopyWith<$Res>(_self.sale, (value) {
      return _then(_self.copyWith(sale: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PosHeldSaleDetails].
extension PosHeldSaleDetailsPatterns on PosHeldSaleDetails {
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
    TResult Function(_PosHeldSaleDetails value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleDetails() when $default != null:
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
    TResult Function(_PosHeldSaleDetails value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleDetails():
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
    TResult? Function(_PosHeldSaleDetails value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleDetails() when $default != null:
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
    TResult Function(PosHeldSale sale, List<PosHeldSaleItem> items)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleDetails() when $default != null:
        return $default(_that.sale, _that.items);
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
    TResult Function(PosHeldSale sale, List<PosHeldSaleItem> items) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleDetails():
        return $default(_that.sale, _that.items);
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
    TResult? Function(PosHeldSale sale, List<PosHeldSaleItem> items)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PosHeldSaleDetails() when $default != null:
        return $default(_that.sale, _that.items);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PosHeldSaleDetails implements PosHeldSaleDetails {
  const _PosHeldSaleDetails(
      {required this.sale, required final List<PosHeldSaleItem> items})
      : _items = items;

  @override
  final PosHeldSale sale;
  final List<PosHeldSaleItem> _items;
  @override
  List<PosHeldSaleItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of PosHeldSaleDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PosHeldSaleDetailsCopyWith<_PosHeldSaleDetails> get copyWith =>
      __$PosHeldSaleDetailsCopyWithImpl<_PosHeldSaleDetails>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PosHeldSaleDetails &&
            (identical(other.sale, sale) || other.sale == sale) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, sale, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'PosHeldSaleDetails(sale: $sale, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$PosHeldSaleDetailsCopyWith<$Res>
    implements $PosHeldSaleDetailsCopyWith<$Res> {
  factory _$PosHeldSaleDetailsCopyWith(
          _PosHeldSaleDetails value, $Res Function(_PosHeldSaleDetails) _then) =
      __$PosHeldSaleDetailsCopyWithImpl;
  @override
  @useResult
  $Res call({PosHeldSale sale, List<PosHeldSaleItem> items});

  @override
  $PosHeldSaleCopyWith<$Res> get sale;
}

/// @nodoc
class __$PosHeldSaleDetailsCopyWithImpl<$Res>
    implements _$PosHeldSaleDetailsCopyWith<$Res> {
  __$PosHeldSaleDetailsCopyWithImpl(this._self, this._then);

  final _PosHeldSaleDetails _self;
  final $Res Function(_PosHeldSaleDetails) _then;

  /// Create a copy of PosHeldSaleDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? sale = null,
    Object? items = null,
  }) {
    return _then(_PosHeldSaleDetails(
      sale: null == sale
          ? _self.sale
          : sale // ignore: cast_nullable_to_non_nullable
              as PosHeldSale,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PosHeldSaleItem>,
    ));
  }

  /// Create a copy of PosHeldSaleDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PosHeldSaleCopyWith<$Res> get sale {
    return $PosHeldSaleCopyWith<$Res>(_self.sale, (value) {
      return _then(_self.copyWith(sale: value));
    });
  }
}

// dart format on
