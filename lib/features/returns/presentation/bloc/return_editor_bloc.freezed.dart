// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_editor_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReturnEditorEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnEditorEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReturnEditorEvent()';
}


}

/// @nodoc
class $ReturnEditorEventCopyWith<$Res>  {
$ReturnEditorEventCopyWith(ReturnEditorEvent _, $Res Function(ReturnEditorEvent) __);
}


/// Adds pattern-matching-related methods to [ReturnEditorEvent].
extension ReturnEditorEventPatterns on ReturnEditorEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Recent value)?  recent,TResult Function( _Lookup value)?  lookup,TResult Function( _All value)?  all,TResult Function( _Change value)?  change,TResult Function( _Save value)?  save,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Recent() when recent != null:
return recent(_that);case _Lookup() when lookup != null:
return lookup(_that);case _All() when all != null:
return all(_that);case _Change() when change != null:
return change(_that);case _Save() when save != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Recent value)  recent,required TResult Function( _Lookup value)  lookup,required TResult Function( _All value)  all,required TResult Function( _Change value)  change,required TResult Function( _Save value)  save,}){
final _that = this;
switch (_that) {
case _Recent():
return recent(_that);case _Lookup():
return lookup(_that);case _All():
return all(_that);case _Change():
return change(_that);case _Save():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Recent value)?  recent,TResult? Function( _Lookup value)?  lookup,TResult? Function( _All value)?  all,TResult? Function( _Change value)?  change,TResult? Function( _Save value)?  save,}){
final _that = this;
switch (_that) {
case _Recent() when recent != null:
return recent(_that);case _Lookup() when lookup != null:
return lookup(_that);case _All() when all != null:
return all(_that);case _Change() when change != null:
return change(_that);case _Save() when save != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  recent,TResult Function( String invoice)?  lookup,TResult Function( bool select)?  all,TResult Function( int id,  ReturnChoice? choice)?  change,TResult Function( String reason)?  save,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Recent() when recent != null:
return recent();case _Lookup() when lookup != null:
return lookup(_that.invoice);case _All() when all != null:
return all(_that.select);case _Change() when change != null:
return change(_that.id,_that.choice);case _Save() when save != null:
return save(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  recent,required TResult Function( String invoice)  lookup,required TResult Function( bool select)  all,required TResult Function( int id,  ReturnChoice? choice)  change,required TResult Function( String reason)  save,}) {final _that = this;
switch (_that) {
case _Recent():
return recent();case _Lookup():
return lookup(_that.invoice);case _All():
return all(_that.select);case _Change():
return change(_that.id,_that.choice);case _Save():
return save(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  recent,TResult? Function( String invoice)?  lookup,TResult? Function( bool select)?  all,TResult? Function( int id,  ReturnChoice? choice)?  change,TResult? Function( String reason)?  save,}) {final _that = this;
switch (_that) {
case _Recent() when recent != null:
return recent();case _Lookup() when lookup != null:
return lookup(_that.invoice);case _All() when all != null:
return all(_that.select);case _Change() when change != null:
return change(_that.id,_that.choice);case _Save() when save != null:
return save(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _Recent implements ReturnEditorEvent {
  const _Recent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Recent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReturnEditorEvent.recent()';
}


}




/// @nodoc


class _Lookup implements ReturnEditorEvent {
  const _Lookup(this.invoice);
  

 final  String invoice;

/// Create a copy of ReturnEditorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LookupCopyWith<_Lookup> get copyWith => __$LookupCopyWithImpl<_Lookup>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Lookup&&(identical(other.invoice, invoice) || other.invoice == invoice));
}


@override
int get hashCode => Object.hash(runtimeType,invoice);

@override
String toString() {
  return 'ReturnEditorEvent.lookup(invoice: $invoice)';
}


}

/// @nodoc
abstract mixin class _$LookupCopyWith<$Res> implements $ReturnEditorEventCopyWith<$Res> {
  factory _$LookupCopyWith(_Lookup value, $Res Function(_Lookup) _then) = __$LookupCopyWithImpl;
@useResult
$Res call({
 String invoice
});




}
/// @nodoc
class __$LookupCopyWithImpl<$Res>
    implements _$LookupCopyWith<$Res> {
  __$LookupCopyWithImpl(this._self, this._then);

  final _Lookup _self;
  final $Res Function(_Lookup) _then;

/// Create a copy of ReturnEditorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? invoice = null,}) {
  return _then(_Lookup(
null == invoice ? _self.invoice : invoice // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _All implements ReturnEditorEvent {
  const _All(this.select);
  

 final  bool select;

/// Create a copy of ReturnEditorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllCopyWith<_All> get copyWith => __$AllCopyWithImpl<_All>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _All&&(identical(other.select, select) || other.select == select));
}


@override
int get hashCode => Object.hash(runtimeType,select);

@override
String toString() {
  return 'ReturnEditorEvent.all(select: $select)';
}


}

/// @nodoc
abstract mixin class _$AllCopyWith<$Res> implements $ReturnEditorEventCopyWith<$Res> {
  factory _$AllCopyWith(_All value, $Res Function(_All) _then) = __$AllCopyWithImpl;
@useResult
$Res call({
 bool select
});




}
/// @nodoc
class __$AllCopyWithImpl<$Res>
    implements _$AllCopyWith<$Res> {
  __$AllCopyWithImpl(this._self, this._then);

  final _All _self;
  final $Res Function(_All) _then;

/// Create a copy of ReturnEditorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? select = null,}) {
  return _then(_All(
null == select ? _self.select : select // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Change implements ReturnEditorEvent {
  const _Change(this.id, this.choice);
  

 final  int id;
 final  ReturnChoice? choice;

/// Create a copy of ReturnEditorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeCopyWith<_Change> get copyWith => __$ChangeCopyWithImpl<_Change>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Change&&(identical(other.id, id) || other.id == id)&&(identical(other.choice, choice) || other.choice == choice));
}


@override
int get hashCode => Object.hash(runtimeType,id,choice);

@override
String toString() {
  return 'ReturnEditorEvent.change(id: $id, choice: $choice)';
}


}

/// @nodoc
abstract mixin class _$ChangeCopyWith<$Res> implements $ReturnEditorEventCopyWith<$Res> {
  factory _$ChangeCopyWith(_Change value, $Res Function(_Change) _then) = __$ChangeCopyWithImpl;
@useResult
$Res call({
 int id, ReturnChoice? choice
});




}
/// @nodoc
class __$ChangeCopyWithImpl<$Res>
    implements _$ChangeCopyWith<$Res> {
  __$ChangeCopyWithImpl(this._self, this._then);

  final _Change _self;
  final $Res Function(_Change) _then;

/// Create a copy of ReturnEditorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? choice = freezed,}) {
  return _then(_Change(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,freezed == choice ? _self.choice : choice // ignore: cast_nullable_to_non_nullable
as ReturnChoice?,
  ));
}


}

/// @nodoc


class _Save implements ReturnEditorEvent {
  const _Save(this.reason);
  

 final  String reason;

/// Create a copy of ReturnEditorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveCopyWith<_Save> get copyWith => __$SaveCopyWithImpl<_Save>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Save&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'ReturnEditorEvent.save(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$SaveCopyWith<$Res> implements $ReturnEditorEventCopyWith<$Res> {
  factory _$SaveCopyWith(_Save value, $Res Function(_Save) _then) = __$SaveCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class __$SaveCopyWithImpl<$Res>
    implements _$SaveCopyWith<$Res> {
  __$SaveCopyWithImpl(this._self, this._then);

  final _Save _self;
  final $Res Function(_Save) _then;

/// Create a copy of ReturnEditorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_Save(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ReturnEditorState {

 List<InvoiceOption> get invoices; ReturnPlan? get plan; Map<int, ReturnChoice> get choices; bool get busy; bool get saving; String? get error; int? get saved;
/// Create a copy of ReturnEditorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnEditorStateCopyWith<ReturnEditorState> get copyWith => _$ReturnEditorStateCopyWithImpl<ReturnEditorState>(this as ReturnEditorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnEditorState&&const DeepCollectionEquality().equals(other.invoices, invoices)&&(identical(other.plan, plan) || other.plan == plan)&&const DeepCollectionEquality().equals(other.choices, choices)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.error, error) || other.error == error)&&(identical(other.saved, saved) || other.saved == saved));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(invoices),plan,const DeepCollectionEquality().hash(choices),busy,saving,error,saved);

@override
String toString() {
  return 'ReturnEditorState(invoices: $invoices, plan: $plan, choices: $choices, busy: $busy, saving: $saving, error: $error, saved: $saved)';
}


}

/// @nodoc
abstract mixin class $ReturnEditorStateCopyWith<$Res>  {
  factory $ReturnEditorStateCopyWith(ReturnEditorState value, $Res Function(ReturnEditorState) _then) = _$ReturnEditorStateCopyWithImpl;
@useResult
$Res call({
 List<InvoiceOption> invoices, ReturnPlan? plan, Map<int, ReturnChoice> choices, bool busy, bool saving, String? error, int? saved
});




}
/// @nodoc
class _$ReturnEditorStateCopyWithImpl<$Res>
    implements $ReturnEditorStateCopyWith<$Res> {
  _$ReturnEditorStateCopyWithImpl(this._self, this._then);

  final ReturnEditorState _self;
  final $Res Function(ReturnEditorState) _then;

/// Create a copy of ReturnEditorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? invoices = null,Object? plan = freezed,Object? choices = null,Object? busy = null,Object? saving = null,Object? error = freezed,Object? saved = freezed,}) {
  return _then(_self.copyWith(
invoices: null == invoices ? _self.invoices : invoices // ignore: cast_nullable_to_non_nullable
as List<InvoiceOption>,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as ReturnPlan?,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as Map<int, ReturnChoice>,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnEditorState].
extension ReturnEditorStatePatterns on ReturnEditorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnEditorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnEditorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnEditorState value)  $default,){
final _that = this;
switch (_that) {
case _ReturnEditorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnEditorState value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnEditorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<InvoiceOption> invoices,  ReturnPlan? plan,  Map<int, ReturnChoice> choices,  bool busy,  bool saving,  String? error,  int? saved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnEditorState() when $default != null:
return $default(_that.invoices,_that.plan,_that.choices,_that.busy,_that.saving,_that.error,_that.saved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<InvoiceOption> invoices,  ReturnPlan? plan,  Map<int, ReturnChoice> choices,  bool busy,  bool saving,  String? error,  int? saved)  $default,) {final _that = this;
switch (_that) {
case _ReturnEditorState():
return $default(_that.invoices,_that.plan,_that.choices,_that.busy,_that.saving,_that.error,_that.saved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<InvoiceOption> invoices,  ReturnPlan? plan,  Map<int, ReturnChoice> choices,  bool busy,  bool saving,  String? error,  int? saved)?  $default,) {final _that = this;
switch (_that) {
case _ReturnEditorState() when $default != null:
return $default(_that.invoices,_that.plan,_that.choices,_that.busy,_that.saving,_that.error,_that.saved);case _:
  return null;

}
}

}

/// @nodoc


class _ReturnEditorState implements ReturnEditorState {
  const _ReturnEditorState({final  List<InvoiceOption> invoices = const [], this.plan, final  Map<int, ReturnChoice> choices = const {}, this.busy = false, this.saving = false, this.error, this.saved}): _invoices = invoices,_choices = choices;
  

 final  List<InvoiceOption> _invoices;
@override@JsonKey() List<InvoiceOption> get invoices {
  if (_invoices is EqualUnmodifiableListView) return _invoices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_invoices);
}

@override final  ReturnPlan? plan;
 final  Map<int, ReturnChoice> _choices;
@override@JsonKey() Map<int, ReturnChoice> get choices {
  if (_choices is EqualUnmodifiableMapView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_choices);
}

@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool saving;
@override final  String? error;
@override final  int? saved;

/// Create a copy of ReturnEditorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnEditorStateCopyWith<_ReturnEditorState> get copyWith => __$ReturnEditorStateCopyWithImpl<_ReturnEditorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnEditorState&&const DeepCollectionEquality().equals(other._invoices, _invoices)&&(identical(other.plan, plan) || other.plan == plan)&&const DeepCollectionEquality().equals(other._choices, _choices)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.error, error) || other.error == error)&&(identical(other.saved, saved) || other.saved == saved));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_invoices),plan,const DeepCollectionEquality().hash(_choices),busy,saving,error,saved);

@override
String toString() {
  return 'ReturnEditorState(invoices: $invoices, plan: $plan, choices: $choices, busy: $busy, saving: $saving, error: $error, saved: $saved)';
}


}

/// @nodoc
abstract mixin class _$ReturnEditorStateCopyWith<$Res> implements $ReturnEditorStateCopyWith<$Res> {
  factory _$ReturnEditorStateCopyWith(_ReturnEditorState value, $Res Function(_ReturnEditorState) _then) = __$ReturnEditorStateCopyWithImpl;
@override @useResult
$Res call({
 List<InvoiceOption> invoices, ReturnPlan? plan, Map<int, ReturnChoice> choices, bool busy, bool saving, String? error, int? saved
});




}
/// @nodoc
class __$ReturnEditorStateCopyWithImpl<$Res>
    implements _$ReturnEditorStateCopyWith<$Res> {
  __$ReturnEditorStateCopyWithImpl(this._self, this._then);

  final _ReturnEditorState _self;
  final $Res Function(_ReturnEditorState) _then;

/// Create a copy of ReturnEditorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? invoices = null,Object? plan = freezed,Object? choices = null,Object? busy = null,Object? saving = null,Object? error = freezed,Object? saved = freezed,}) {
  return _then(_ReturnEditorState(
invoices: null == invoices ? _self._invoices : invoices // ignore: cast_nullable_to_non_nullable
as List<InvoiceOption>,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as ReturnPlan?,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as Map<int, ReturnChoice>,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
