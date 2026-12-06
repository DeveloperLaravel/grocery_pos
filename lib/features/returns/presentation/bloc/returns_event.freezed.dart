// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'returns_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReturnsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReturnsEvent()';
  }
}

/// @nodoc
class $ReturnsEventCopyWith<$Res> {
  $ReturnsEventCopyWith(ReturnsEvent _, $Res Function(ReturnsEvent) __);
}

/// Adds pattern-matching-related methods to [ReturnsEvent].
extension ReturnsEventPatterns on ReturnsEvent {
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
    TResult Function(LoadAllReturns value)? loadAll,
    TResult Function(WatchAllReturns value)? watchAll,
    TResult Function(LoadReturnById value)? loadById,
    TResult Function(WatchReturnById value)? watchById,
    TResult Function(LoadReturnsBySaleId value)? loadBySaleId,
    TResult Function(WatchReturnsBySaleId value)? watchBySaleId,
    TResult Function(LoadReturnsByStatus value)? loadByStatus,
    TResult Function(SearchReturnByNumber value)? searchByNumber,
    TResult Function(CreateReturnEvent value)? create,
    TResult Function(DeleteDraftReturnEvent value)? deleteDraft,
    TResult Function(UpdateReturnNotesEvent value)? updateNotes,
    TResult Function(RecalculateReturnEvent value)? recalculate,
    TResult Function(ConfirmReturnEvent value)? confirm,
    TResult Function(CancelReturnEvent value)? cancel,
    TResult Function(RecordReturnRefundEvent value)? recordRefund,
    TResult Function(LoadReturnsStatistics value)? loadStatistics,
    TResult Function(ReturnsStreamAllUpdated value)? streamAllUpdated,
    TResult Function(ReturnsStreamAllFailed value)? streamAllFailed,
    TResult Function(ReturnsStreamReturnUpdated value)? streamReturnUpdated,
    TResult Function(ReturnsStreamReturnFailed value)? streamReturnFailed,
    TResult Function(ClearReturnsMessage value)? clearMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturns() when loadAll != null:
        return loadAll(_that);
      case WatchAllReturns() when watchAll != null:
        return watchAll(_that);
      case LoadReturnById() when loadById != null:
        return loadById(_that);
      case WatchReturnById() when watchById != null:
        return watchById(_that);
      case LoadReturnsBySaleId() when loadBySaleId != null:
        return loadBySaleId(_that);
      case WatchReturnsBySaleId() when watchBySaleId != null:
        return watchBySaleId(_that);
      case LoadReturnsByStatus() when loadByStatus != null:
        return loadByStatus(_that);
      case SearchReturnByNumber() when searchByNumber != null:
        return searchByNumber(_that);
      case CreateReturnEvent() when create != null:
        return create(_that);
      case DeleteDraftReturnEvent() when deleteDraft != null:
        return deleteDraft(_that);
      case UpdateReturnNotesEvent() when updateNotes != null:
        return updateNotes(_that);
      case RecalculateReturnEvent() when recalculate != null:
        return recalculate(_that);
      case ConfirmReturnEvent() when confirm != null:
        return confirm(_that);
      case CancelReturnEvent() when cancel != null:
        return cancel(_that);
      case RecordReturnRefundEvent() when recordRefund != null:
        return recordRefund(_that);
      case LoadReturnsStatistics() when loadStatistics != null:
        return loadStatistics(_that);
      case ReturnsStreamAllUpdated() when streamAllUpdated != null:
        return streamAllUpdated(_that);
      case ReturnsStreamAllFailed() when streamAllFailed != null:
        return streamAllFailed(_that);
      case ReturnsStreamReturnUpdated() when streamReturnUpdated != null:
        return streamReturnUpdated(_that);
      case ReturnsStreamReturnFailed() when streamReturnFailed != null:
        return streamReturnFailed(_that);
      case ClearReturnsMessage() when clearMessage != null:
        return clearMessage(_that);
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
    required TResult Function(LoadAllReturns value) loadAll,
    required TResult Function(WatchAllReturns value) watchAll,
    required TResult Function(LoadReturnById value) loadById,
    required TResult Function(WatchReturnById value) watchById,
    required TResult Function(LoadReturnsBySaleId value) loadBySaleId,
    required TResult Function(WatchReturnsBySaleId value) watchBySaleId,
    required TResult Function(LoadReturnsByStatus value) loadByStatus,
    required TResult Function(SearchReturnByNumber value) searchByNumber,
    required TResult Function(CreateReturnEvent value) create,
    required TResult Function(DeleteDraftReturnEvent value) deleteDraft,
    required TResult Function(UpdateReturnNotesEvent value) updateNotes,
    required TResult Function(RecalculateReturnEvent value) recalculate,
    required TResult Function(ConfirmReturnEvent value) confirm,
    required TResult Function(CancelReturnEvent value) cancel,
    required TResult Function(RecordReturnRefundEvent value) recordRefund,
    required TResult Function(LoadReturnsStatistics value) loadStatistics,
    required TResult Function(ReturnsStreamAllUpdated value) streamAllUpdated,
    required TResult Function(ReturnsStreamAllFailed value) streamAllFailed,
    required TResult Function(ReturnsStreamReturnUpdated value)
        streamReturnUpdated,
    required TResult Function(ReturnsStreamReturnFailed value)
        streamReturnFailed,
    required TResult Function(ClearReturnsMessage value) clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturns():
        return loadAll(_that);
      case WatchAllReturns():
        return watchAll(_that);
      case LoadReturnById():
        return loadById(_that);
      case WatchReturnById():
        return watchById(_that);
      case LoadReturnsBySaleId():
        return loadBySaleId(_that);
      case WatchReturnsBySaleId():
        return watchBySaleId(_that);
      case LoadReturnsByStatus():
        return loadByStatus(_that);
      case SearchReturnByNumber():
        return searchByNumber(_that);
      case CreateReturnEvent():
        return create(_that);
      case DeleteDraftReturnEvent():
        return deleteDraft(_that);
      case UpdateReturnNotesEvent():
        return updateNotes(_that);
      case RecalculateReturnEvent():
        return recalculate(_that);
      case ConfirmReturnEvent():
        return confirm(_that);
      case CancelReturnEvent():
        return cancel(_that);
      case RecordReturnRefundEvent():
        return recordRefund(_that);
      case LoadReturnsStatistics():
        return loadStatistics(_that);
      case ReturnsStreamAllUpdated():
        return streamAllUpdated(_that);
      case ReturnsStreamAllFailed():
        return streamAllFailed(_that);
      case ReturnsStreamReturnUpdated():
        return streamReturnUpdated(_that);
      case ReturnsStreamReturnFailed():
        return streamReturnFailed(_that);
      case ClearReturnsMessage():
        return clearMessage(_that);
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
    TResult? Function(LoadAllReturns value)? loadAll,
    TResult? Function(WatchAllReturns value)? watchAll,
    TResult? Function(LoadReturnById value)? loadById,
    TResult? Function(WatchReturnById value)? watchById,
    TResult? Function(LoadReturnsBySaleId value)? loadBySaleId,
    TResult? Function(WatchReturnsBySaleId value)? watchBySaleId,
    TResult? Function(LoadReturnsByStatus value)? loadByStatus,
    TResult? Function(SearchReturnByNumber value)? searchByNumber,
    TResult? Function(CreateReturnEvent value)? create,
    TResult? Function(DeleteDraftReturnEvent value)? deleteDraft,
    TResult? Function(UpdateReturnNotesEvent value)? updateNotes,
    TResult? Function(RecalculateReturnEvent value)? recalculate,
    TResult? Function(ConfirmReturnEvent value)? confirm,
    TResult? Function(CancelReturnEvent value)? cancel,
    TResult? Function(RecordReturnRefundEvent value)? recordRefund,
    TResult? Function(LoadReturnsStatistics value)? loadStatistics,
    TResult? Function(ReturnsStreamAllUpdated value)? streamAllUpdated,
    TResult? Function(ReturnsStreamAllFailed value)? streamAllFailed,
    TResult? Function(ReturnsStreamReturnUpdated value)? streamReturnUpdated,
    TResult? Function(ReturnsStreamReturnFailed value)? streamReturnFailed,
    TResult? Function(ClearReturnsMessage value)? clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturns() when loadAll != null:
        return loadAll(_that);
      case WatchAllReturns() when watchAll != null:
        return watchAll(_that);
      case LoadReturnById() when loadById != null:
        return loadById(_that);
      case WatchReturnById() when watchById != null:
        return watchById(_that);
      case LoadReturnsBySaleId() when loadBySaleId != null:
        return loadBySaleId(_that);
      case WatchReturnsBySaleId() when watchBySaleId != null:
        return watchBySaleId(_that);
      case LoadReturnsByStatus() when loadByStatus != null:
        return loadByStatus(_that);
      case SearchReturnByNumber() when searchByNumber != null:
        return searchByNumber(_that);
      case CreateReturnEvent() when create != null:
        return create(_that);
      case DeleteDraftReturnEvent() when deleteDraft != null:
        return deleteDraft(_that);
      case UpdateReturnNotesEvent() when updateNotes != null:
        return updateNotes(_that);
      case RecalculateReturnEvent() when recalculate != null:
        return recalculate(_that);
      case ConfirmReturnEvent() when confirm != null:
        return confirm(_that);
      case CancelReturnEvent() when cancel != null:
        return cancel(_that);
      case RecordReturnRefundEvent() when recordRefund != null:
        return recordRefund(_that);
      case LoadReturnsStatistics() when loadStatistics != null:
        return loadStatistics(_that);
      case ReturnsStreamAllUpdated() when streamAllUpdated != null:
        return streamAllUpdated(_that);
      case ReturnsStreamAllFailed() when streamAllFailed != null:
        return streamAllFailed(_that);
      case ReturnsStreamReturnUpdated() when streamReturnUpdated != null:
        return streamReturnUpdated(_that);
      case ReturnsStreamReturnFailed() when streamReturnFailed != null:
        return streamReturnFailed(_that);
      case ClearReturnsMessage() when clearMessage != null:
        return clearMessage(_that);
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
    TResult Function()? loadAll,
    TResult Function()? watchAll,
    TResult Function(int id)? loadById,
    TResult Function(int id)? watchById,
    TResult Function(int saleId)? loadBySaleId,
    TResult Function(int saleId)? watchBySaleId,
    TResult Function(String status)? loadByStatus,
    TResult Function(String number)? searchByNumber,
    TResult Function(
            String returnNumber,
            int saleId,
            int? customerId,
            String returnType,
            String refundStatus,
            String? reason,
            String? notes,
            int? createdBy)?
        create,
    TResult Function(int returnId)? deleteDraft,
    TResult Function(int returnId, String? reason, String? notes)? updateNotes,
    TResult Function(int returnId)? recalculate,
    TResult Function(int returnId, int confirmedBy)? confirm,
    TResult Function(int returnId, int cancelledBy)? cancel,
    TResult Function(int returnId, double amount)? recordRefund,
    TResult Function()? loadStatistics,
    TResult Function(List<ReturnEntity> returns)? streamAllUpdated,
    TResult Function(String message)? streamAllFailed,
    TResult Function(ReturnEntity? returnData)? streamReturnUpdated,
    TResult Function(String message)? streamReturnFailed,
    TResult Function()? clearMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturns() when loadAll != null:
        return loadAll();
      case WatchAllReturns() when watchAll != null:
        return watchAll();
      case LoadReturnById() when loadById != null:
        return loadById(_that.id);
      case WatchReturnById() when watchById != null:
        return watchById(_that.id);
      case LoadReturnsBySaleId() when loadBySaleId != null:
        return loadBySaleId(_that.saleId);
      case WatchReturnsBySaleId() when watchBySaleId != null:
        return watchBySaleId(_that.saleId);
      case LoadReturnsByStatus() when loadByStatus != null:
        return loadByStatus(_that.status);
      case SearchReturnByNumber() when searchByNumber != null:
        return searchByNumber(_that.number);
      case CreateReturnEvent() when create != null:
        return create(
            _that.returnNumber,
            _that.saleId,
            _that.customerId,
            _that.returnType,
            _that.refundStatus,
            _that.reason,
            _that.notes,
            _that.createdBy);
      case DeleteDraftReturnEvent() when deleteDraft != null:
        return deleteDraft(_that.returnId);
      case UpdateReturnNotesEvent() when updateNotes != null:
        return updateNotes(_that.returnId, _that.reason, _that.notes);
      case RecalculateReturnEvent() when recalculate != null:
        return recalculate(_that.returnId);
      case ConfirmReturnEvent() when confirm != null:
        return confirm(_that.returnId, _that.confirmedBy);
      case CancelReturnEvent() when cancel != null:
        return cancel(_that.returnId, _that.cancelledBy);
      case RecordReturnRefundEvent() when recordRefund != null:
        return recordRefund(_that.returnId, _that.amount);
      case LoadReturnsStatistics() when loadStatistics != null:
        return loadStatistics();
      case ReturnsStreamAllUpdated() when streamAllUpdated != null:
        return streamAllUpdated(_that.returns);
      case ReturnsStreamAllFailed() when streamAllFailed != null:
        return streamAllFailed(_that.message);
      case ReturnsStreamReturnUpdated() when streamReturnUpdated != null:
        return streamReturnUpdated(_that.returnData);
      case ReturnsStreamReturnFailed() when streamReturnFailed != null:
        return streamReturnFailed(_that.message);
      case ClearReturnsMessage() when clearMessage != null:
        return clearMessage();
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
    required TResult Function() loadAll,
    required TResult Function() watchAll,
    required TResult Function(int id) loadById,
    required TResult Function(int id) watchById,
    required TResult Function(int saleId) loadBySaleId,
    required TResult Function(int saleId) watchBySaleId,
    required TResult Function(String status) loadByStatus,
    required TResult Function(String number) searchByNumber,
    required TResult Function(
            String returnNumber,
            int saleId,
            int? customerId,
            String returnType,
            String refundStatus,
            String? reason,
            String? notes,
            int? createdBy)
        create,
    required TResult Function(int returnId) deleteDraft,
    required TResult Function(int returnId, String? reason, String? notes)
        updateNotes,
    required TResult Function(int returnId) recalculate,
    required TResult Function(int returnId, int confirmedBy) confirm,
    required TResult Function(int returnId, int cancelledBy) cancel,
    required TResult Function(int returnId, double amount) recordRefund,
    required TResult Function() loadStatistics,
    required TResult Function(List<ReturnEntity> returns) streamAllUpdated,
    required TResult Function(String message) streamAllFailed,
    required TResult Function(ReturnEntity? returnData) streamReturnUpdated,
    required TResult Function(String message) streamReturnFailed,
    required TResult Function() clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturns():
        return loadAll();
      case WatchAllReturns():
        return watchAll();
      case LoadReturnById():
        return loadById(_that.id);
      case WatchReturnById():
        return watchById(_that.id);
      case LoadReturnsBySaleId():
        return loadBySaleId(_that.saleId);
      case WatchReturnsBySaleId():
        return watchBySaleId(_that.saleId);
      case LoadReturnsByStatus():
        return loadByStatus(_that.status);
      case SearchReturnByNumber():
        return searchByNumber(_that.number);
      case CreateReturnEvent():
        return create(
            _that.returnNumber,
            _that.saleId,
            _that.customerId,
            _that.returnType,
            _that.refundStatus,
            _that.reason,
            _that.notes,
            _that.createdBy);
      case DeleteDraftReturnEvent():
        return deleteDraft(_that.returnId);
      case UpdateReturnNotesEvent():
        return updateNotes(_that.returnId, _that.reason, _that.notes);
      case RecalculateReturnEvent():
        return recalculate(_that.returnId);
      case ConfirmReturnEvent():
        return confirm(_that.returnId, _that.confirmedBy);
      case CancelReturnEvent():
        return cancel(_that.returnId, _that.cancelledBy);
      case RecordReturnRefundEvent():
        return recordRefund(_that.returnId, _that.amount);
      case LoadReturnsStatistics():
        return loadStatistics();
      case ReturnsStreamAllUpdated():
        return streamAllUpdated(_that.returns);
      case ReturnsStreamAllFailed():
        return streamAllFailed(_that.message);
      case ReturnsStreamReturnUpdated():
        return streamReturnUpdated(_that.returnData);
      case ReturnsStreamReturnFailed():
        return streamReturnFailed(_that.message);
      case ClearReturnsMessage():
        return clearMessage();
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
    TResult? Function()? loadAll,
    TResult? Function()? watchAll,
    TResult? Function(int id)? loadById,
    TResult? Function(int id)? watchById,
    TResult? Function(int saleId)? loadBySaleId,
    TResult? Function(int saleId)? watchBySaleId,
    TResult? Function(String status)? loadByStatus,
    TResult? Function(String number)? searchByNumber,
    TResult? Function(
            String returnNumber,
            int saleId,
            int? customerId,
            String returnType,
            String refundStatus,
            String? reason,
            String? notes,
            int? createdBy)?
        create,
    TResult? Function(int returnId)? deleteDraft,
    TResult? Function(int returnId, String? reason, String? notes)? updateNotes,
    TResult? Function(int returnId)? recalculate,
    TResult? Function(int returnId, int confirmedBy)? confirm,
    TResult? Function(int returnId, int cancelledBy)? cancel,
    TResult? Function(int returnId, double amount)? recordRefund,
    TResult? Function()? loadStatistics,
    TResult? Function(List<ReturnEntity> returns)? streamAllUpdated,
    TResult? Function(String message)? streamAllFailed,
    TResult? Function(ReturnEntity? returnData)? streamReturnUpdated,
    TResult? Function(String message)? streamReturnFailed,
    TResult? Function()? clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturns() when loadAll != null:
        return loadAll();
      case WatchAllReturns() when watchAll != null:
        return watchAll();
      case LoadReturnById() when loadById != null:
        return loadById(_that.id);
      case WatchReturnById() when watchById != null:
        return watchById(_that.id);
      case LoadReturnsBySaleId() when loadBySaleId != null:
        return loadBySaleId(_that.saleId);
      case WatchReturnsBySaleId() when watchBySaleId != null:
        return watchBySaleId(_that.saleId);
      case LoadReturnsByStatus() when loadByStatus != null:
        return loadByStatus(_that.status);
      case SearchReturnByNumber() when searchByNumber != null:
        return searchByNumber(_that.number);
      case CreateReturnEvent() when create != null:
        return create(
            _that.returnNumber,
            _that.saleId,
            _that.customerId,
            _that.returnType,
            _that.refundStatus,
            _that.reason,
            _that.notes,
            _that.createdBy);
      case DeleteDraftReturnEvent() when deleteDraft != null:
        return deleteDraft(_that.returnId);
      case UpdateReturnNotesEvent() when updateNotes != null:
        return updateNotes(_that.returnId, _that.reason, _that.notes);
      case RecalculateReturnEvent() when recalculate != null:
        return recalculate(_that.returnId);
      case ConfirmReturnEvent() when confirm != null:
        return confirm(_that.returnId, _that.confirmedBy);
      case CancelReturnEvent() when cancel != null:
        return cancel(_that.returnId, _that.cancelledBy);
      case RecordReturnRefundEvent() when recordRefund != null:
        return recordRefund(_that.returnId, _that.amount);
      case LoadReturnsStatistics() when loadStatistics != null:
        return loadStatistics();
      case ReturnsStreamAllUpdated() when streamAllUpdated != null:
        return streamAllUpdated(_that.returns);
      case ReturnsStreamAllFailed() when streamAllFailed != null:
        return streamAllFailed(_that.message);
      case ReturnsStreamReturnUpdated() when streamReturnUpdated != null:
        return streamReturnUpdated(_that.returnData);
      case ReturnsStreamReturnFailed() when streamReturnFailed != null:
        return streamReturnFailed(_that.message);
      case ClearReturnsMessage() when clearMessage != null:
        return clearMessage();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllReturns implements ReturnsEvent {
  const LoadAllReturns();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAllReturns);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReturnsEvent.loadAll()';
  }
}

/// @nodoc

class WatchAllReturns implements ReturnsEvent {
  const WatchAllReturns();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchAllReturns);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReturnsEvent.watchAll()';
  }
}

/// @nodoc

class LoadReturnById implements ReturnsEvent {
  const LoadReturnById({required this.id});

  final int id;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadReturnByIdCopyWith<LoadReturnById> get copyWith =>
      _$LoadReturnByIdCopyWithImpl<LoadReturnById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadReturnById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ReturnsEvent.loadById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadReturnByIdCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $LoadReturnByIdCopyWith(
          LoadReturnById value, $Res Function(LoadReturnById) _then) =
      _$LoadReturnByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadReturnByIdCopyWithImpl<$Res>
    implements $LoadReturnByIdCopyWith<$Res> {
  _$LoadReturnByIdCopyWithImpl(this._self, this._then);

  final LoadReturnById _self;
  final $Res Function(LoadReturnById) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadReturnById(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchReturnById implements ReturnsEvent {
  const WatchReturnById({required this.id});

  final int id;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchReturnByIdCopyWith<WatchReturnById> get copyWith =>
      _$WatchReturnByIdCopyWithImpl<WatchReturnById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchReturnById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ReturnsEvent.watchById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $WatchReturnByIdCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $WatchReturnByIdCopyWith(
          WatchReturnById value, $Res Function(WatchReturnById) _then) =
      _$WatchReturnByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$WatchReturnByIdCopyWithImpl<$Res>
    implements $WatchReturnByIdCopyWith<$Res> {
  _$WatchReturnByIdCopyWithImpl(this._self, this._then);

  final WatchReturnById _self;
  final $Res Function(WatchReturnById) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(WatchReturnById(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadReturnsBySaleId implements ReturnsEvent {
  const LoadReturnsBySaleId({required this.saleId});

  final int saleId;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadReturnsBySaleIdCopyWith<LoadReturnsBySaleId> get copyWith =>
      _$LoadReturnsBySaleIdCopyWithImpl<LoadReturnsBySaleId>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadReturnsBySaleId &&
            (identical(other.saleId, saleId) || other.saleId == saleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, saleId);

  @override
  String toString() {
    return 'ReturnsEvent.loadBySaleId(saleId: $saleId)';
  }
}

/// @nodoc
abstract mixin class $LoadReturnsBySaleIdCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $LoadReturnsBySaleIdCopyWith(
          LoadReturnsBySaleId value, $Res Function(LoadReturnsBySaleId) _then) =
      _$LoadReturnsBySaleIdCopyWithImpl;
  @useResult
  $Res call({int saleId});
}

/// @nodoc
class _$LoadReturnsBySaleIdCopyWithImpl<$Res>
    implements $LoadReturnsBySaleIdCopyWith<$Res> {
  _$LoadReturnsBySaleIdCopyWithImpl(this._self, this._then);

  final LoadReturnsBySaleId _self;
  final $Res Function(LoadReturnsBySaleId) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleId = null,
  }) {
    return _then(LoadReturnsBySaleId(
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchReturnsBySaleId implements ReturnsEvent {
  const WatchReturnsBySaleId({required this.saleId});

  final int saleId;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchReturnsBySaleIdCopyWith<WatchReturnsBySaleId> get copyWith =>
      _$WatchReturnsBySaleIdCopyWithImpl<WatchReturnsBySaleId>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchReturnsBySaleId &&
            (identical(other.saleId, saleId) || other.saleId == saleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, saleId);

  @override
  String toString() {
    return 'ReturnsEvent.watchBySaleId(saleId: $saleId)';
  }
}

/// @nodoc
abstract mixin class $WatchReturnsBySaleIdCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $WatchReturnsBySaleIdCopyWith(WatchReturnsBySaleId value,
          $Res Function(WatchReturnsBySaleId) _then) =
      _$WatchReturnsBySaleIdCopyWithImpl;
  @useResult
  $Res call({int saleId});
}

/// @nodoc
class _$WatchReturnsBySaleIdCopyWithImpl<$Res>
    implements $WatchReturnsBySaleIdCopyWith<$Res> {
  _$WatchReturnsBySaleIdCopyWithImpl(this._self, this._then);

  final WatchReturnsBySaleId _self;
  final $Res Function(WatchReturnsBySaleId) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleId = null,
  }) {
    return _then(WatchReturnsBySaleId(
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadReturnsByStatus implements ReturnsEvent {
  const LoadReturnsByStatus({required this.status});

  final String status;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadReturnsByStatusCopyWith<LoadReturnsByStatus> get copyWith =>
      _$LoadReturnsByStatusCopyWithImpl<LoadReturnsByStatus>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadReturnsByStatus &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  @override
  String toString() {
    return 'ReturnsEvent.loadByStatus(status: $status)';
  }
}

/// @nodoc
abstract mixin class $LoadReturnsByStatusCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $LoadReturnsByStatusCopyWith(
          LoadReturnsByStatus value, $Res Function(LoadReturnsByStatus) _then) =
      _$LoadReturnsByStatusCopyWithImpl;
  @useResult
  $Res call({String status});
}

/// @nodoc
class _$LoadReturnsByStatusCopyWithImpl<$Res>
    implements $LoadReturnsByStatusCopyWith<$Res> {
  _$LoadReturnsByStatusCopyWithImpl(this._self, this._then);

  final LoadReturnsByStatus _self;
  final $Res Function(LoadReturnsByStatus) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
  }) {
    return _then(LoadReturnsByStatus(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SearchReturnByNumber implements ReturnsEvent {
  const SearchReturnByNumber({required this.number});

  final String number;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchReturnByNumberCopyWith<SearchReturnByNumber> get copyWith =>
      _$SearchReturnByNumberCopyWithImpl<SearchReturnByNumber>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchReturnByNumber &&
            (identical(other.number, number) || other.number == number));
  }

  @override
  int get hashCode => Object.hash(runtimeType, number);

  @override
  String toString() {
    return 'ReturnsEvent.searchByNumber(number: $number)';
  }
}

/// @nodoc
abstract mixin class $SearchReturnByNumberCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $SearchReturnByNumberCopyWith(SearchReturnByNumber value,
          $Res Function(SearchReturnByNumber) _then) =
      _$SearchReturnByNumberCopyWithImpl;
  @useResult
  $Res call({String number});
}

/// @nodoc
class _$SearchReturnByNumberCopyWithImpl<$Res>
    implements $SearchReturnByNumberCopyWith<$Res> {
  _$SearchReturnByNumberCopyWithImpl(this._self, this._then);

  final SearchReturnByNumber _self;
  final $Res Function(SearchReturnByNumber) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? number = null,
  }) {
    return _then(SearchReturnByNumber(
      number: null == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CreateReturnEvent implements ReturnsEvent {
  const CreateReturnEvent(
      {required this.returnNumber,
      required this.saleId,
      this.customerId,
      this.returnType = 'partial',
      this.refundStatus = 'pending',
      this.reason,
      this.notes,
      this.createdBy});

  final String returnNumber;
  final int saleId;
  final int? customerId;
  @JsonKey()
  final String returnType;
  @JsonKey()
  final String refundStatus;
  final String? reason;
  final String? notes;
  final int? createdBy;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateReturnEventCopyWith<CreateReturnEvent> get copyWith =>
      _$CreateReturnEventCopyWithImpl<CreateReturnEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateReturnEvent &&
            (identical(other.returnNumber, returnNumber) ||
                other.returnNumber == returnNumber) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.returnType, returnType) ||
                other.returnType == returnType) &&
            (identical(other.refundStatus, refundStatus) ||
                other.refundStatus == refundStatus) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnNumber, saleId, customerId,
      returnType, refundStatus, reason, notes, createdBy);

  @override
  String toString() {
    return 'ReturnsEvent.create(returnNumber: $returnNumber, saleId: $saleId, customerId: $customerId, returnType: $returnType, refundStatus: $refundStatus, reason: $reason, notes: $notes, createdBy: $createdBy)';
  }
}

/// @nodoc
abstract mixin class $CreateReturnEventCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $CreateReturnEventCopyWith(
          CreateReturnEvent value, $Res Function(CreateReturnEvent) _then) =
      _$CreateReturnEventCopyWithImpl;
  @useResult
  $Res call(
      {String returnNumber,
      int saleId,
      int? customerId,
      String returnType,
      String refundStatus,
      String? reason,
      String? notes,
      int? createdBy});
}

/// @nodoc
class _$CreateReturnEventCopyWithImpl<$Res>
    implements $CreateReturnEventCopyWith<$Res> {
  _$CreateReturnEventCopyWithImpl(this._self, this._then);

  final CreateReturnEvent _self;
  final $Res Function(CreateReturnEvent) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnNumber = null,
    Object? saleId = null,
    Object? customerId = freezed,
    Object? returnType = null,
    Object? refundStatus = null,
    Object? reason = freezed,
    Object? notes = freezed,
    Object? createdBy = freezed,
  }) {
    return _then(CreateReturnEvent(
      returnNumber: null == returnNumber
          ? _self.returnNumber
          : returnNumber // ignore: cast_nullable_to_non_nullable
              as String,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: freezed == customerId
          ? _self.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      returnType: null == returnType
          ? _self.returnType
          : returnType // ignore: cast_nullable_to_non_nullable
              as String,
      refundStatus: null == refundStatus
          ? _self.refundStatus
          : refundStatus // ignore: cast_nullable_to_non_nullable
              as String,
      reason: freezed == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class DeleteDraftReturnEvent implements ReturnsEvent {
  const DeleteDraftReturnEvent({required this.returnId});

  final int returnId;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteDraftReturnEventCopyWith<DeleteDraftReturnEvent> get copyWith =>
      _$DeleteDraftReturnEventCopyWithImpl<DeleteDraftReturnEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteDraftReturnEvent &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnId);

  @override
  String toString() {
    return 'ReturnsEvent.deleteDraft(returnId: $returnId)';
  }
}

/// @nodoc
abstract mixin class $DeleteDraftReturnEventCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $DeleteDraftReturnEventCopyWith(DeleteDraftReturnEvent value,
          $Res Function(DeleteDraftReturnEvent) _then) =
      _$DeleteDraftReturnEventCopyWithImpl;
  @useResult
  $Res call({int returnId});
}

/// @nodoc
class _$DeleteDraftReturnEventCopyWithImpl<$Res>
    implements $DeleteDraftReturnEventCopyWith<$Res> {
  _$DeleteDraftReturnEventCopyWithImpl(this._self, this._then);

  final DeleteDraftReturnEvent _self;
  final $Res Function(DeleteDraftReturnEvent) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
  }) {
    return _then(DeleteDraftReturnEvent(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class UpdateReturnNotesEvent implements ReturnsEvent {
  const UpdateReturnNotesEvent(
      {required this.returnId, this.reason, this.notes});

  final int returnId;
  final String? reason;
  final String? notes;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateReturnNotesEventCopyWith<UpdateReturnNotesEvent> get copyWith =>
      _$UpdateReturnNotesEventCopyWithImpl<UpdateReturnNotesEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateReturnNotesEvent &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnId, reason, notes);

  @override
  String toString() {
    return 'ReturnsEvent.updateNotes(returnId: $returnId, reason: $reason, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $UpdateReturnNotesEventCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $UpdateReturnNotesEventCopyWith(UpdateReturnNotesEvent value,
          $Res Function(UpdateReturnNotesEvent) _then) =
      _$UpdateReturnNotesEventCopyWithImpl;
  @useResult
  $Res call({int returnId, String? reason, String? notes});
}

/// @nodoc
class _$UpdateReturnNotesEventCopyWithImpl<$Res>
    implements $UpdateReturnNotesEventCopyWith<$Res> {
  _$UpdateReturnNotesEventCopyWithImpl(this._self, this._then);

  final UpdateReturnNotesEvent _self;
  final $Res Function(UpdateReturnNotesEvent) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
    Object? reason = freezed,
    Object? notes = freezed,
  }) {
    return _then(UpdateReturnNotesEvent(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
      reason: freezed == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class RecalculateReturnEvent implements ReturnsEvent {
  const RecalculateReturnEvent({required this.returnId});

  final int returnId;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RecalculateReturnEventCopyWith<RecalculateReturnEvent> get copyWith =>
      _$RecalculateReturnEventCopyWithImpl<RecalculateReturnEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RecalculateReturnEvent &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnId);

  @override
  String toString() {
    return 'ReturnsEvent.recalculate(returnId: $returnId)';
  }
}

/// @nodoc
abstract mixin class $RecalculateReturnEventCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $RecalculateReturnEventCopyWith(RecalculateReturnEvent value,
          $Res Function(RecalculateReturnEvent) _then) =
      _$RecalculateReturnEventCopyWithImpl;
  @useResult
  $Res call({int returnId});
}

/// @nodoc
class _$RecalculateReturnEventCopyWithImpl<$Res>
    implements $RecalculateReturnEventCopyWith<$Res> {
  _$RecalculateReturnEventCopyWithImpl(this._self, this._then);

  final RecalculateReturnEvent _self;
  final $Res Function(RecalculateReturnEvent) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
  }) {
    return _then(RecalculateReturnEvent(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ConfirmReturnEvent implements ReturnsEvent {
  const ConfirmReturnEvent({required this.returnId, required this.confirmedBy});

  final int returnId;
  final int confirmedBy;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConfirmReturnEventCopyWith<ConfirmReturnEvent> get copyWith =>
      _$ConfirmReturnEventCopyWithImpl<ConfirmReturnEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConfirmReturnEvent &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId) &&
            (identical(other.confirmedBy, confirmedBy) ||
                other.confirmedBy == confirmedBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnId, confirmedBy);

  @override
  String toString() {
    return 'ReturnsEvent.confirm(returnId: $returnId, confirmedBy: $confirmedBy)';
  }
}

/// @nodoc
abstract mixin class $ConfirmReturnEventCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $ConfirmReturnEventCopyWith(
          ConfirmReturnEvent value, $Res Function(ConfirmReturnEvent) _then) =
      _$ConfirmReturnEventCopyWithImpl;
  @useResult
  $Res call({int returnId, int confirmedBy});
}

/// @nodoc
class _$ConfirmReturnEventCopyWithImpl<$Res>
    implements $ConfirmReturnEventCopyWith<$Res> {
  _$ConfirmReturnEventCopyWithImpl(this._self, this._then);

  final ConfirmReturnEvent _self;
  final $Res Function(ConfirmReturnEvent) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
    Object? confirmedBy = null,
  }) {
    return _then(ConfirmReturnEvent(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
      confirmedBy: null == confirmedBy
          ? _self.confirmedBy
          : confirmedBy // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CancelReturnEvent implements ReturnsEvent {
  const CancelReturnEvent({required this.returnId, required this.cancelledBy});

  final int returnId;
  final int cancelledBy;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelReturnEventCopyWith<CancelReturnEvent> get copyWith =>
      _$CancelReturnEventCopyWithImpl<CancelReturnEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CancelReturnEvent &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId) &&
            (identical(other.cancelledBy, cancelledBy) ||
                other.cancelledBy == cancelledBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnId, cancelledBy);

  @override
  String toString() {
    return 'ReturnsEvent.cancel(returnId: $returnId, cancelledBy: $cancelledBy)';
  }
}

/// @nodoc
abstract mixin class $CancelReturnEventCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $CancelReturnEventCopyWith(
          CancelReturnEvent value, $Res Function(CancelReturnEvent) _then) =
      _$CancelReturnEventCopyWithImpl;
  @useResult
  $Res call({int returnId, int cancelledBy});
}

/// @nodoc
class _$CancelReturnEventCopyWithImpl<$Res>
    implements $CancelReturnEventCopyWith<$Res> {
  _$CancelReturnEventCopyWithImpl(this._self, this._then);

  final CancelReturnEvent _self;
  final $Res Function(CancelReturnEvent) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
    Object? cancelledBy = null,
  }) {
    return _then(CancelReturnEvent(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
      cancelledBy: null == cancelledBy
          ? _self.cancelledBy
          : cancelledBy // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class RecordReturnRefundEvent implements ReturnsEvent {
  const RecordReturnRefundEvent({required this.returnId, required this.amount});

  final int returnId;
  final double amount;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RecordReturnRefundEventCopyWith<RecordReturnRefundEvent> get copyWith =>
      _$RecordReturnRefundEventCopyWithImpl<RecordReturnRefundEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RecordReturnRefundEvent &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnId, amount);

  @override
  String toString() {
    return 'ReturnsEvent.recordRefund(returnId: $returnId, amount: $amount)';
  }
}

/// @nodoc
abstract mixin class $RecordReturnRefundEventCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $RecordReturnRefundEventCopyWith(RecordReturnRefundEvent value,
          $Res Function(RecordReturnRefundEvent) _then) =
      _$RecordReturnRefundEventCopyWithImpl;
  @useResult
  $Res call({int returnId, double amount});
}

/// @nodoc
class _$RecordReturnRefundEventCopyWithImpl<$Res>
    implements $RecordReturnRefundEventCopyWith<$Res> {
  _$RecordReturnRefundEventCopyWithImpl(this._self, this._then);

  final RecordReturnRefundEvent _self;
  final $Res Function(RecordReturnRefundEvent) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
    Object? amount = null,
  }) {
    return _then(RecordReturnRefundEvent(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class LoadReturnsStatistics implements ReturnsEvent {
  const LoadReturnsStatistics();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadReturnsStatistics);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReturnsEvent.loadStatistics()';
  }
}

/// @nodoc

class ReturnsStreamAllUpdated implements ReturnsEvent {
  const ReturnsStreamAllUpdated({required final List<ReturnEntity> returns})
      : _returns = returns;

  final List<ReturnEntity> _returns;
  List<ReturnEntity> get returns {
    if (_returns is EqualUnmodifiableListView) return _returns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_returns);
  }

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnsStreamAllUpdatedCopyWith<ReturnsStreamAllUpdated> get copyWith =>
      _$ReturnsStreamAllUpdatedCopyWithImpl<ReturnsStreamAllUpdated>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnsStreamAllUpdated &&
            const DeepCollectionEquality().equals(other._returns, _returns));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_returns));

  @override
  String toString() {
    return 'ReturnsEvent.streamAllUpdated(returns: $returns)';
  }
}

/// @nodoc
abstract mixin class $ReturnsStreamAllUpdatedCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $ReturnsStreamAllUpdatedCopyWith(ReturnsStreamAllUpdated value,
          $Res Function(ReturnsStreamAllUpdated) _then) =
      _$ReturnsStreamAllUpdatedCopyWithImpl;
  @useResult
  $Res call({List<ReturnEntity> returns});
}

/// @nodoc
class _$ReturnsStreamAllUpdatedCopyWithImpl<$Res>
    implements $ReturnsStreamAllUpdatedCopyWith<$Res> {
  _$ReturnsStreamAllUpdatedCopyWithImpl(this._self, this._then);

  final ReturnsStreamAllUpdated _self;
  final $Res Function(ReturnsStreamAllUpdated) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returns = null,
  }) {
    return _then(ReturnsStreamAllUpdated(
      returns: null == returns
          ? _self._returns
          : returns // ignore: cast_nullable_to_non_nullable
              as List<ReturnEntity>,
    ));
  }
}

/// @nodoc

class ReturnsStreamAllFailed implements ReturnsEvent {
  const ReturnsStreamAllFailed({required this.message});

  final String message;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnsStreamAllFailedCopyWith<ReturnsStreamAllFailed> get copyWith =>
      _$ReturnsStreamAllFailedCopyWithImpl<ReturnsStreamAllFailed>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnsStreamAllFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ReturnsEvent.streamAllFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ReturnsStreamAllFailedCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $ReturnsStreamAllFailedCopyWith(ReturnsStreamAllFailed value,
          $Res Function(ReturnsStreamAllFailed) _then) =
      _$ReturnsStreamAllFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$ReturnsStreamAllFailedCopyWithImpl<$Res>
    implements $ReturnsStreamAllFailedCopyWith<$Res> {
  _$ReturnsStreamAllFailedCopyWithImpl(this._self, this._then);

  final ReturnsStreamAllFailed _self;
  final $Res Function(ReturnsStreamAllFailed) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(ReturnsStreamAllFailed(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ReturnsStreamReturnUpdated implements ReturnsEvent {
  const ReturnsStreamReturnUpdated({required this.returnData});

  final ReturnEntity? returnData;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnsStreamReturnUpdatedCopyWith<ReturnsStreamReturnUpdated>
      get copyWith =>
          _$ReturnsStreamReturnUpdatedCopyWithImpl<ReturnsStreamReturnUpdated>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnsStreamReturnUpdated &&
            (identical(other.returnData, returnData) ||
                other.returnData == returnData));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnData);

  @override
  String toString() {
    return 'ReturnsEvent.streamReturnUpdated(returnData: $returnData)';
  }
}

/// @nodoc
abstract mixin class $ReturnsStreamReturnUpdatedCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $ReturnsStreamReturnUpdatedCopyWith(ReturnsStreamReturnUpdated value,
          $Res Function(ReturnsStreamReturnUpdated) _then) =
      _$ReturnsStreamReturnUpdatedCopyWithImpl;
  @useResult
  $Res call({ReturnEntity? returnData});

  $ReturnEntityCopyWith<$Res>? get returnData;
}

/// @nodoc
class _$ReturnsStreamReturnUpdatedCopyWithImpl<$Res>
    implements $ReturnsStreamReturnUpdatedCopyWith<$Res> {
  _$ReturnsStreamReturnUpdatedCopyWithImpl(this._self, this._then);

  final ReturnsStreamReturnUpdated _self;
  final $Res Function(ReturnsStreamReturnUpdated) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnData = freezed,
  }) {
    return _then(ReturnsStreamReturnUpdated(
      returnData: freezed == returnData
          ? _self.returnData
          : returnData // ignore: cast_nullable_to_non_nullable
              as ReturnEntity?,
    ));
  }

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReturnEntityCopyWith<$Res>? get returnData {
    if (_self.returnData == null) {
      return null;
    }

    return $ReturnEntityCopyWith<$Res>(_self.returnData!, (value) {
      return _then(_self.copyWith(returnData: value));
    });
  }
}

/// @nodoc

class ReturnsStreamReturnFailed implements ReturnsEvent {
  const ReturnsStreamReturnFailed({required this.message});

  final String message;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnsStreamReturnFailedCopyWith<ReturnsStreamReturnFailed> get copyWith =>
      _$ReturnsStreamReturnFailedCopyWithImpl<ReturnsStreamReturnFailed>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnsStreamReturnFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ReturnsEvent.streamReturnFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ReturnsStreamReturnFailedCopyWith<$Res>
    implements $ReturnsEventCopyWith<$Res> {
  factory $ReturnsStreamReturnFailedCopyWith(ReturnsStreamReturnFailed value,
          $Res Function(ReturnsStreamReturnFailed) _then) =
      _$ReturnsStreamReturnFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$ReturnsStreamReturnFailedCopyWithImpl<$Res>
    implements $ReturnsStreamReturnFailedCopyWith<$Res> {
  _$ReturnsStreamReturnFailedCopyWithImpl(this._self, this._then);

  final ReturnsStreamReturnFailed _self;
  final $Res Function(ReturnsStreamReturnFailed) _then;

  /// Create a copy of ReturnsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(ReturnsStreamReturnFailed(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ClearReturnsMessage implements ReturnsEvent {
  const ClearReturnsMessage();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearReturnsMessage);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReturnsEvent.clearMessage()';
  }
}

// dart format on
