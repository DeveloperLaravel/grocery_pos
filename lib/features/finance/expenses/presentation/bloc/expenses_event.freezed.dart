// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expenses_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExpensesEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpensesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpensesEvent()';
}


}

/// @nodoc
class $ExpensesEventCopyWith<$Res>  {
$ExpensesEventCopyWith(ExpensesEvent _, $Res Function(ExpensesEvent) __);
}


/// Adds pattern-matching-related methods to [ExpensesEvent].
extension ExpensesEventPatterns on ExpensesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ExpenseRowsReceived value)?  received,TResult Function( ExpenseStreamFailed value)?  streamFailed,TResult Function( LoadExpenses value)?  loadExpenses,TResult Function( WatchExpenses value)?  watchExpenses,TResult Function( LoadExpenseById value)?  loadExpenseById,TResult Function( CreateExpenseEvent value)?  createExpense,TResult Function( UpdateExpenseEvent value)?  updateExpense,TResult Function( FilterExpensesByCategory value)?  filterByCategory,TResult Function( FilterExpensesByPaymentMethod value)?  filterByPaymentMethod,TResult Function( FilterExpensesByStatus value)?  filterByStatus,TResult Function( FilterExpensesByDateRange value)?  filterByDateRange,TResult Function( ClearExpenseFilters value)?  clearFilters,TResult Function( SearchExpensesEvent value)?  searchExpenses,TResult Function( CancelExpenseEvent value)?  cancelExpense,TResult Function( LoadExpenseStatistics value)?  loadStatistics,TResult Function( LoadExpenseStatisticsByDateRange value)?  loadStatisticsByDateRange,TResult Function( LoadTotalByCategory value)?  loadTotalByCategory,TResult Function( LoadTotalByPaymentMethod value)?  loadTotalByPaymentMethod,TResult Function( LoadExpenseCounts value)?  loadCounts,TResult Function( ResetExpenses value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ExpenseRowsReceived() when received != null:
return received(_that);case ExpenseStreamFailed() when streamFailed != null:
return streamFailed(_that);case LoadExpenses() when loadExpenses != null:
return loadExpenses(_that);case WatchExpenses() when watchExpenses != null:
return watchExpenses(_that);case LoadExpenseById() when loadExpenseById != null:
return loadExpenseById(_that);case CreateExpenseEvent() when createExpense != null:
return createExpense(_that);case UpdateExpenseEvent() when updateExpense != null:
return updateExpense(_that);case FilterExpensesByCategory() when filterByCategory != null:
return filterByCategory(_that);case FilterExpensesByPaymentMethod() when filterByPaymentMethod != null:
return filterByPaymentMethod(_that);case FilterExpensesByStatus() when filterByStatus != null:
return filterByStatus(_that);case FilterExpensesByDateRange() when filterByDateRange != null:
return filterByDateRange(_that);case ClearExpenseFilters() when clearFilters != null:
return clearFilters(_that);case SearchExpensesEvent() when searchExpenses != null:
return searchExpenses(_that);case CancelExpenseEvent() when cancelExpense != null:
return cancelExpense(_that);case LoadExpenseStatistics() when loadStatistics != null:
return loadStatistics(_that);case LoadExpenseStatisticsByDateRange() when loadStatisticsByDateRange != null:
return loadStatisticsByDateRange(_that);case LoadTotalByCategory() when loadTotalByCategory != null:
return loadTotalByCategory(_that);case LoadTotalByPaymentMethod() when loadTotalByPaymentMethod != null:
return loadTotalByPaymentMethod(_that);case LoadExpenseCounts() when loadCounts != null:
return loadCounts(_that);case ResetExpenses() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ExpenseRowsReceived value)  received,required TResult Function( ExpenseStreamFailed value)  streamFailed,required TResult Function( LoadExpenses value)  loadExpenses,required TResult Function( WatchExpenses value)  watchExpenses,required TResult Function( LoadExpenseById value)  loadExpenseById,required TResult Function( CreateExpenseEvent value)  createExpense,required TResult Function( UpdateExpenseEvent value)  updateExpense,required TResult Function( FilterExpensesByCategory value)  filterByCategory,required TResult Function( FilterExpensesByPaymentMethod value)  filterByPaymentMethod,required TResult Function( FilterExpensesByStatus value)  filterByStatus,required TResult Function( FilterExpensesByDateRange value)  filterByDateRange,required TResult Function( ClearExpenseFilters value)  clearFilters,required TResult Function( SearchExpensesEvent value)  searchExpenses,required TResult Function( CancelExpenseEvent value)  cancelExpense,required TResult Function( LoadExpenseStatistics value)  loadStatistics,required TResult Function( LoadExpenseStatisticsByDateRange value)  loadStatisticsByDateRange,required TResult Function( LoadTotalByCategory value)  loadTotalByCategory,required TResult Function( LoadTotalByPaymentMethod value)  loadTotalByPaymentMethod,required TResult Function( LoadExpenseCounts value)  loadCounts,required TResult Function( ResetExpenses value)  reset,}){
final _that = this;
switch (_that) {
case ExpenseRowsReceived():
return received(_that);case ExpenseStreamFailed():
return streamFailed(_that);case LoadExpenses():
return loadExpenses(_that);case WatchExpenses():
return watchExpenses(_that);case LoadExpenseById():
return loadExpenseById(_that);case CreateExpenseEvent():
return createExpense(_that);case UpdateExpenseEvent():
return updateExpense(_that);case FilterExpensesByCategory():
return filterByCategory(_that);case FilterExpensesByPaymentMethod():
return filterByPaymentMethod(_that);case FilterExpensesByStatus():
return filterByStatus(_that);case FilterExpensesByDateRange():
return filterByDateRange(_that);case ClearExpenseFilters():
return clearFilters(_that);case SearchExpensesEvent():
return searchExpenses(_that);case CancelExpenseEvent():
return cancelExpense(_that);case LoadExpenseStatistics():
return loadStatistics(_that);case LoadExpenseStatisticsByDateRange():
return loadStatisticsByDateRange(_that);case LoadTotalByCategory():
return loadTotalByCategory(_that);case LoadTotalByPaymentMethod():
return loadTotalByPaymentMethod(_that);case LoadExpenseCounts():
return loadCounts(_that);case ResetExpenses():
return reset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ExpenseRowsReceived value)?  received,TResult? Function( ExpenseStreamFailed value)?  streamFailed,TResult? Function( LoadExpenses value)?  loadExpenses,TResult? Function( WatchExpenses value)?  watchExpenses,TResult? Function( LoadExpenseById value)?  loadExpenseById,TResult? Function( CreateExpenseEvent value)?  createExpense,TResult? Function( UpdateExpenseEvent value)?  updateExpense,TResult? Function( FilterExpensesByCategory value)?  filterByCategory,TResult? Function( FilterExpensesByPaymentMethod value)?  filterByPaymentMethod,TResult? Function( FilterExpensesByStatus value)?  filterByStatus,TResult? Function( FilterExpensesByDateRange value)?  filterByDateRange,TResult? Function( ClearExpenseFilters value)?  clearFilters,TResult? Function( SearchExpensesEvent value)?  searchExpenses,TResult? Function( CancelExpenseEvent value)?  cancelExpense,TResult? Function( LoadExpenseStatistics value)?  loadStatistics,TResult? Function( LoadExpenseStatisticsByDateRange value)?  loadStatisticsByDateRange,TResult? Function( LoadTotalByCategory value)?  loadTotalByCategory,TResult? Function( LoadTotalByPaymentMethod value)?  loadTotalByPaymentMethod,TResult? Function( LoadExpenseCounts value)?  loadCounts,TResult? Function( ResetExpenses value)?  reset,}){
final _that = this;
switch (_that) {
case ExpenseRowsReceived() when received != null:
return received(_that);case ExpenseStreamFailed() when streamFailed != null:
return streamFailed(_that);case LoadExpenses() when loadExpenses != null:
return loadExpenses(_that);case WatchExpenses() when watchExpenses != null:
return watchExpenses(_that);case LoadExpenseById() when loadExpenseById != null:
return loadExpenseById(_that);case CreateExpenseEvent() when createExpense != null:
return createExpense(_that);case UpdateExpenseEvent() when updateExpense != null:
return updateExpense(_that);case FilterExpensesByCategory() when filterByCategory != null:
return filterByCategory(_that);case FilterExpensesByPaymentMethod() when filterByPaymentMethod != null:
return filterByPaymentMethod(_that);case FilterExpensesByStatus() when filterByStatus != null:
return filterByStatus(_that);case FilterExpensesByDateRange() when filterByDateRange != null:
return filterByDateRange(_that);case ClearExpenseFilters() when clearFilters != null:
return clearFilters(_that);case SearchExpensesEvent() when searchExpenses != null:
return searchExpenses(_that);case CancelExpenseEvent() when cancelExpense != null:
return cancelExpense(_that);case LoadExpenseStatistics() when loadStatistics != null:
return loadStatistics(_that);case LoadExpenseStatisticsByDateRange() when loadStatisticsByDateRange != null:
return loadStatisticsByDateRange(_that);case LoadTotalByCategory() when loadTotalByCategory != null:
return loadTotalByCategory(_that);case LoadTotalByPaymentMethod() when loadTotalByPaymentMethod != null:
return loadTotalByPaymentMethod(_that);case LoadExpenseCounts() when loadCounts != null:
return loadCounts(_that);case ResetExpenses() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<Expense> rows)?  received,TResult Function( String message)?  streamFailed,TResult Function()?  loadExpenses,TResult Function()?  watchExpenses,TResult Function( int id)?  loadExpenseById,TResult Function( Expense expense)?  createExpense,TResult Function( Expense expense)?  updateExpense,TResult Function( int categoryId)?  filterByCategory,TResult Function( int paymentMethodId)?  filterByPaymentMethod,TResult Function( String status)?  filterByStatus,TResult Function( DateTime startDate,  DateTime endDate)?  filterByDateRange,TResult Function()?  clearFilters,TResult Function( String keyword)?  searchExpenses,TResult Function( int id,  int cancelledBy,  String reason)?  cancelExpense,TResult Function()?  loadStatistics,TResult Function( DateTime startDate,  DateTime endDate)?  loadStatisticsByDateRange,TResult Function( int categoryId)?  loadTotalByCategory,TResult Function( int paymentMethodId)?  loadTotalByPaymentMethod,TResult Function()?  loadCounts,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ExpenseRowsReceived() when received != null:
return received(_that.rows);case ExpenseStreamFailed() when streamFailed != null:
return streamFailed(_that.message);case LoadExpenses() when loadExpenses != null:
return loadExpenses();case WatchExpenses() when watchExpenses != null:
return watchExpenses();case LoadExpenseById() when loadExpenseById != null:
return loadExpenseById(_that.id);case CreateExpenseEvent() when createExpense != null:
return createExpense(_that.expense);case UpdateExpenseEvent() when updateExpense != null:
return updateExpense(_that.expense);case FilterExpensesByCategory() when filterByCategory != null:
return filterByCategory(_that.categoryId);case FilterExpensesByPaymentMethod() when filterByPaymentMethod != null:
return filterByPaymentMethod(_that.paymentMethodId);case FilterExpensesByStatus() when filterByStatus != null:
return filterByStatus(_that.status);case FilterExpensesByDateRange() when filterByDateRange != null:
return filterByDateRange(_that.startDate,_that.endDate);case ClearExpenseFilters() when clearFilters != null:
return clearFilters();case SearchExpensesEvent() when searchExpenses != null:
return searchExpenses(_that.keyword);case CancelExpenseEvent() when cancelExpense != null:
return cancelExpense(_that.id,_that.cancelledBy,_that.reason);case LoadExpenseStatistics() when loadStatistics != null:
return loadStatistics();case LoadExpenseStatisticsByDateRange() when loadStatisticsByDateRange != null:
return loadStatisticsByDateRange(_that.startDate,_that.endDate);case LoadTotalByCategory() when loadTotalByCategory != null:
return loadTotalByCategory(_that.categoryId);case LoadTotalByPaymentMethod() when loadTotalByPaymentMethod != null:
return loadTotalByPaymentMethod(_that.paymentMethodId);case LoadExpenseCounts() when loadCounts != null:
return loadCounts();case ResetExpenses() when reset != null:
return reset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<Expense> rows)  received,required TResult Function( String message)  streamFailed,required TResult Function()  loadExpenses,required TResult Function()  watchExpenses,required TResult Function( int id)  loadExpenseById,required TResult Function( Expense expense)  createExpense,required TResult Function( Expense expense)  updateExpense,required TResult Function( int categoryId)  filterByCategory,required TResult Function( int paymentMethodId)  filterByPaymentMethod,required TResult Function( String status)  filterByStatus,required TResult Function( DateTime startDate,  DateTime endDate)  filterByDateRange,required TResult Function()  clearFilters,required TResult Function( String keyword)  searchExpenses,required TResult Function( int id,  int cancelledBy,  String reason)  cancelExpense,required TResult Function()  loadStatistics,required TResult Function( DateTime startDate,  DateTime endDate)  loadStatisticsByDateRange,required TResult Function( int categoryId)  loadTotalByCategory,required TResult Function( int paymentMethodId)  loadTotalByPaymentMethod,required TResult Function()  loadCounts,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case ExpenseRowsReceived():
return received(_that.rows);case ExpenseStreamFailed():
return streamFailed(_that.message);case LoadExpenses():
return loadExpenses();case WatchExpenses():
return watchExpenses();case LoadExpenseById():
return loadExpenseById(_that.id);case CreateExpenseEvent():
return createExpense(_that.expense);case UpdateExpenseEvent():
return updateExpense(_that.expense);case FilterExpensesByCategory():
return filterByCategory(_that.categoryId);case FilterExpensesByPaymentMethod():
return filterByPaymentMethod(_that.paymentMethodId);case FilterExpensesByStatus():
return filterByStatus(_that.status);case FilterExpensesByDateRange():
return filterByDateRange(_that.startDate,_that.endDate);case ClearExpenseFilters():
return clearFilters();case SearchExpensesEvent():
return searchExpenses(_that.keyword);case CancelExpenseEvent():
return cancelExpense(_that.id,_that.cancelledBy,_that.reason);case LoadExpenseStatistics():
return loadStatistics();case LoadExpenseStatisticsByDateRange():
return loadStatisticsByDateRange(_that.startDate,_that.endDate);case LoadTotalByCategory():
return loadTotalByCategory(_that.categoryId);case LoadTotalByPaymentMethod():
return loadTotalByPaymentMethod(_that.paymentMethodId);case LoadExpenseCounts():
return loadCounts();case ResetExpenses():
return reset();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<Expense> rows)?  received,TResult? Function( String message)?  streamFailed,TResult? Function()?  loadExpenses,TResult? Function()?  watchExpenses,TResult? Function( int id)?  loadExpenseById,TResult? Function( Expense expense)?  createExpense,TResult? Function( Expense expense)?  updateExpense,TResult? Function( int categoryId)?  filterByCategory,TResult? Function( int paymentMethodId)?  filterByPaymentMethod,TResult? Function( String status)?  filterByStatus,TResult? Function( DateTime startDate,  DateTime endDate)?  filterByDateRange,TResult? Function()?  clearFilters,TResult? Function( String keyword)?  searchExpenses,TResult? Function( int id,  int cancelledBy,  String reason)?  cancelExpense,TResult? Function()?  loadStatistics,TResult? Function( DateTime startDate,  DateTime endDate)?  loadStatisticsByDateRange,TResult? Function( int categoryId)?  loadTotalByCategory,TResult? Function( int paymentMethodId)?  loadTotalByPaymentMethod,TResult? Function()?  loadCounts,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case ExpenseRowsReceived() when received != null:
return received(_that.rows);case ExpenseStreamFailed() when streamFailed != null:
return streamFailed(_that.message);case LoadExpenses() when loadExpenses != null:
return loadExpenses();case WatchExpenses() when watchExpenses != null:
return watchExpenses();case LoadExpenseById() when loadExpenseById != null:
return loadExpenseById(_that.id);case CreateExpenseEvent() when createExpense != null:
return createExpense(_that.expense);case UpdateExpenseEvent() when updateExpense != null:
return updateExpense(_that.expense);case FilterExpensesByCategory() when filterByCategory != null:
return filterByCategory(_that.categoryId);case FilterExpensesByPaymentMethod() when filterByPaymentMethod != null:
return filterByPaymentMethod(_that.paymentMethodId);case FilterExpensesByStatus() when filterByStatus != null:
return filterByStatus(_that.status);case FilterExpensesByDateRange() when filterByDateRange != null:
return filterByDateRange(_that.startDate,_that.endDate);case ClearExpenseFilters() when clearFilters != null:
return clearFilters();case SearchExpensesEvent() when searchExpenses != null:
return searchExpenses(_that.keyword);case CancelExpenseEvent() when cancelExpense != null:
return cancelExpense(_that.id,_that.cancelledBy,_that.reason);case LoadExpenseStatistics() when loadStatistics != null:
return loadStatistics();case LoadExpenseStatisticsByDateRange() when loadStatisticsByDateRange != null:
return loadStatisticsByDateRange(_that.startDate,_that.endDate);case LoadTotalByCategory() when loadTotalByCategory != null:
return loadTotalByCategory(_that.categoryId);case LoadTotalByPaymentMethod() when loadTotalByPaymentMethod != null:
return loadTotalByPaymentMethod(_that.paymentMethodId);case LoadExpenseCounts() when loadCounts != null:
return loadCounts();case ResetExpenses() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class ExpenseRowsReceived implements ExpensesEvent {
  const ExpenseRowsReceived(final  List<Expense> rows): _rows = rows;
  

 final  List<Expense> _rows;
 List<Expense> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseRowsReceivedCopyWith<ExpenseRowsReceived> get copyWith => _$ExpenseRowsReceivedCopyWithImpl<ExpenseRowsReceived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseRowsReceived&&const DeepCollectionEquality().equals(other._rows, _rows));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'ExpensesEvent.received(rows: $rows)';
}


}

/// @nodoc
abstract mixin class $ExpenseRowsReceivedCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $ExpenseRowsReceivedCopyWith(ExpenseRowsReceived value, $Res Function(ExpenseRowsReceived) _then) = _$ExpenseRowsReceivedCopyWithImpl;
@useResult
$Res call({
 List<Expense> rows
});




}
/// @nodoc
class _$ExpenseRowsReceivedCopyWithImpl<$Res>
    implements $ExpenseRowsReceivedCopyWith<$Res> {
  _$ExpenseRowsReceivedCopyWithImpl(this._self, this._then);

  final ExpenseRowsReceived _self;
  final $Res Function(ExpenseRowsReceived) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rows = null,}) {
  return _then(ExpenseRowsReceived(
null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<Expense>,
  ));
}


}

/// @nodoc


class ExpenseStreamFailed implements ExpensesEvent {
  const ExpenseStreamFailed(this.message);
  

 final  String message;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseStreamFailedCopyWith<ExpenseStreamFailed> get copyWith => _$ExpenseStreamFailedCopyWithImpl<ExpenseStreamFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseStreamFailed&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ExpensesEvent.streamFailed(message: $message)';
}


}

/// @nodoc
abstract mixin class $ExpenseStreamFailedCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $ExpenseStreamFailedCopyWith(ExpenseStreamFailed value, $Res Function(ExpenseStreamFailed) _then) = _$ExpenseStreamFailedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ExpenseStreamFailedCopyWithImpl<$Res>
    implements $ExpenseStreamFailedCopyWith<$Res> {
  _$ExpenseStreamFailedCopyWithImpl(this._self, this._then);

  final ExpenseStreamFailed _self;
  final $Res Function(ExpenseStreamFailed) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ExpenseStreamFailed(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoadExpenses implements ExpensesEvent {
  const LoadExpenses();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadExpenses);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpensesEvent.loadExpenses()';
}


}




/// @nodoc


class WatchExpenses implements ExpensesEvent {
  const WatchExpenses();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchExpenses);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpensesEvent.watchExpenses()';
}


}




/// @nodoc


class LoadExpenseById implements ExpensesEvent {
  const LoadExpenseById({required this.id});
  

 final  int id;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadExpenseByIdCopyWith<LoadExpenseById> get copyWith => _$LoadExpenseByIdCopyWithImpl<LoadExpenseById>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadExpenseById&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ExpensesEvent.loadExpenseById(id: $id)';
}


}

/// @nodoc
abstract mixin class $LoadExpenseByIdCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $LoadExpenseByIdCopyWith(LoadExpenseById value, $Res Function(LoadExpenseById) _then) = _$LoadExpenseByIdCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$LoadExpenseByIdCopyWithImpl<$Res>
    implements $LoadExpenseByIdCopyWith<$Res> {
  _$LoadExpenseByIdCopyWithImpl(this._self, this._then);

  final LoadExpenseById _self;
  final $Res Function(LoadExpenseById) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(LoadExpenseById(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CreateExpenseEvent implements ExpensesEvent {
  const CreateExpenseEvent({required this.expense});
  

 final  Expense expense;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateExpenseEventCopyWith<CreateExpenseEvent> get copyWith => _$CreateExpenseEventCopyWithImpl<CreateExpenseEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateExpenseEvent&&(identical(other.expense, expense) || other.expense == expense));
}


@override
int get hashCode => Object.hash(runtimeType,expense);

@override
String toString() {
  return 'ExpensesEvent.createExpense(expense: $expense)';
}


}

/// @nodoc
abstract mixin class $CreateExpenseEventCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $CreateExpenseEventCopyWith(CreateExpenseEvent value, $Res Function(CreateExpenseEvent) _then) = _$CreateExpenseEventCopyWithImpl;
@useResult
$Res call({
 Expense expense
});




}
/// @nodoc
class _$CreateExpenseEventCopyWithImpl<$Res>
    implements $CreateExpenseEventCopyWith<$Res> {
  _$CreateExpenseEventCopyWithImpl(this._self, this._then);

  final CreateExpenseEvent _self;
  final $Res Function(CreateExpenseEvent) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? expense = null,}) {
  return _then(CreateExpenseEvent(
expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as Expense,
  ));
}


}

/// @nodoc


class UpdateExpenseEvent implements ExpensesEvent {
  const UpdateExpenseEvent({required this.expense});
  

 final  Expense expense;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateExpenseEventCopyWith<UpdateExpenseEvent> get copyWith => _$UpdateExpenseEventCopyWithImpl<UpdateExpenseEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateExpenseEvent&&(identical(other.expense, expense) || other.expense == expense));
}


@override
int get hashCode => Object.hash(runtimeType,expense);

@override
String toString() {
  return 'ExpensesEvent.updateExpense(expense: $expense)';
}


}

/// @nodoc
abstract mixin class $UpdateExpenseEventCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $UpdateExpenseEventCopyWith(UpdateExpenseEvent value, $Res Function(UpdateExpenseEvent) _then) = _$UpdateExpenseEventCopyWithImpl;
@useResult
$Res call({
 Expense expense
});




}
/// @nodoc
class _$UpdateExpenseEventCopyWithImpl<$Res>
    implements $UpdateExpenseEventCopyWith<$Res> {
  _$UpdateExpenseEventCopyWithImpl(this._self, this._then);

  final UpdateExpenseEvent _self;
  final $Res Function(UpdateExpenseEvent) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? expense = null,}) {
  return _then(UpdateExpenseEvent(
expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as Expense,
  ));
}


}

/// @nodoc


class FilterExpensesByCategory implements ExpensesEvent {
  const FilterExpensesByCategory({required this.categoryId});
  

 final  int categoryId;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterExpensesByCategoryCopyWith<FilterExpensesByCategory> get copyWith => _$FilterExpensesByCategoryCopyWithImpl<FilterExpensesByCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterExpensesByCategory&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}


@override
int get hashCode => Object.hash(runtimeType,categoryId);

@override
String toString() {
  return 'ExpensesEvent.filterByCategory(categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class $FilterExpensesByCategoryCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $FilterExpensesByCategoryCopyWith(FilterExpensesByCategory value, $Res Function(FilterExpensesByCategory) _then) = _$FilterExpensesByCategoryCopyWithImpl;
@useResult
$Res call({
 int categoryId
});




}
/// @nodoc
class _$FilterExpensesByCategoryCopyWithImpl<$Res>
    implements $FilterExpensesByCategoryCopyWith<$Res> {
  _$FilterExpensesByCategoryCopyWithImpl(this._self, this._then);

  final FilterExpensesByCategory _self;
  final $Res Function(FilterExpensesByCategory) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoryId = null,}) {
  return _then(FilterExpensesByCategory(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class FilterExpensesByPaymentMethod implements ExpensesEvent {
  const FilterExpensesByPaymentMethod({required this.paymentMethodId});
  

 final  int paymentMethodId;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterExpensesByPaymentMethodCopyWith<FilterExpensesByPaymentMethod> get copyWith => _$FilterExpensesByPaymentMethodCopyWithImpl<FilterExpensesByPaymentMethod>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterExpensesByPaymentMethod&&(identical(other.paymentMethodId, paymentMethodId) || other.paymentMethodId == paymentMethodId));
}


@override
int get hashCode => Object.hash(runtimeType,paymentMethodId);

@override
String toString() {
  return 'ExpensesEvent.filterByPaymentMethod(paymentMethodId: $paymentMethodId)';
}


}

/// @nodoc
abstract mixin class $FilterExpensesByPaymentMethodCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $FilterExpensesByPaymentMethodCopyWith(FilterExpensesByPaymentMethod value, $Res Function(FilterExpensesByPaymentMethod) _then) = _$FilterExpensesByPaymentMethodCopyWithImpl;
@useResult
$Res call({
 int paymentMethodId
});




}
/// @nodoc
class _$FilterExpensesByPaymentMethodCopyWithImpl<$Res>
    implements $FilterExpensesByPaymentMethodCopyWith<$Res> {
  _$FilterExpensesByPaymentMethodCopyWithImpl(this._self, this._then);

  final FilterExpensesByPaymentMethod _self;
  final $Res Function(FilterExpensesByPaymentMethod) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? paymentMethodId = null,}) {
  return _then(FilterExpensesByPaymentMethod(
paymentMethodId: null == paymentMethodId ? _self.paymentMethodId : paymentMethodId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class FilterExpensesByStatus implements ExpensesEvent {
  const FilterExpensesByStatus({required this.status});
  

 final  String status;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterExpensesByStatusCopyWith<FilterExpensesByStatus> get copyWith => _$FilterExpensesByStatusCopyWithImpl<FilterExpensesByStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterExpensesByStatus&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'ExpensesEvent.filterByStatus(status: $status)';
}


}

/// @nodoc
abstract mixin class $FilterExpensesByStatusCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $FilterExpensesByStatusCopyWith(FilterExpensesByStatus value, $Res Function(FilterExpensesByStatus) _then) = _$FilterExpensesByStatusCopyWithImpl;
@useResult
$Res call({
 String status
});




}
/// @nodoc
class _$FilterExpensesByStatusCopyWithImpl<$Res>
    implements $FilterExpensesByStatusCopyWith<$Res> {
  _$FilterExpensesByStatusCopyWithImpl(this._self, this._then);

  final FilterExpensesByStatus _self;
  final $Res Function(FilterExpensesByStatus) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(FilterExpensesByStatus(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class FilterExpensesByDateRange implements ExpensesEvent {
  const FilterExpensesByDateRange({required this.startDate, required this.endDate});
  

 final  DateTime startDate;
 final  DateTime endDate;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterExpensesByDateRangeCopyWith<FilterExpensesByDateRange> get copyWith => _$FilterExpensesByDateRangeCopyWithImpl<FilterExpensesByDateRange>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterExpensesByDateRange&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate));
}


@override
int get hashCode => Object.hash(runtimeType,startDate,endDate);

@override
String toString() {
  return 'ExpensesEvent.filterByDateRange(startDate: $startDate, endDate: $endDate)';
}


}

/// @nodoc
abstract mixin class $FilterExpensesByDateRangeCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $FilterExpensesByDateRangeCopyWith(FilterExpensesByDateRange value, $Res Function(FilterExpensesByDateRange) _then) = _$FilterExpensesByDateRangeCopyWithImpl;
@useResult
$Res call({
 DateTime startDate, DateTime endDate
});




}
/// @nodoc
class _$FilterExpensesByDateRangeCopyWithImpl<$Res>
    implements $FilterExpensesByDateRangeCopyWith<$Res> {
  _$FilterExpensesByDateRangeCopyWithImpl(this._self, this._then);

  final FilterExpensesByDateRange _self;
  final $Res Function(FilterExpensesByDateRange) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? startDate = null,Object? endDate = null,}) {
  return _then(FilterExpensesByDateRange(
startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class ClearExpenseFilters implements ExpensesEvent {
  const ClearExpenseFilters();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearExpenseFilters);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpensesEvent.clearFilters()';
}


}




/// @nodoc


class SearchExpensesEvent implements ExpensesEvent {
  const SearchExpensesEvent({required this.keyword});
  

 final  String keyword;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchExpensesEventCopyWith<SearchExpensesEvent> get copyWith => _$SearchExpensesEventCopyWithImpl<SearchExpensesEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchExpensesEvent&&(identical(other.keyword, keyword) || other.keyword == keyword));
}


@override
int get hashCode => Object.hash(runtimeType,keyword);

@override
String toString() {
  return 'ExpensesEvent.searchExpenses(keyword: $keyword)';
}


}

/// @nodoc
abstract mixin class $SearchExpensesEventCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $SearchExpensesEventCopyWith(SearchExpensesEvent value, $Res Function(SearchExpensesEvent) _then) = _$SearchExpensesEventCopyWithImpl;
@useResult
$Res call({
 String keyword
});




}
/// @nodoc
class _$SearchExpensesEventCopyWithImpl<$Res>
    implements $SearchExpensesEventCopyWith<$Res> {
  _$SearchExpensesEventCopyWithImpl(this._self, this._then);

  final SearchExpensesEvent _self;
  final $Res Function(SearchExpensesEvent) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? keyword = null,}) {
  return _then(SearchExpensesEvent(
keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CancelExpenseEvent implements ExpensesEvent {
  const CancelExpenseEvent({required this.id, required this.cancelledBy, required this.reason});
  

 final  int id;
 final  int cancelledBy;
 final  String reason;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancelExpenseEventCopyWith<CancelExpenseEvent> get copyWith => _$CancelExpenseEventCopyWithImpl<CancelExpenseEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelExpenseEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.cancelledBy, cancelledBy) || other.cancelledBy == cancelledBy)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,id,cancelledBy,reason);

@override
String toString() {
  return 'ExpensesEvent.cancelExpense(id: $id, cancelledBy: $cancelledBy, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $CancelExpenseEventCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $CancelExpenseEventCopyWith(CancelExpenseEvent value, $Res Function(CancelExpenseEvent) _then) = _$CancelExpenseEventCopyWithImpl;
@useResult
$Res call({
 int id, int cancelledBy, String reason
});




}
/// @nodoc
class _$CancelExpenseEventCopyWithImpl<$Res>
    implements $CancelExpenseEventCopyWith<$Res> {
  _$CancelExpenseEventCopyWithImpl(this._self, this._then);

  final CancelExpenseEvent _self;
  final $Res Function(CancelExpenseEvent) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cancelledBy = null,Object? reason = null,}) {
  return _then(CancelExpenseEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cancelledBy: null == cancelledBy ? _self.cancelledBy : cancelledBy // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoadExpenseStatistics implements ExpensesEvent {
  const LoadExpenseStatistics();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadExpenseStatistics);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpensesEvent.loadStatistics()';
}


}




/// @nodoc


class LoadExpenseStatisticsByDateRange implements ExpensesEvent {
  const LoadExpenseStatisticsByDateRange({required this.startDate, required this.endDate});
  

 final  DateTime startDate;
 final  DateTime endDate;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadExpenseStatisticsByDateRangeCopyWith<LoadExpenseStatisticsByDateRange> get copyWith => _$LoadExpenseStatisticsByDateRangeCopyWithImpl<LoadExpenseStatisticsByDateRange>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadExpenseStatisticsByDateRange&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate));
}


@override
int get hashCode => Object.hash(runtimeType,startDate,endDate);

@override
String toString() {
  return 'ExpensesEvent.loadStatisticsByDateRange(startDate: $startDate, endDate: $endDate)';
}


}

/// @nodoc
abstract mixin class $LoadExpenseStatisticsByDateRangeCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $LoadExpenseStatisticsByDateRangeCopyWith(LoadExpenseStatisticsByDateRange value, $Res Function(LoadExpenseStatisticsByDateRange) _then) = _$LoadExpenseStatisticsByDateRangeCopyWithImpl;
@useResult
$Res call({
 DateTime startDate, DateTime endDate
});




}
/// @nodoc
class _$LoadExpenseStatisticsByDateRangeCopyWithImpl<$Res>
    implements $LoadExpenseStatisticsByDateRangeCopyWith<$Res> {
  _$LoadExpenseStatisticsByDateRangeCopyWithImpl(this._self, this._then);

  final LoadExpenseStatisticsByDateRange _self;
  final $Res Function(LoadExpenseStatisticsByDateRange) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? startDate = null,Object? endDate = null,}) {
  return _then(LoadExpenseStatisticsByDateRange(
startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class LoadTotalByCategory implements ExpensesEvent {
  const LoadTotalByCategory({required this.categoryId});
  

 final  int categoryId;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadTotalByCategoryCopyWith<LoadTotalByCategory> get copyWith => _$LoadTotalByCategoryCopyWithImpl<LoadTotalByCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadTotalByCategory&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}


@override
int get hashCode => Object.hash(runtimeType,categoryId);

@override
String toString() {
  return 'ExpensesEvent.loadTotalByCategory(categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class $LoadTotalByCategoryCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $LoadTotalByCategoryCopyWith(LoadTotalByCategory value, $Res Function(LoadTotalByCategory) _then) = _$LoadTotalByCategoryCopyWithImpl;
@useResult
$Res call({
 int categoryId
});




}
/// @nodoc
class _$LoadTotalByCategoryCopyWithImpl<$Res>
    implements $LoadTotalByCategoryCopyWith<$Res> {
  _$LoadTotalByCategoryCopyWithImpl(this._self, this._then);

  final LoadTotalByCategory _self;
  final $Res Function(LoadTotalByCategory) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoryId = null,}) {
  return _then(LoadTotalByCategory(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class LoadTotalByPaymentMethod implements ExpensesEvent {
  const LoadTotalByPaymentMethod({required this.paymentMethodId});
  

 final  int paymentMethodId;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadTotalByPaymentMethodCopyWith<LoadTotalByPaymentMethod> get copyWith => _$LoadTotalByPaymentMethodCopyWithImpl<LoadTotalByPaymentMethod>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadTotalByPaymentMethod&&(identical(other.paymentMethodId, paymentMethodId) || other.paymentMethodId == paymentMethodId));
}


@override
int get hashCode => Object.hash(runtimeType,paymentMethodId);

@override
String toString() {
  return 'ExpensesEvent.loadTotalByPaymentMethod(paymentMethodId: $paymentMethodId)';
}


}

/// @nodoc
abstract mixin class $LoadTotalByPaymentMethodCopyWith<$Res> implements $ExpensesEventCopyWith<$Res> {
  factory $LoadTotalByPaymentMethodCopyWith(LoadTotalByPaymentMethod value, $Res Function(LoadTotalByPaymentMethod) _then) = _$LoadTotalByPaymentMethodCopyWithImpl;
@useResult
$Res call({
 int paymentMethodId
});




}
/// @nodoc
class _$LoadTotalByPaymentMethodCopyWithImpl<$Res>
    implements $LoadTotalByPaymentMethodCopyWith<$Res> {
  _$LoadTotalByPaymentMethodCopyWithImpl(this._self, this._then);

  final LoadTotalByPaymentMethod _self;
  final $Res Function(LoadTotalByPaymentMethod) _then;

/// Create a copy of ExpensesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? paymentMethodId = null,}) {
  return _then(LoadTotalByPaymentMethod(
paymentMethodId: null == paymentMethodId ? _self.paymentMethodId : paymentMethodId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class LoadExpenseCounts implements ExpensesEvent {
  const LoadExpenseCounts();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadExpenseCounts);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpensesEvent.loadCounts()';
}


}




/// @nodoc


class ResetExpenses implements ExpensesEvent {
  const ResetExpenses();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetExpenses);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExpensesEvent.reset()';
}


}




// dart format on
