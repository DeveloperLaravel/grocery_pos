import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/returns_crud_usecases.dart';
import '../../domain/usecases/returns_query_usecases.dart' as query;
import '../../domain/usecases/returns_query_usecases.dart'
    hide WatchReturnById, WatchReturnsBySaleId, WatchAllReturns;
import '../../domain/usecases/returns_workflow_usecases.dart';
import 'returns_event.dart';
import 'returns_state.dart';

@injectable
class ReturnsBloc extends Bloc<ReturnsEvent, ReturnsState> {
  // =====================================================
  // CRUD USECASES
  // =====================================================

  final CreateReturn _createReturn;
  final DeleteDraftReturn _deleteDraftReturn;
  final UpdateReturnNotes _updateReturnNotes;

  // =====================================================
  // QUERY USECASES
  // =====================================================

  final GetAllReturns _getAllReturns;
  final query.WatchAllReturns _watchAllReturns;
  final GetReturnById _getReturnById;
  final query.WatchReturnById _watchReturnById;
  final GetReturnsBySaleId _getReturnsBySaleId;
  final query.WatchReturnsBySaleId _watchReturnsBySaleId;
  final GetReturnsByStatus _getReturnsByStatus;
  final GetReturnByNumber _getReturnByNumber;
  final GetReturnsCount _getReturnsCount;
  final GetTotalReturnedAmount _getTotalReturnedAmount;

  // =====================================================
  // WORKFLOW USECASES
  // =====================================================

  final RecalculateReturn _recalculateReturn;
  final ConfirmReturn _confirmReturn;
  final CancelReturn _cancelReturn;
  final RecordRefund _recordRefund;

  // =====================================================
  // SUBSCRIPTIONS
  // =====================================================

  StreamSubscription? _returnsSubscription;
  StreamSubscription? _returnSubscription;

  ReturnsBloc(
    DraftInvoiceReturn draft,
    this._createReturn,
    this._deleteDraftReturn,
    this._updateReturnNotes,
    this._getAllReturns,
    this._watchAllReturns,
    this._getReturnById,
    this._watchReturnById,
    this._getReturnsBySaleId,
    this._watchReturnsBySaleId,
    this._getReturnsByStatus,
    this._getReturnByNumber,
    this._getReturnsCount,
    this._getTotalReturnedAmount,
    this._recalculateReturn,
    this._confirmReturn,
    this._cancelReturn,
    this._recordRefund,
  ) : super(const ReturnsState()) {
    on<LoadAllReturns>(_onLoadAll);
    on<WatchAllReturns>(_onWatchAll);
    on<LoadReturnById>(_onLoadById);
    on<WatchReturnById>(_onWatchById);
    on<LoadReturnsBySaleId>(_onLoadBySaleId);
    on<WatchReturnsBySaleId>(_onWatchBySaleId);
    on<LoadReturnsByStatus>(_onLoadByStatus);
    on<SearchReturnByNumber>(_onSearchByNumber);

    on<DraftInvoiceRequested>((event, emit) async {
      if (state.isSaving || state.isProcessing) return;
      emit(
        state.copyWith(
          isSaving: true,
          errorMessage: null,
          successMessage: null,
        ),
      );
      final result = await draft(
        event.invoice,
        event.number,
        event.disposition,
      ).run();
      if (emit.isDone) return;
      result.match((error) => _setError(emit, error), (id) {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'حُفظت مسودة المرتجع رقم $id',
          ),
        );
        if (!isClosed) add(const ReturnsEvent.loadAll());
      });
    });
    on<CreateReturnEvent>(_onCreate);
    on<DeleteDraftReturnEvent>(_onDeleteDraft);
    on<UpdateReturnNotesEvent>(_onUpdateNotes);

    on<RecalculateReturnEvent>(_onRecalculate);
    on<ConfirmReturnEvent>(_onConfirm);
    on<CancelReturnEvent>(_onCancel);
    on<RecordReturnRefundEvent>(_onRecordRefund);

    on<LoadReturnsStatistics>(_onLoadStatistics);
    on<ReturnsStreamAllUpdated>((event, emit) {
      emit(
        state.copyWith(
          returns: event.returns,
          isLoading: false,
          errorMessage: null,
        ),
      );
    });

    on<ReturnsStreamAllFailed>((event, emit) {
      _setError(emit, event.message);
    });

    on<ReturnsStreamReturnUpdated>((event, emit) {
      emit(
        state.copyWith(
          selectedReturn: event.returnData,
          isLoading: false,
          errorMessage: event.returnData == null ? 'المرتجع غير موجود' : null,
        ),
      );
    });

    on<ReturnsStreamReturnFailed>((event, emit) {
      _setError(emit, event.message);
    });
    on<ClearReturnsMessage>(
      (event, emit) =>
          emit(state.copyWith(errorMessage: null, successMessage: null)),
    );
  }

  // =====================================================
  // HELPERS
  // =====================================================

  void _setError(Emitter<ReturnsState> emit, String message) {
    emit(
      state.copyWith(
        isLoading: false,
        isSaving: false,
        isDeleting: false,
        isProcessing: false,
        errorMessage: message,
        successMessage: null,
      ),
    );
  }

  Future<void> _refreshStatistics(Emitter<ReturnsState> emit) async {
    final countResult = await _getReturnsCount().run();
    final amountResult = await _getTotalReturnedAmount().run();

    emit(
      state.copyWith(
        returnsCount: countResult.fold(
          (_) => state.returnsCount,
          (value) => value,
        ),
        totalReturnedAmount: amountResult.fold(
          (_) => state.totalReturnedAmount,
          (value) => value,
        ),
      ),
    );
  }

  // =====================================================
  // LOAD ALL
  // =====================================================

  Future<void> _onLoadAll(
    LoadAllReturns event,
    Emitter<ReturnsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getAllReturns().run();

    result.match((error) => _setError(emit, error), (data) {
      emit(state.copyWith(returns: data, isLoading: false, errorMessage: null));
    });
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

  Future<void> _onWatchAll(
    WatchAllReturns event,
    Emitter<ReturnsState> emit,
  ) async {
    await _returnsSubscription?.cancel();

    emit(state.copyWith(isLoading: true, errorMessage: null));

    _returnsSubscription = _watchAllReturns().listen(
      (result) {
        if (isClosed) return;
        result.match(
          (error) => add(ReturnsEvent.streamAllFailed(message: error)),
          (data) => add(ReturnsEvent.streamAllUpdated(returns: data)),
        );
      },
      onError: (Object error) {
        if (!isClosed) {
          add(ReturnsEvent.streamAllFailed(message: error.toString()));
        }
      },
    );
  }

  // =====================================================
  // LOAD BY ID
  // =====================================================

  Future<void> _onLoadById(
    LoadReturnById event,
    Emitter<ReturnsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getReturnById(event.id).run();

    result.match((error) => _setError(emit, error), (data) {
      emit(
        state.copyWith(
          selectedReturn: data,
          isLoading: false,
          errorMessage: data == null ? 'المرتجع غير موجود' : null,
        ),
      );
    });
  }

  // =====================================================
  // WATCH BY ID
  // =====================================================

  Future<void> _onWatchById(
    WatchReturnById event,
    Emitter<ReturnsState> emit,
  ) async {
    await _returnSubscription?.cancel();

    emit(state.copyWith(isLoading: true, errorMessage: null));

    _returnSubscription = _watchReturnById(event.id).listen(
      (result) {
        if (isClosed) return;

        result.match(
          (error) {
            add(ReturnsEvent.streamReturnFailed(message: error));
          },
          (data) {
            if (!isClosed) {
              emit(
                state.copyWith(
                  selectedReturn: data,
                  isLoading: false,
                  errorMessage: data == null ? 'المرتجع غير موجود' : null,
                ),
              );
            }
          },
        );
      },
      onError: (Object error) {
        if (!isClosed) {
          add(ReturnsEvent.streamReturnFailed(message: error.toString()));
        }
      },
    );
  }

  // =====================================================
  // LOAD BY SALE
  // =====================================================

  Future<void> _onLoadBySaleId(
    LoadReturnsBySaleId event,
    Emitter<ReturnsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _getReturnsBySaleId(event.saleId).run();

    result.match(
      (error) => _setError(emit, error),
      (data) => emit(
        state.copyWith(returns: data, isLoading: false, errorMessage: null),
      ),
    );
  }

  // =====================================================
  // WATCH BY SALE
  // =====================================================

  Future<void> _onWatchBySaleId(
    WatchReturnsBySaleId event,
    Emitter<ReturnsState> emit,
  ) async {
    await _returnsSubscription?.cancel();

    emit(state.copyWith(isLoading: true));

    _returnsSubscription = _watchReturnsBySaleId(event.saleId).listen(
      (result) {
        if (isClosed) return;

        result.match(
          (error) => add(ReturnsEvent.streamAllFailed(message: error)),
          (data) {
            if (!isClosed) {
              emit(
                state.copyWith(
                  returns: data,
                  isLoading: false,
                  errorMessage: null,
                ),
              );
            }
          },
        );
      },
      onError: (Object error) {
        if (!isClosed) {
          add(ReturnsEvent.streamAllFailed(message: error.toString()));
        }
      },
    );
  }

  // =====================================================
  // LOAD BY STATUS
  // =====================================================

  Future<void> _onLoadByStatus(
    LoadReturnsByStatus event,
    Emitter<ReturnsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _getReturnsByStatus(event.status).run();

    result.match(
      (error) => _setError(emit, error),
      (data) => emit(
        state.copyWith(returns: data, isLoading: false, errorMessage: null),
      ),
    );
  }

  // =====================================================
  // SEARCH BY NUMBER
  // =====================================================

  Future<void> _onSearchByNumber(
    SearchReturnByNumber event,
    Emitter<ReturnsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getReturnByNumber(event.number).run();

    result.match(
      (error) => _setError(emit, error),
      (data) => emit(
        state.copyWith(
          selectedReturn: data,
          isLoading: false,
          errorMessage: data == null ? 'لم يتم العثور على المرتجع' : null,
        ),
      ),
    );
  }

  // =====================================================
  // CREATE
  // =====================================================

  Future<void> _onCreate(
    CreateReturnEvent event,
    Emitter<ReturnsState> emit,
  ) async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _createReturn(
      returnNumber: event.returnNumber,
      saleId: event.saleId,
      customerId: event.customerId,
      returnType: event.returnType,
      refundStatus: event.refundStatus,
      reason: event.reason,
      notes: event.notes,
      createdBy: event.createdBy,
    ).run();

    await result.match((error) async => _setError(emit, error), (id) async {
      final fetched = await _getReturnById(id).run();

      emit(
        state.copyWith(
          selectedReturn: fetched.fold(
            (_) => state.selectedReturn,
            (value) => value,
          ),
          isSaving: false,
          successMessage: 'تم إنشاء المرتجع بنجاح',
          errorMessage: null,
        ),
      );

      await _refreshStatistics(emit);
    });
  }

  // =====================================================
  // DELETE DRAFT
  // =====================================================

  Future<void> _onDeleteDraft(
    DeleteDraftReturnEvent event,
    Emitter<ReturnsState> emit,
  ) async {
    if (state.isProcessing || state.isDeleting || state.isSaving) return;
    emit(state.copyWith(isDeleting: true, errorMessage: null));

    final result = await _deleteDraftReturn(event.returnId).run();

    await result.match((error) async => _setError(emit, error), (
      deleted,
    ) async {
      if (deleted == 0) {
        _setError(emit, 'لم يتم العثور على المرتجع');
        return;
      }

      emit(
        state.copyWith(
          selectedReturn: state.selectedReturn?.id == event.returnId
              ? null
              : state.selectedReturn,
          returns: state.returns.where((e) => e.id != event.returnId).toList(),
          isDeleting: false,
          successMessage: 'تم حذف المرتجع بنجاح',
          errorMessage: null,
        ),
      );

      await _refreshStatistics(emit);
    });
  }

  // =====================================================
  // UPDATE NOTES
  // =====================================================

  Future<void> _onUpdateNotes(
    UpdateReturnNotesEvent event,
    Emitter<ReturnsState> emit,
  ) async {
    emit(state.copyWith(isSaving: true, errorMessage: null));

    final result = await _updateReturnNotes(
      returnId: event.returnId,
      reason: event.reason,
      notes: event.notes,
    ).run();

    await result.match((error) async => _setError(emit, error), (
      updated,
    ) async {
      if (!updated) {
        _setError(emit, 'تعذر تعديل بيانات المرتجع');
        return;
      }

      final fetched = await _getReturnById(event.returnId).run();

      emit(
        state.copyWith(
          selectedReturn: fetched.fold(
            (_) => state.selectedReturn,
            (value) => value,
          ),
          isSaving: false,
          successMessage: 'تم تعديل بيانات المرتجع',
          errorMessage: null,
        ),
      );
    });
  }

  // =====================================================
  // RECALCULATE
  // =====================================================

  Future<void> _onRecalculate(
    RecalculateReturnEvent event,
    Emitter<ReturnsState> emit,
  ) async {
    emit(state.copyWith(isProcessing: true));

    final result = await _recalculateReturn(event.returnId).run();

    await result.match((error) async => _setError(emit, error), (_) async {
      final fetched = await _getReturnById(event.returnId).run();

      emit(
        state.copyWith(
          selectedReturn: fetched.fold(
            (_) => state.selectedReturn,
            (value) => value,
          ),
          isProcessing: false,
          successMessage: 'تم تحديث إجماليات المرتجع',
          errorMessage: null,
        ),
      );
    });
  }

  // =====================================================
  // CONFIRM
  // =====================================================

  Future<void> _onConfirm(
    ConfirmReturnEvent event,
    Emitter<ReturnsState> emit,
  ) async {
    if (state.isProcessing || state.isDeleting || state.isSaving) return;
    emit(state.copyWith(isProcessing: true, errorMessage: null));

    final result = await _confirmReturn(
      returnId: event.returnId,
      confirmedBy: event.confirmedBy,
    ).run();

    await result.match((error) async => _setError(emit, error), (_) async {
      final fetched = await _getReturnById(event.returnId).run();

      emit(
        state.copyWith(
          selectedReturn: fetched.fold(
            (_) => state.selectedReturn,
            (value) => value,
          ),
          returns: state.returns.map((e) {
            if (e.id == event.returnId) {
              return fetched.fold((_) => e, (value) => value ?? e);
            }
            return e;
          }).toList(),
          isProcessing: false,
          successMessage: 'تم تأكيد المرتجع بنجاح',
          errorMessage: null,
        ),
      );

      await _refreshStatistics(emit);
    });
  }

  // =====================================================
  // CANCEL
  // =====================================================

  Future<void> _onCancel(
    CancelReturnEvent event,
    Emitter<ReturnsState> emit,
  ) async {
    if (state.isProcessing || state.isDeleting || state.isSaving) return;
    emit(state.copyWith(isProcessing: true, errorMessage: null));

    final result = await _cancelReturn(
      returnId: event.returnId,
      cancelledBy: event.cancelledBy,
    ).run();

    await result.match((error) async => _setError(emit, error), (_) async {
      final fetched = await _getReturnById(event.returnId).run();

      emit(
        state.copyWith(
          selectedReturn: fetched.fold(
            (_) => state.selectedReturn,
            (value) => value,
          ),
          returns: state.returns.map((e) {
            if (e.id == event.returnId) {
              return fetched.fold((_) => e, (value) => value ?? e);
            }
            return e;
          }).toList(),
          isProcessing: false,
          successMessage: 'تم إلغاء المرتجع بنجاح',
          errorMessage: null,
        ),
      );
    });
  }

  // =====================================================
  // RECORD REFUND
  // =====================================================

  Future<void> _onRecordRefund(
    RecordReturnRefundEvent event,
    Emitter<ReturnsState> emit,
  ) async {
    if (state.isProcessing || state.isDeleting || state.isSaving) return;
    emit(state.copyWith(isProcessing: true, errorMessage: null));

    final result = await _recordRefund(
      returnId: event.returnId,
      amount: event.amount,
      operationKey: event.operationKey,
      method: event.method,
      shiftId: event.shiftId,
      expectedRefundedMillimes: event.expectedRefundedMillimes,
    ).run();

    await result.match((error) async => _setError(emit, error), (_) async {
      final fetched = await _getReturnById(event.returnId).run();

      emit(
        state.copyWith(
          selectedReturn: fetched.fold(
            (_) => state.selectedReturn,
            (value) => value,
          ),
          returns: state.returns.map((e) {
            if (e.id == event.returnId) {
              return fetched.fold((_) => e, (value) => value ?? e);
            }
            return e;
          }).toList(),
          isProcessing: false,
          successMessage: 'تم تسجيل عملية الاسترداد',
          errorMessage: null,
        ),
      );

      await _refreshStatistics(emit);
    });
  }

  // =====================================================
  // STATISTICS
  // =====================================================

  Future<void> _onLoadStatistics(
    LoadReturnsStatistics event,
    Emitter<ReturnsState> emit,
  ) async {
    await _refreshStatistics(emit);
  }

  // =====================================================
  // CLOSE
  // =====================================================

  @override
  Future<void> close() async {
    await _returnsSubscription?.cancel();
    await _returnSubscription?.cancel();
    return super.close();
  }
}
