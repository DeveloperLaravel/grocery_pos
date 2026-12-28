import '../../domain/entities/shift_input.dart';
import '../../domain/repositories/shift_directory.dart';
import '../../domain/usecases/resolve_shift_desk.dart';
import '../../domain/usecases/read_shift_directory.dart';

import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/cashier_shift.dart';

import '../../domain/usecases/get_cashier_shifts.dart';
import '../../domain/usecases/get_cashier_shift_by_id.dart';
import '../../domain/usecases/get_open_shift_for_register.dart';
import '../../domain/usecases/open_cashier_shift.dart';
import '../../domain/usecases/close_cashier_shift.dart';
import '../../domain/usecases/cancel_cashier_shift.dart';
import '../../domain/usecases/watch_cashier_shifts.dart' as watch_usecase;

import 'cashier_shifts_event.dart';
import 'cashier_shifts_state.dart';

@injectable
class CashierShiftsBloc extends Bloc<CashierShiftsEvent, CashierShiftsState> {
  final GetCashierShifts _getCashierShifts;
  final watch_usecase.WatchCashierShifts _watchCashierShifts;
  final GetCashierShiftById _getCashierShiftById;
  final GetOpenShiftForRegister _getOpenShiftForRegister;
  final OpenCashierShift _openCashierShift;
  final CloseCashierShift _closeCashierShift;
  final CancelCashierShift _cancelCashierShift;

  ShiftSelection selection({int? terminalId}) => resolveShiftDesk(
    state.desks,
    terminalId: terminalId,
    registerId: state.selectedRegisterId,
  );

  bool submitInput(
    ShiftInput input, {
    CashierShift? shift,
    ShiftDesk? desk,
    bool cancel = false,
  }) {
    if (_busy || isClosed) return false;
    if (shift == null) {
      final employee = ShiftInput.employee(input.cashier);
      final cash = input.cash;
      if (employee == null ||
          cash == null ||
          desk == null ||
          !desk.active ||
          state.directoryLoading ||
          state.directoryError != null) {
        return false;
      }
      add(
        CashierShiftsEvent.open(
          registerId: desk.registerId,
          terminalId: desk.terminalId,
          cashierId: employee,
          openedBy: employee,
          openingCash: cash,
          openingNote: input.memo,
        ),
      );
    } else if (cancel) {
      final reason = input.memo;
      if (reason == null) return false;
      add(CashierShiftsEvent.cancel(shiftId: shift.id, reason: reason));
    } else {
      if (!ShiftInput.validMoney(
        input.amount,
        optional: !requiresCount(shift.registerId),
      )) {
        return false;
      }
      add(
        CashierShiftsEvent.close(
          shiftId: shift.id,
          countedCash: input.cash,
          closedBy: shift.cashierId,
          closingNote: input.memo,
        ),
      );
    }
    return true;
  }

  bool requiresCount(int? registerId) =>
      state.desks
          .where((d) => d.registerId == registerId)
          .firstOrNull
          ?.requireCount ??
      true;

  final ReadShiftDirectory _directory;
  final ResolveShiftDesk resolveShiftDesk;
  int _generation = 0;
  bool get _busy => state.mutating;
  StreamSubscription<List<CashierShift>>? _subscription;

  CashierShiftsBloc(
    this._getCashierShifts,
    this._watchCashierShifts,
    this._getCashierShiftById,
    this._getOpenShiftForRegister,
    this._openCashierShift,
    this._closeCashierShift,
    this._cancelCashierShift,
    this._directory,
    this.resolveShiftDesk,
  ) : super(const CashierShiftsState()) {
    on<SelectShiftRegister>((event, emit) {
      if (!_busy) emit(state.copyWith(selectedRegisterId: event.id));
    });
    on<LoadShiftDirectory>((event, emit) async {
      if (state.directoryLoading) return;
      emit(state.copyWith(directoryLoading: true, directoryError: null));
      try {
        final items = await _directory();
        emit(
          state.copyWith(
            directoryLoading: false,
            desks: items.desks,
            setup: items.setup,
          ),
        );
      } catch (_) {
        emit(
          state.copyWith(
            directoryLoading: false,
            directoryError: 'تعذر تحميل الأجهزة والصناديق',
          ),
        );
      }
    });
    on<LoadCashierShifts>(_onLoad);
    on<WatchCashierShifts>(_onWatch);
    on<StopWatchingCashierShifts>(_onStopWatching);

    on<GetCashierShiftByIdEvent>(_onGetById);
    on<GetOpenShiftForRegisterEvent>(_onGetOpenForRegister);

    on<OpenCashierShiftEvent>(_onOpen);
    on<CloseCashierShiftEvent>(_onClose);
    on<CancelCashierShiftEvent>(_onCancel);

    on<ClearCashierShiftsMessage>(_onClearMessage);

    on<CashierShiftsUpdated>(_onShiftsUpdated);
    on<CashierShiftsWatchFailed>(_onWatchFailed);
  }

  // ==========================================
  // Load shifts
  // ==========================================

  Future<void> _onLoad(
    LoadCashierShifts event,
    Emitter<CashierShiftsState> emit,
  ) async {
    emit(
      state.copyWith(isLoading: true, filter: event.filter, errorMessage: null),
    );

    try {
      final shifts = await _getCashierShifts.run(filter: event.filter);

      emit(
        state.copyWith(shifts: shifts, isLoading: false, errorMessage: null),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: _errorMessage(e)));
    }
  }

  // ==========================================
  // Watch shifts
  // ==========================================

  Future<void> _onWatch(
    WatchCashierShifts event,
    Emitter<CashierShiftsState> emit,
  ) async {
    final generation = ++_generation;
    final previous = _subscription;
    _subscription = null;
    await previous?.cancel();
    if (generation != _generation || isClosed) return;

    emit(
      state.copyWith(
        isWatching: true,
        isLoading: true,
        filter: event.filter,
        errorMessage: null,
      ),
    );

    try {
      _subscription = _watchCashierShifts
          .run(filter: event.filter)
          .listen(
            (shifts) {
              if (!isClosed && generation == _generation) {
                add(
                  CashierShiftsEvent.updated(
                    shifts: shifts,
                    generation: generation,
                  ),
                );
              }
            },
            onError: (Object error) {
              if (isClosed || generation != _generation) return;
              add(
                CashierShiftsEvent.watchFailed(
                  generation: generation,
                  message: _errorMessage(error),
                ),
              );
            },
          );
    } catch (e) {
      emit(
        state.copyWith(
          isWatching: false,
          isLoading: false,
          errorMessage: _errorMessage(e),
        ),
      );
    }
  }

  Future<void> _onShiftsUpdated(
    CashierShiftsUpdated event,
    Emitter<CashierShiftsState> emit,
  ) async {
    if (event.generation != null && event.generation != _generation) return;
    emit(
      state.copyWith(
        shifts: event.shifts,
        openShift:
            event.shifts
                .where(
                  (s) => s.id == state.lastCreatedShiftId && s.status == 'open',
                )
                .firstOrNull ??
            event.shifts
                .where((s) => s.id == state.openShift?.id && s.status == 'open')
                .firstOrNull,
        isLoading: false,
        isWatching: true,
        errorMessage: null,
      ),
    );
  }

  Future<void> _onWatchFailed(
    CashierShiftsWatchFailed event,
    Emitter<CashierShiftsState> emit,
  ) async {
    if (event.generation != null && event.generation != _generation) return;
    emit(state.copyWith(isLoading: false, errorMessage: event.message));
  }

  // ==========================================
  // Stop watching
  // ==========================================

  Future<void> _onStopWatching(
    StopWatchingCashierShifts event,
    Emitter<CashierShiftsState> emit,
  ) async {
    final generation = ++_generation;
    final previous = _subscription;
    _subscription = null;
    await previous?.cancel();
    if (generation != _generation || isClosed) return;

    emit(state.copyWith(isWatching: false));
  }

  // ==========================================
  // Get shift by ID
  // ==========================================

  Future<void> _onGetById(
    GetCashierShiftByIdEvent event,
    Emitter<CashierShiftsState> emit,
  ) async {
    emit(state.copyWith(isLoadingDetails: true, errorMessage: null));

    try {
      final shift = await _getCashierShiftById.run(event.id);

      if (shift == null) {
        emit(
          state.copyWith(
            selectedShift: null,
            isLoadingDetails: false,
            errorMessage: 'الوردية غير موجودة.',
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          selectedShift: shift,
          isLoadingDetails: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(isLoadingDetails: false, errorMessage: _errorMessage(e)),
      );
    }
  }

  // ==========================================
  // Get open shift for register
  // ==========================================

  Future<void> _onGetOpenForRegister(
    GetOpenShiftForRegisterEvent event,
    Emitter<CashierShiftsState> emit,
  ) async {
    emit(state.copyWith(isLoadingOpenShift: true, errorMessage: null));

    try {
      final shift = await _getOpenShiftForRegister.run(event.registerId);

      emit(
        state.copyWith(
          openShift: shift,
          isLoadingOpenShift: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoadingOpenShift: false,
          errorMessage: _errorMessage(e),
        ),
      );
    }
  }

  // ==========================================
  // Open shift
  // ==========================================

  Future<void> _onOpen(
    OpenCashierShiftEvent event,
    Emitter<CashierShiftsState> emit,
  ) async {
    if (_busy) return;
    emit(
      state.copyWith(
        isOpening: true,
        lastCreatedShiftId: null,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      final id = await _openCashierShift.run(
        registerId: event.registerId,
        terminalId: event.terminalId,
        cashierId: event.cashierId,
        shiftNumber: event.shiftNumber,
        openingCash: event.openingCash,
        openedBy: event.openedBy,
        openingNote: event.openingNote,
      );

      // A committed write stays successful even if a later refresh fails.
      emit(
        state.copyWith(
          lastCreatedShiftId: id,
          isOpening: false,
          successMessage: 'تم فتح الوردية بنجاح.',
          errorMessage: null,
        ),
      );
      if (!isClosed && !state.isWatching) {
        add(CashierShiftsEvent.load(filter: state.filter));
      }
    } catch (e) {
      emit(state.copyWith(isOpening: false, errorMessage: _errorMessage(e)));
    }
  }

  // ==========================================
  // Close shift
  // ==========================================

  Future<void> _onClose(
    CloseCashierShiftEvent event,
    Emitter<CashierShiftsState> emit,
  ) async {
    if (_busy) return;
    emit(
      state.copyWith(isClosing: true, errorMessage: null, successMessage: null),
    );

    try {
      final shift = await _closeCashierShift.run(
        shiftId: event.shiftId,
        countedCash: event.countedCash,
        closedBy: event.closedBy,
        closingNote: event.closingNote,
      );

      emit(
        state.copyWith(
          selectedShift: shift,
          openShift: state.openShift?.id == event.shiftId
              ? null
              : state.openShift,
          isClosing: false,
          successMessage: 'تم إغلاق الوردية بنجاح.',
          errorMessage: null,
        ),
      );
      if (!isClosed && !state.isWatching) {
        add(CashierShiftsEvent.load(filter: state.filter));
      }
    } catch (e) {
      emit(state.copyWith(isClosing: false, errorMessage: _errorMessage(e)));
    }
  }

  // ==========================================
  // Cancel shift
  // ==========================================

  Future<void> _onCancel(
    CancelCashierShiftEvent event,
    Emitter<CashierShiftsState> emit,
  ) async {
    if (_busy) return;
    emit(
      state.copyWith(
        isCancelling: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      await _cancelCashierShift.run(
        shiftId: event.shiftId,
        reason: event.reason,
      );

      emit(
        state.copyWith(
          selectedShift: state.selectedShift?.id == event.shiftId
              ? null
              : state.selectedShift,
          openShift: state.openShift?.id == event.shiftId
              ? null
              : state.openShift,
          isCancelling: false,
          successMessage: 'تم إلغاء الوردية بنجاح.',
          errorMessage: null,
        ),
      );
      if (!isClosed && !state.isWatching) {
        add(CashierShiftsEvent.load(filter: state.filter));
      }
    } catch (e) {
      emit(state.copyWith(isCancelling: false, errorMessage: _errorMessage(e)));
    }
  }

  // ==========================================
  // Clear messages
  // ==========================================

  void _onClearMessage(
    ClearCashierShiftsMessage event,
    Emitter<CashierShiftsState> emit,
  ) {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }

  // ==========================================
  // Error handling
  // ==========================================

  String _errorMessage(Object error) {
    final message = error.toString();

    if (message.startsWith('Bad state: ')) {
      return message.replaceFirst('Bad state: ', '');
    }

    if (message.startsWith('Invalid argument(s): ')) {
      return message.replaceFirst('Invalid argument(s): ', '');
    }

    return 'تعذرت العملية. راجع بيانات الوردية واتصال قاعدة البيانات.';
  }

  // ==========================================
  // Close
  // ==========================================

  @override
  Future<void> close() async {
    ++_generation;
    await _subscription?.cancel();
    _subscription = null;
    await super.close();
  }
}
