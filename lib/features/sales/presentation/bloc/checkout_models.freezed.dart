// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutEvent()';
}


}

/// @nodoc
class $CheckoutEventCopyWith<$Res>  {
$CheckoutEventCopyWith(CheckoutEvent _, $Res Function(CheckoutEvent) __);
}


/// Adds pattern-matching-related methods to [CheckoutEvent].
extension CheckoutEventPatterns on CheckoutEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadCounter value)?  load,TResult Function( ChangeQuantity value)?  change,TResult Function( SelectBuyer value)?  select,TResult Function( ChangeAmounts value)?  amounts,TResult Function( ConfirmCheckout value)?  confirm,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadCounter() when load != null:
return load(_that);case ChangeQuantity() when change != null:
return change(_that);case SelectBuyer() when select != null:
return select(_that);case ChangeAmounts() when amounts != null:
return amounts(_that);case ConfirmCheckout() when confirm != null:
return confirm(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadCounter value)  load,required TResult Function( ChangeQuantity value)  change,required TResult Function( SelectBuyer value)  select,required TResult Function( ChangeAmounts value)  amounts,required TResult Function( ConfirmCheckout value)  confirm,}){
final _that = this;
switch (_that) {
case LoadCounter():
return load(_that);case ChangeQuantity():
return change(_that);case SelectBuyer():
return select(_that);case ChangeAmounts():
return amounts(_that);case ConfirmCheckout():
return confirm(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadCounter value)?  load,TResult? Function( ChangeQuantity value)?  change,TResult? Function( SelectBuyer value)?  select,TResult? Function( ChangeAmounts value)?  amounts,TResult? Function( ConfirmCheckout value)?  confirm,}){
final _that = this;
switch (_that) {
case LoadCounter() when load != null:
return load(_that);case ChangeQuantity() when change != null:
return change(_that);case SelectBuyer() when select != null:
return select(_that);case ChangeAmounts() when amounts != null:
return amounts(_that);case ConfirmCheckout() when confirm != null:
return confirm(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int shiftId)?  load,TResult Function( int id,  num delta)?  change,TResult Function( int? id,  bool refresh)?  select,TResult Function( String? discount,  String? tax,  String? tender)?  amounts,TResult Function( Checkout reviewed)?  confirm,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadCounter() when load != null:
return load(_that.shiftId);case ChangeQuantity() when change != null:
return change(_that.id,_that.delta);case SelectBuyer() when select != null:
return select(_that.id,_that.refresh);case ChangeAmounts() when amounts != null:
return amounts(_that.discount,_that.tax,_that.tender);case ConfirmCheckout() when confirm != null:
return confirm(_that.reviewed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int shiftId)  load,required TResult Function( int id,  num delta)  change,required TResult Function( int? id,  bool refresh)  select,required TResult Function( String? discount,  String? tax,  String? tender)  amounts,required TResult Function( Checkout reviewed)  confirm,}) {final _that = this;
switch (_that) {
case LoadCounter():
return load(_that.shiftId);case ChangeQuantity():
return change(_that.id,_that.delta);case SelectBuyer():
return select(_that.id,_that.refresh);case ChangeAmounts():
return amounts(_that.discount,_that.tax,_that.tender);case ConfirmCheckout():
return confirm(_that.reviewed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int shiftId)?  load,TResult? Function( int id,  num delta)?  change,TResult? Function( int? id,  bool refresh)?  select,TResult? Function( String? discount,  String? tax,  String? tender)?  amounts,TResult? Function( Checkout reviewed)?  confirm,}) {final _that = this;
switch (_that) {
case LoadCounter() when load != null:
return load(_that.shiftId);case ChangeQuantity() when change != null:
return change(_that.id,_that.delta);case SelectBuyer() when select != null:
return select(_that.id,_that.refresh);case ChangeAmounts() when amounts != null:
return amounts(_that.discount,_that.tax,_that.tender);case ConfirmCheckout() when confirm != null:
return confirm(_that.reviewed);case _:
  return null;

}
}

}

/// @nodoc


class LoadCounter implements CheckoutEvent {
  const LoadCounter(this.shiftId);
  

 final  int shiftId;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadCounterCopyWith<LoadCounter> get copyWith => _$LoadCounterCopyWithImpl<LoadCounter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadCounter&&(identical(other.shiftId, shiftId) || other.shiftId == shiftId));
}


@override
int get hashCode => Object.hash(runtimeType,shiftId);

@override
String toString() {
  return 'CheckoutEvent.load(shiftId: $shiftId)';
}


}

/// @nodoc
abstract mixin class $LoadCounterCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $LoadCounterCopyWith(LoadCounter value, $Res Function(LoadCounter) _then) = _$LoadCounterCopyWithImpl;
@useResult
$Res call({
 int shiftId
});




}
/// @nodoc
class _$LoadCounterCopyWithImpl<$Res>
    implements $LoadCounterCopyWith<$Res> {
  _$LoadCounterCopyWithImpl(this._self, this._then);

  final LoadCounter _self;
  final $Res Function(LoadCounter) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? shiftId = null,}) {
  return _then(LoadCounter(
null == shiftId ? _self.shiftId : shiftId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ChangeQuantity implements CheckoutEvent {
  const ChangeQuantity(this.id, this.delta);
  

 final  int id;
 final  num delta;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeQuantityCopyWith<ChangeQuantity> get copyWith => _$ChangeQuantityCopyWithImpl<ChangeQuantity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeQuantity&&(identical(other.id, id) || other.id == id)&&(identical(other.delta, delta) || other.delta == delta));
}


@override
int get hashCode => Object.hash(runtimeType,id,delta);

@override
String toString() {
  return 'CheckoutEvent.change(id: $id, delta: $delta)';
}


}

/// @nodoc
abstract mixin class $ChangeQuantityCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $ChangeQuantityCopyWith(ChangeQuantity value, $Res Function(ChangeQuantity) _then) = _$ChangeQuantityCopyWithImpl;
@useResult
$Res call({
 int id, num delta
});




}
/// @nodoc
class _$ChangeQuantityCopyWithImpl<$Res>
    implements $ChangeQuantityCopyWith<$Res> {
  _$ChangeQuantityCopyWithImpl(this._self, this._then);

  final ChangeQuantity _self;
  final $Res Function(ChangeQuantity) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? delta = null,}) {
  return _then(ChangeQuantity(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}

/// @nodoc


class SelectBuyer implements CheckoutEvent {
  const SelectBuyer(this.id, {this.refresh = false});
  

 final  int? id;
@JsonKey() final  bool refresh;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectBuyerCopyWith<SelectBuyer> get copyWith => _$SelectBuyerCopyWithImpl<SelectBuyer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectBuyer&&(identical(other.id, id) || other.id == id)&&(identical(other.refresh, refresh) || other.refresh == refresh));
}


@override
int get hashCode => Object.hash(runtimeType,id,refresh);

@override
String toString() {
  return 'CheckoutEvent.select(id: $id, refresh: $refresh)';
}


}

/// @nodoc
abstract mixin class $SelectBuyerCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $SelectBuyerCopyWith(SelectBuyer value, $Res Function(SelectBuyer) _then) = _$SelectBuyerCopyWithImpl;
@useResult
$Res call({
 int? id, bool refresh
});




}
/// @nodoc
class _$SelectBuyerCopyWithImpl<$Res>
    implements $SelectBuyerCopyWith<$Res> {
  _$SelectBuyerCopyWithImpl(this._self, this._then);

  final SelectBuyer _self;
  final $Res Function(SelectBuyer) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? refresh = null,}) {
  return _then(SelectBuyer(
freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,refresh: null == refresh ? _self.refresh : refresh // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ChangeAmounts implements CheckoutEvent {
  const ChangeAmounts({this.discount, this.tax, this.tender});
  

 final  String? discount;
 final  String? tax;
 final  String? tender;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeAmountsCopyWith<ChangeAmounts> get copyWith => _$ChangeAmountsCopyWithImpl<ChangeAmounts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeAmounts&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.tax, tax) || other.tax == tax)&&(identical(other.tender, tender) || other.tender == tender));
}


@override
int get hashCode => Object.hash(runtimeType,discount,tax,tender);

@override
String toString() {
  return 'CheckoutEvent.amounts(discount: $discount, tax: $tax, tender: $tender)';
}


}

/// @nodoc
abstract mixin class $ChangeAmountsCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $ChangeAmountsCopyWith(ChangeAmounts value, $Res Function(ChangeAmounts) _then) = _$ChangeAmountsCopyWithImpl;
@useResult
$Res call({
 String? discount, String? tax, String? tender
});




}
/// @nodoc
class _$ChangeAmountsCopyWithImpl<$Res>
    implements $ChangeAmountsCopyWith<$Res> {
  _$ChangeAmountsCopyWithImpl(this._self, this._then);

  final ChangeAmounts _self;
  final $Res Function(ChangeAmounts) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? discount = freezed,Object? tax = freezed,Object? tender = freezed,}) {
  return _then(ChangeAmounts(
discount: freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as String?,tax: freezed == tax ? _self.tax : tax // ignore: cast_nullable_to_non_nullable
as String?,tender: freezed == tender ? _self.tender : tender // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class ConfirmCheckout implements CheckoutEvent {
  const ConfirmCheckout(this.reviewed);
  

 final  Checkout reviewed;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmCheckoutCopyWith<ConfirmCheckout> get copyWith => _$ConfirmCheckoutCopyWithImpl<ConfirmCheckout>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmCheckout&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed));
}


@override
int get hashCode => Object.hash(runtimeType,reviewed);

@override
String toString() {
  return 'CheckoutEvent.confirm(reviewed: $reviewed)';
}


}

/// @nodoc
abstract mixin class $ConfirmCheckoutCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $ConfirmCheckoutCopyWith(ConfirmCheckout value, $Res Function(ConfirmCheckout) _then) = _$ConfirmCheckoutCopyWithImpl;
@useResult
$Res call({
 Checkout reviewed
});


$CheckoutCopyWith<$Res> get reviewed;

}
/// @nodoc
class _$ConfirmCheckoutCopyWithImpl<$Res>
    implements $ConfirmCheckoutCopyWith<$Res> {
  _$ConfirmCheckoutCopyWithImpl(this._self, this._then);

  final ConfirmCheckout _self;
  final $Res Function(ConfirmCheckout) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reviewed = null,}) {
  return _then(ConfirmCheckout(
null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as Checkout,
  ));
}

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutCopyWith<$Res> get reviewed {
  
  return $CheckoutCopyWith<$Res>(_self.reviewed, (value) {
    return _then(_self.copyWith(reviewed: value));
  });
}
}

/// @nodoc
mixin _$CheckoutState {

 Checkout? get draft; bool get busy; String? get error; int? get saleId;
/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutStateCopyWith<CheckoutState> get copyWith => _$CheckoutStateCopyWithImpl<CheckoutState>(this as CheckoutState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutState&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.saleId, saleId) || other.saleId == saleId));
}


@override
int get hashCode => Object.hash(runtimeType,draft,busy,error,saleId);

@override
String toString() {
  return 'CheckoutState(draft: $draft, busy: $busy, error: $error, saleId: $saleId)';
}


}

/// @nodoc
abstract mixin class $CheckoutStateCopyWith<$Res>  {
  factory $CheckoutStateCopyWith(CheckoutState value, $Res Function(CheckoutState) _then) = _$CheckoutStateCopyWithImpl;
@useResult
$Res call({
 Checkout? draft, bool busy, String? error, int? saleId
});


$CheckoutCopyWith<$Res>? get draft;

}
/// @nodoc
class _$CheckoutStateCopyWithImpl<$Res>
    implements $CheckoutStateCopyWith<$Res> {
  _$CheckoutStateCopyWithImpl(this._self, this._then);

  final CheckoutState _self;
  final $Res Function(CheckoutState) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = freezed,Object? busy = null,Object? error = freezed,Object? saleId = freezed,}) {
  return _then(_self.copyWith(
draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as Checkout?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,saleId: freezed == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutCopyWith<$Res>? get draft {
    if (_self.draft == null) {
    return null;
  }

  return $CheckoutCopyWith<$Res>(_self.draft!, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [CheckoutState].
extension CheckoutStatePatterns on CheckoutState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutState value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutState value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Checkout? draft,  bool busy,  String? error,  int? saleId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that.draft,_that.busy,_that.error,_that.saleId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Checkout? draft,  bool busy,  String? error,  int? saleId)  $default,) {final _that = this;
switch (_that) {
case _CheckoutState():
return $default(_that.draft,_that.busy,_that.error,_that.saleId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Checkout? draft,  bool busy,  String? error,  int? saleId)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that.draft,_that.busy,_that.error,_that.saleId);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutState implements CheckoutState {
  const _CheckoutState({this.draft, this.busy = false, this.error, this.saleId});
  

@override final  Checkout? draft;
@override@JsonKey() final  bool busy;
@override final  String? error;
@override final  int? saleId;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutStateCopyWith<_CheckoutState> get copyWith => __$CheckoutStateCopyWithImpl<_CheckoutState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutState&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.saleId, saleId) || other.saleId == saleId));
}


@override
int get hashCode => Object.hash(runtimeType,draft,busy,error,saleId);

@override
String toString() {
  return 'CheckoutState(draft: $draft, busy: $busy, error: $error, saleId: $saleId)';
}


}

/// @nodoc
abstract mixin class _$CheckoutStateCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$CheckoutStateCopyWith(_CheckoutState value, $Res Function(_CheckoutState) _then) = __$CheckoutStateCopyWithImpl;
@override @useResult
$Res call({
 Checkout? draft, bool busy, String? error, int? saleId
});


@override $CheckoutCopyWith<$Res>? get draft;

}
/// @nodoc
class __$CheckoutStateCopyWithImpl<$Res>
    implements _$CheckoutStateCopyWith<$Res> {
  __$CheckoutStateCopyWithImpl(this._self, this._then);

  final _CheckoutState _self;
  final $Res Function(_CheckoutState) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = freezed,Object? busy = null,Object? error = freezed,Object? saleId = freezed,}) {
  return _then(_CheckoutState(
draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as Checkout?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,saleId: freezed == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutCopyWith<$Res>? get draft {
    if (_self.draft == null) {
    return null;
  }

  return $CheckoutCopyWith<$Res>(_self.draft!, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

// dart format on
