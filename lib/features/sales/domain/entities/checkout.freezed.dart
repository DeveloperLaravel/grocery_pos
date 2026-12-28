// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Checkout {

 CheckoutSession get session; Map<int, Buyer> get people; Map<int, CounterItem> get products; Map<String, int> get codes; Map<int, double> get stocks; Map<int, num> get basket; Map<int, SalePack> get packs; int? get client; String get discount; String get tax; String get tender; bool get confirmBeforeSale; bool get autoSearchBarcode;
/// Create a copy of Checkout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutCopyWith<Checkout> get copyWith => _$CheckoutCopyWithImpl<Checkout>(this as Checkout, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Checkout&&(identical(other.session, session) || other.session == session)&&const DeepCollectionEquality().equals(other.people, people)&&const DeepCollectionEquality().equals(other.products, products)&&const DeepCollectionEquality().equals(other.codes, codes)&&const DeepCollectionEquality().equals(other.stocks, stocks)&&const DeepCollectionEquality().equals(other.basket, basket)&&const DeepCollectionEquality().equals(other.packs, packs)&&(identical(other.client, client) || other.client == client)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.tax, tax) || other.tax == tax)&&(identical(other.tender, tender) || other.tender == tender)&&(identical(other.confirmBeforeSale, confirmBeforeSale) || other.confirmBeforeSale == confirmBeforeSale)&&(identical(other.autoSearchBarcode, autoSearchBarcode) || other.autoSearchBarcode == autoSearchBarcode));
}


@override
int get hashCode => Object.hash(runtimeType,session,const DeepCollectionEquality().hash(people),const DeepCollectionEquality().hash(products),const DeepCollectionEquality().hash(codes),const DeepCollectionEquality().hash(stocks),const DeepCollectionEquality().hash(basket),const DeepCollectionEquality().hash(packs),client,discount,tax,tender,confirmBeforeSale,autoSearchBarcode);

@override
String toString() {
  return 'Checkout(session: $session, people: $people, products: $products, codes: $codes, stocks: $stocks, basket: $basket, packs: $packs, client: $client, discount: $discount, tax: $tax, tender: $tender, confirmBeforeSale: $confirmBeforeSale, autoSearchBarcode: $autoSearchBarcode)';
}


}

/// @nodoc
abstract mixin class $CheckoutCopyWith<$Res>  {
  factory $CheckoutCopyWith(Checkout value, $Res Function(Checkout) _then) = _$CheckoutCopyWithImpl;
@useResult
$Res call({
 CheckoutSession session, Map<int, Buyer> people, Map<int, CounterItem> products, Map<String, int> codes, Map<int, double> stocks, Map<int, num> basket, Map<int, SalePack> packs, int? client, String discount, String tax, String tender, bool confirmBeforeSale, bool autoSearchBarcode
});




}
/// @nodoc
class _$CheckoutCopyWithImpl<$Res>
    implements $CheckoutCopyWith<$Res> {
  _$CheckoutCopyWithImpl(this._self, this._then);

  final Checkout _self;
  final $Res Function(Checkout) _then;

/// Create a copy of Checkout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? session = null,Object? people = null,Object? products = null,Object? codes = null,Object? stocks = null,Object? basket = null,Object? packs = null,Object? client = freezed,Object? discount = null,Object? tax = null,Object? tender = null,Object? confirmBeforeSale = null,Object? autoSearchBarcode = null,}) {
  return _then(_self.copyWith(
session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as CheckoutSession,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as Map<int, Buyer>,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as Map<int, CounterItem>,codes: null == codes ? _self.codes : codes // ignore: cast_nullable_to_non_nullable
as Map<String, int>,stocks: null == stocks ? _self.stocks : stocks // ignore: cast_nullable_to_non_nullable
as Map<int, double>,basket: null == basket ? _self.basket : basket // ignore: cast_nullable_to_non_nullable
as Map<int, num>,packs: null == packs ? _self.packs : packs // ignore: cast_nullable_to_non_nullable
as Map<int, SalePack>,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as int?,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as String,tax: null == tax ? _self.tax : tax // ignore: cast_nullable_to_non_nullable
as String,tender: null == tender ? _self.tender : tender // ignore: cast_nullable_to_non_nullable
as String,confirmBeforeSale: null == confirmBeforeSale ? _self.confirmBeforeSale : confirmBeforeSale // ignore: cast_nullable_to_non_nullable
as bool,autoSearchBarcode: null == autoSearchBarcode ? _self.autoSearchBarcode : autoSearchBarcode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Checkout].
extension CheckoutPatterns on Checkout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Checkout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Checkout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Checkout value)  $default,){
final _that = this;
switch (_that) {
case _Checkout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Checkout value)?  $default,){
final _that = this;
switch (_that) {
case _Checkout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CheckoutSession session,  Map<int, Buyer> people,  Map<int, CounterItem> products,  Map<String, int> codes,  Map<int, double> stocks,  Map<int, num> basket,  Map<int, SalePack> packs,  int? client,  String discount,  String tax,  String tender,  bool confirmBeforeSale,  bool autoSearchBarcode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Checkout() when $default != null:
return $default(_that.session,_that.people,_that.products,_that.codes,_that.stocks,_that.basket,_that.packs,_that.client,_that.discount,_that.tax,_that.tender,_that.confirmBeforeSale,_that.autoSearchBarcode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CheckoutSession session,  Map<int, Buyer> people,  Map<int, CounterItem> products,  Map<String, int> codes,  Map<int, double> stocks,  Map<int, num> basket,  Map<int, SalePack> packs,  int? client,  String discount,  String tax,  String tender,  bool confirmBeforeSale,  bool autoSearchBarcode)  $default,) {final _that = this;
switch (_that) {
case _Checkout():
return $default(_that.session,_that.people,_that.products,_that.codes,_that.stocks,_that.basket,_that.packs,_that.client,_that.discount,_that.tax,_that.tender,_that.confirmBeforeSale,_that.autoSearchBarcode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CheckoutSession session,  Map<int, Buyer> people,  Map<int, CounterItem> products,  Map<String, int> codes,  Map<int, double> stocks,  Map<int, num> basket,  Map<int, SalePack> packs,  int? client,  String discount,  String tax,  String tender,  bool confirmBeforeSale,  bool autoSearchBarcode)?  $default,) {final _that = this;
switch (_that) {
case _Checkout() when $default != null:
return $default(_that.session,_that.people,_that.products,_that.codes,_that.stocks,_that.basket,_that.packs,_that.client,_that.discount,_that.tax,_that.tender,_that.confirmBeforeSale,_that.autoSearchBarcode);case _:
  return null;

}
}

}

/// @nodoc


class _Checkout extends Checkout {
  const _Checkout({required this.session, required final  Map<int, Buyer> people, required final  Map<int, CounterItem> products, required final  Map<String, int> codes, required final  Map<int, double> stocks, final  Map<int, num> basket = const {}, final  Map<int, SalePack> packs = const {}, this.client, this.discount = '0', this.tax = '0', this.tender = '', this.confirmBeforeSale = true, this.autoSearchBarcode = true}): _people = people,_products = products,_codes = codes,_stocks = stocks,_basket = basket,_packs = packs,super._();
  

@override final  CheckoutSession session;
 final  Map<int, Buyer> _people;
@override Map<int, Buyer> get people {
  if (_people is EqualUnmodifiableMapView) return _people;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_people);
}

 final  Map<int, CounterItem> _products;
@override Map<int, CounterItem> get products {
  if (_products is EqualUnmodifiableMapView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_products);
}

 final  Map<String, int> _codes;
@override Map<String, int> get codes {
  if (_codes is EqualUnmodifiableMapView) return _codes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_codes);
}

 final  Map<int, double> _stocks;
@override Map<int, double> get stocks {
  if (_stocks is EqualUnmodifiableMapView) return _stocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_stocks);
}

 final  Map<int, num> _basket;
@override@JsonKey() Map<int, num> get basket {
  if (_basket is EqualUnmodifiableMapView) return _basket;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_basket);
}

 final  Map<int, SalePack> _packs;
@override@JsonKey() Map<int, SalePack> get packs {
  if (_packs is EqualUnmodifiableMapView) return _packs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_packs);
}

@override final  int? client;
@override@JsonKey() final  String discount;
@override@JsonKey() final  String tax;
@override@JsonKey() final  String tender;
@override@JsonKey() final  bool confirmBeforeSale;
@override@JsonKey() final  bool autoSearchBarcode;

/// Create a copy of Checkout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutCopyWith<_Checkout> get copyWith => __$CheckoutCopyWithImpl<_Checkout>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Checkout&&(identical(other.session, session) || other.session == session)&&const DeepCollectionEquality().equals(other._people, _people)&&const DeepCollectionEquality().equals(other._products, _products)&&const DeepCollectionEquality().equals(other._codes, _codes)&&const DeepCollectionEquality().equals(other._stocks, _stocks)&&const DeepCollectionEquality().equals(other._basket, _basket)&&const DeepCollectionEquality().equals(other._packs, _packs)&&(identical(other.client, client) || other.client == client)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.tax, tax) || other.tax == tax)&&(identical(other.tender, tender) || other.tender == tender)&&(identical(other.confirmBeforeSale, confirmBeforeSale) || other.confirmBeforeSale == confirmBeforeSale)&&(identical(other.autoSearchBarcode, autoSearchBarcode) || other.autoSearchBarcode == autoSearchBarcode));
}


@override
int get hashCode => Object.hash(runtimeType,session,const DeepCollectionEquality().hash(_people),const DeepCollectionEquality().hash(_products),const DeepCollectionEquality().hash(_codes),const DeepCollectionEquality().hash(_stocks),const DeepCollectionEquality().hash(_basket),const DeepCollectionEquality().hash(_packs),client,discount,tax,tender,confirmBeforeSale,autoSearchBarcode);

@override
String toString() {
  return 'Checkout(session: $session, people: $people, products: $products, codes: $codes, stocks: $stocks, basket: $basket, packs: $packs, client: $client, discount: $discount, tax: $tax, tender: $tender, confirmBeforeSale: $confirmBeforeSale, autoSearchBarcode: $autoSearchBarcode)';
}


}

/// @nodoc
abstract mixin class _$CheckoutCopyWith<$Res> implements $CheckoutCopyWith<$Res> {
  factory _$CheckoutCopyWith(_Checkout value, $Res Function(_Checkout) _then) = __$CheckoutCopyWithImpl;
@override @useResult
$Res call({
 CheckoutSession session, Map<int, Buyer> people, Map<int, CounterItem> products, Map<String, int> codes, Map<int, double> stocks, Map<int, num> basket, Map<int, SalePack> packs, int? client, String discount, String tax, String tender, bool confirmBeforeSale, bool autoSearchBarcode
});




}
/// @nodoc
class __$CheckoutCopyWithImpl<$Res>
    implements _$CheckoutCopyWith<$Res> {
  __$CheckoutCopyWithImpl(this._self, this._then);

  final _Checkout _self;
  final $Res Function(_Checkout) _then;

/// Create a copy of Checkout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? session = null,Object? people = null,Object? products = null,Object? codes = null,Object? stocks = null,Object? basket = null,Object? packs = null,Object? client = freezed,Object? discount = null,Object? tax = null,Object? tender = null,Object? confirmBeforeSale = null,Object? autoSearchBarcode = null,}) {
  return _then(_Checkout(
session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as CheckoutSession,people: null == people ? _self._people : people // ignore: cast_nullable_to_non_nullable
as Map<int, Buyer>,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as Map<int, CounterItem>,codes: null == codes ? _self._codes : codes // ignore: cast_nullable_to_non_nullable
as Map<String, int>,stocks: null == stocks ? _self._stocks : stocks // ignore: cast_nullable_to_non_nullable
as Map<int, double>,basket: null == basket ? _self._basket : basket // ignore: cast_nullable_to_non_nullable
as Map<int, num>,packs: null == packs ? _self._packs : packs // ignore: cast_nullable_to_non_nullable
as Map<int, SalePack>,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as int?,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as String,tax: null == tax ? _self.tax : tax // ignore: cast_nullable_to_non_nullable
as String,tender: null == tender ? _self.tender : tender // ignore: cast_nullable_to_non_nullable
as String,confirmBeforeSale: null == confirmBeforeSale ? _self.confirmBeforeSale : confirmBeforeSale // ignore: cast_nullable_to_non_nullable
as bool,autoSearchBarcode: null == autoSearchBarcode ? _self.autoSearchBarcode : autoSearchBarcode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
