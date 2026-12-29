// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'buy_editor_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BuyEditorEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BuyEditorEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BuyEditorEvent()';
}


}

/// @nodoc
class $BuyEditorEventCopyWith<$Res>  {
$BuyEditorEventCopyWith(BuyEditorEvent _, $Res Function(BuyEditorEvent) __);
}


/// Adds pattern-matching-related methods to [BuyEditorEvent].
extension BuyEditorEventPatterns on BuyEditorEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Open value)?  open,TResult Function( _Line value)?  line,TResult Function( _Save value)?  save,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Open() when open != null:
return open(_that);case _Line() when line != null:
return line(_that);case _Save() when save != null:
return save(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Open value)  open,required TResult Function( _Line value)  line,required TResult Function( _Save value)  save,}){
final _that = this;
switch (_that) {
case _Open():
return open(_that);case _Line():
return line(_that);case _Save():
return save(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Open value)?  open,TResult? Function( _Line value)?  line,TResult? Function( _Save value)?  save,}){
final _that = this;
switch (_that) {
case _Open() when open != null:
return open(_that);case _Line() when line != null:
return line(_that);case _Save() when save != null:
return save(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int? id)?  open,TResult Function( int? index,  PurchaseItem? item)?  line,TResult Function( OrderFields fields,  bool approve)?  save,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Open() when open != null:
return open(_that.id);case _Line() when line != null:
return line(_that.index,_that.item);case _Save() when save != null:
return save(_that.fields,_that.approve);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int? id)  open,required TResult Function( int? index,  PurchaseItem? item)  line,required TResult Function( OrderFields fields,  bool approve)  save,}) {final _that = this;
switch (_that) {
case _Open():
return open(_that.id);case _Line():
return line(_that.index,_that.item);case _Save():
return save(_that.fields,_that.approve);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int? id)?  open,TResult? Function( int? index,  PurchaseItem? item)?  line,TResult? Function( OrderFields fields,  bool approve)?  save,}) {final _that = this;
switch (_that) {
case _Open() when open != null:
return open(_that.id);case _Line() when line != null:
return line(_that.index,_that.item);case _Save() when save != null:
return save(_that.fields,_that.approve);case _:
  return null;

}
}

}

/// @nodoc


class _Open implements BuyEditorEvent {
  const _Open(this.id);
  

 final  int? id;

/// Create a copy of BuyEditorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenCopyWith<_Open> get copyWith => __$OpenCopyWithImpl<_Open>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Open&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'BuyEditorEvent.open(id: $id)';
}


}

/// @nodoc
abstract mixin class _$OpenCopyWith<$Res> implements $BuyEditorEventCopyWith<$Res> {
  factory _$OpenCopyWith(_Open value, $Res Function(_Open) _then) = __$OpenCopyWithImpl;
@useResult
$Res call({
 int? id
});




}
/// @nodoc
class __$OpenCopyWithImpl<$Res>
    implements _$OpenCopyWith<$Res> {
  __$OpenCopyWithImpl(this._self, this._then);

  final _Open _self;
  final $Res Function(_Open) _then;

/// Create a copy of BuyEditorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = freezed,}) {
  return _then(_Open(
freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class _Line implements BuyEditorEvent {
  const _Line(this.index, this.item);
  

 final  int? index;
 final  PurchaseItem? item;

/// Create a copy of BuyEditorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LineCopyWith<_Line> get copyWith => __$LineCopyWithImpl<_Line>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Line&&(identical(other.index, index) || other.index == index)&&(identical(other.item, item) || other.item == item));
}


@override
int get hashCode => Object.hash(runtimeType,index,item);

@override
String toString() {
  return 'BuyEditorEvent.line(index: $index, item: $item)';
}


}

/// @nodoc
abstract mixin class _$LineCopyWith<$Res> implements $BuyEditorEventCopyWith<$Res> {
  factory _$LineCopyWith(_Line value, $Res Function(_Line) _then) = __$LineCopyWithImpl;
@useResult
$Res call({
 int? index, PurchaseItem? item
});


$PurchaseItemCopyWith<$Res>? get item;

}
/// @nodoc
class __$LineCopyWithImpl<$Res>
    implements _$LineCopyWith<$Res> {
  __$LineCopyWithImpl(this._self, this._then);

  final _Line _self;
  final $Res Function(_Line) _then;

/// Create a copy of BuyEditorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = freezed,Object? item = freezed,}) {
  return _then(_Line(
freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as PurchaseItem?,
  ));
}

/// Create a copy of BuyEditorEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PurchaseItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $PurchaseItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc


class _Save implements BuyEditorEvent {
  const _Save(this.fields, this.approve);
  

 final  OrderFields fields;
 final  bool approve;

/// Create a copy of BuyEditorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveCopyWith<_Save> get copyWith => __$SaveCopyWithImpl<_Save>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Save&&(identical(other.fields, fields) || other.fields == fields)&&(identical(other.approve, approve) || other.approve == approve));
}


@override
int get hashCode => Object.hash(runtimeType,fields,approve);

@override
String toString() {
  return 'BuyEditorEvent.save(fields: $fields, approve: $approve)';
}


}

/// @nodoc
abstract mixin class _$SaveCopyWith<$Res> implements $BuyEditorEventCopyWith<$Res> {
  factory _$SaveCopyWith(_Save value, $Res Function(_Save) _then) = __$SaveCopyWithImpl;
@useResult
$Res call({
 OrderFields fields, bool approve
});




}
/// @nodoc
class __$SaveCopyWithImpl<$Res>
    implements _$SaveCopyWith<$Res> {
  __$SaveCopyWithImpl(this._self, this._then);

  final _Save _self;
  final $Res Function(_Save) _then;

/// Create a copy of BuyEditorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fields = null,Object? approve = null,}) {
  return _then(_Save(
null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as OrderFields,null == approve ? _self.approve : approve // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$BuyEditorState {

 bool get ready; bool get busy; bool get saved; String? get error; PurchaseOrder? get original; List<Supplier> get suppliers; List<PurchaseItem> get items;
/// Create a copy of BuyEditorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BuyEditorStateCopyWith<BuyEditorState> get copyWith => _$BuyEditorStateCopyWithImpl<BuyEditorState>(this as BuyEditorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BuyEditorState&&(identical(other.ready, ready) || other.ready == ready)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.error, error) || other.error == error)&&(identical(other.original, original) || other.original == original)&&const DeepCollectionEquality().equals(other.suppliers, suppliers)&&const DeepCollectionEquality().equals(other.items, items));
}


@override
int get hashCode => Object.hash(runtimeType,ready,busy,saved,error,original,const DeepCollectionEquality().hash(suppliers),const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'BuyEditorState(ready: $ready, busy: $busy, saved: $saved, error: $error, original: $original, suppliers: $suppliers, items: $items)';
}


}

/// @nodoc
abstract mixin class $BuyEditorStateCopyWith<$Res>  {
  factory $BuyEditorStateCopyWith(BuyEditorState value, $Res Function(BuyEditorState) _then) = _$BuyEditorStateCopyWithImpl;
@useResult
$Res call({
 bool ready, bool busy, bool saved, String? error, PurchaseOrder? original, List<Supplier> suppliers, List<PurchaseItem> items
});


$PurchaseOrderCopyWith<$Res>? get original;

}
/// @nodoc
class _$BuyEditorStateCopyWithImpl<$Res>
    implements $BuyEditorStateCopyWith<$Res> {
  _$BuyEditorStateCopyWithImpl(this._self, this._then);

  final BuyEditorState _self;
  final $Res Function(BuyEditorState) _then;

/// Create a copy of BuyEditorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ready = null,Object? busy = null,Object? saved = null,Object? error = freezed,Object? original = freezed,Object? suppliers = null,Object? items = null,}) {
  return _then(_self.copyWith(
ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,original: freezed == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as PurchaseOrder?,suppliers: null == suppliers ? _self.suppliers : suppliers // ignore: cast_nullable_to_non_nullable
as List<Supplier>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<PurchaseItem>,
  ));
}
/// Create a copy of BuyEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PurchaseOrderCopyWith<$Res>? get original {
    if (_self.original == null) {
    return null;
  }

  return $PurchaseOrderCopyWith<$Res>(_self.original!, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}


/// Adds pattern-matching-related methods to [BuyEditorState].
extension BuyEditorStatePatterns on BuyEditorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BuyEditorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BuyEditorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BuyEditorState value)  $default,){
final _that = this;
switch (_that) {
case _BuyEditorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BuyEditorState value)?  $default,){
final _that = this;
switch (_that) {
case _BuyEditorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool ready,  bool busy,  bool saved,  String? error,  PurchaseOrder? original,  List<Supplier> suppliers,  List<PurchaseItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BuyEditorState() when $default != null:
return $default(_that.ready,_that.busy,_that.saved,_that.error,_that.original,_that.suppliers,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool ready,  bool busy,  bool saved,  String? error,  PurchaseOrder? original,  List<Supplier> suppliers,  List<PurchaseItem> items)  $default,) {final _that = this;
switch (_that) {
case _BuyEditorState():
return $default(_that.ready,_that.busy,_that.saved,_that.error,_that.original,_that.suppliers,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool ready,  bool busy,  bool saved,  String? error,  PurchaseOrder? original,  List<Supplier> suppliers,  List<PurchaseItem> items)?  $default,) {final _that = this;
switch (_that) {
case _BuyEditorState() when $default != null:
return $default(_that.ready,_that.busy,_that.saved,_that.error,_that.original,_that.suppliers,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _BuyEditorState implements BuyEditorState {
  const _BuyEditorState({this.ready = false, this.busy = false, this.saved = false, this.error, this.original, final  List<Supplier> suppliers = const [], final  List<PurchaseItem> items = const []}): _suppliers = suppliers,_items = items;
  

@override@JsonKey() final  bool ready;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool saved;
@override final  String? error;
@override final  PurchaseOrder? original;
 final  List<Supplier> _suppliers;
@override@JsonKey() List<Supplier> get suppliers {
  if (_suppliers is EqualUnmodifiableListView) return _suppliers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suppliers);
}

 final  List<PurchaseItem> _items;
@override@JsonKey() List<PurchaseItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of BuyEditorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BuyEditorStateCopyWith<_BuyEditorState> get copyWith => __$BuyEditorStateCopyWithImpl<_BuyEditorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BuyEditorState&&(identical(other.ready, ready) || other.ready == ready)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.error, error) || other.error == error)&&(identical(other.original, original) || other.original == original)&&const DeepCollectionEquality().equals(other._suppliers, _suppliers)&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,ready,busy,saved,error,original,const DeepCollectionEquality().hash(_suppliers),const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'BuyEditorState(ready: $ready, busy: $busy, saved: $saved, error: $error, original: $original, suppliers: $suppliers, items: $items)';
}


}

/// @nodoc
abstract mixin class _$BuyEditorStateCopyWith<$Res> implements $BuyEditorStateCopyWith<$Res> {
  factory _$BuyEditorStateCopyWith(_BuyEditorState value, $Res Function(_BuyEditorState) _then) = __$BuyEditorStateCopyWithImpl;
@override @useResult
$Res call({
 bool ready, bool busy, bool saved, String? error, PurchaseOrder? original, List<Supplier> suppliers, List<PurchaseItem> items
});


@override $PurchaseOrderCopyWith<$Res>? get original;

}
/// @nodoc
class __$BuyEditorStateCopyWithImpl<$Res>
    implements _$BuyEditorStateCopyWith<$Res> {
  __$BuyEditorStateCopyWithImpl(this._self, this._then);

  final _BuyEditorState _self;
  final $Res Function(_BuyEditorState) _then;

/// Create a copy of BuyEditorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ready = null,Object? busy = null,Object? saved = null,Object? error = freezed,Object? original = freezed,Object? suppliers = null,Object? items = null,}) {
  return _then(_BuyEditorState(
ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,original: freezed == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as PurchaseOrder?,suppliers: null == suppliers ? _self._suppliers : suppliers // ignore: cast_nullable_to_non_nullable
as List<Supplier>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<PurchaseItem>,
  ));
}

/// Create a copy of BuyEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PurchaseOrderCopyWith<$Res>? get original {
    if (_self.original == null) {
    return null;
  }

  return $PurchaseOrderCopyWith<$Res>(_self.original!, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}

// dart format on
