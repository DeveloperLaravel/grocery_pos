
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/cash_movement.dart';
import '../../domain/usecases/cancel_cash_movement_usecase.dart';
import '../../domain/usecases/create_cash_movement_usecase.dart';
import '../../domain/usecases/get_cash_movement_by_id_usecase.dart';
import '../../domain/usecases/get_cash_movements_usecase.dart';
import '../../domain/usecases/get_net_cash_for_shift_usecase.dart';
import '../../domain/usecases/watch_cash_movements_usecase.dart';

import 'cash_movements_event.dart';
import 'cash_movements_state.dart';

@injectable
class CashMovementsBloc
    extends Bloc<CashMovementsEvent, CashMovementsState> {
  final GetCashMovementsUseCase _getMovements;
  final WatchCashMovementsUseCase _watchMovements;
  final GetCashMovementByIdUseCase _getById;
  final CreateCashMovementUseCase _createMovement;
  final CancelCashMovementUseCase _cancelMovement;
  final GetNetCashForShiftUseCase _getNetCash;

  StreamSubscription<List<CashMovement>>? _subscription;

  CashMovementsBloc(
    this._getMovements,
    this._watchMovements,
    this._getById,
    this._createMovement,
    this._cancelMovement,
    this._getNetCash,
  ) : super(const CashMovementsState()) {
    on<LoadCashMovements>(_onLoad);
    on<WatchCashMovements>(_onWatch);
    on<StopWatchingCashMovements>(_onStopWatching);
    on<GetCashMovementById>(_onGetById);
    on<CreateCashMovement>(_onCreate);
    on<CancelCashMovement>(_onCancel);
    on<GetNetCashForShift>(_onGetNetCash);
    on<CashMovementsUpdated>(_onMovementsUpdated);
  }

  // Load movements

  Future<void> _onLoad(
    LoadCashMovements event,
    Emitter<CashMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      hasError: false,
      errorMessage: null,
      filter: event.filter,
    ));

    try {
      final movements = await _getMovements(event.filter);

      emit(state.copyWith(
        isLoading: false,
        movements: movements,
        filter: event.filter,
        hasError: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }

  // Watch movements

  Future<void> _onWatch(
    WatchCashMovements event,
    Emitter<CashMovementsState> emit,
  ) async {
    await _subscription?.cancel();
    _subscription = null;

    emit(state.copyWith(
      isWatching: true,
      isLoading: true,
      filter: event.filter,
      hasError: false,
      errorMessage: null,
    ));

    try {
      _subscription = _watchMovements(event.filter).listen(
        (movements) {
          add(
            CashMovementsEvent.updated(movements: movements),
          );
        },
        onError: (Object error, StackTrace stackTrace) {
          add(
            CashMovementsEvent.stopWatching(),
          );
          addError(error, stackTrace);
        },
      );
    } catch (e) {
      emit(state.copyWith(
        isWatching: false,
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }

  void _onMovementsUpdated(
    CashMovementsUpdated event,
    Emitter<CashMovementsState> emit,
  ) {
    emit(state.copyWith(
      movements: event.movements,
      isLoading: false,
      isWatching: true,
      hasError: false,
      errorMessage: null,
    ));
  }

  // Stop watching

  Future<void> _onStopWatching(
    StopWatchingCashMovements event,
    Emitter<CashMovementsState> emit,
  ) async {
    await _subscription?.cancel();
    _subscription = null;

    emit(state.copyWith(
      isWatching: false,
      isLoading: false,
    ));
  }

  // Get by ID

  Future<void> _onGetById(
    GetCashMovementById event,
    Emitter<CashMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    try {
      final movement = await _getById(event.id);

      emit(state.copyWith(
        isLoading: false,
        selectedMovement: movement,
        hasError: false,
        errorMessage: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }

  // Create movement

  Future<void> _onCreate(
    CreateCashMovement event,
    Emitter<CashMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isCreating: true,
      errorMessage: null,
      successMessage: null,
      hasError: false,
    ));

    try {
      await _createMovement(
        shiftId: event.shiftId,
        registerId: event.registerId,
        movementNumber: event.movementNumber,
        movementType: event.movementType,
        amount: event.amount,
        reason: event.reason,
        description: event.description,
        referenceType: event.referenceType,
        referenceId: event.referenceId,
        paymentMethod: event.paymentMethod,
        createdBy: event.createdBy,
        movementDate: event.movementDate,
      );

      emit(state.copyWith(
        isCreating: false,
        hasError: false,
        successMessage: 'تم تسجيل الحركة النقدية بنجاح.',
      ));

      _refreshWhenNotWatching();
    } catch (e) {
      emit(state.copyWith(
        isCreating: false,
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }

  // Cancel movement

  Future<void> _onCancel(
    CancelCashMovement event,
    Emitter<CashMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isCancelling: true,
      errorMessage: null,
      successMessage: null,
      hasError: false,
    ));

    try {
      await _cancelMovement(
        movementId: event.movementId,
        reason: event.reason,
        cancelledBy: event.cancelledBy,
      );

      emit(state.copyWith(
        isCancelling: false,
        hasError: false,
        successMessage: 'تم إلغاء الحركة النقدية بنجاح.',
      ));

      _refreshWhenNotWatching();
    } catch (e) {
      emit(state.copyWith(
        isCancelling: false,
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }

  void _refreshWhenNotWatching() {
    if (!state.isWatching) {
      add(CashMovementsEvent.load(filter: state.filter));
    }
  }

  // Net cash

  Future<void> _onGetNetCash(
    GetNetCashForShift event,
    Emitter<CashMovementsState> emit,
  ) async {
    try {
      final netCash = await _getNetCash(event.shiftId);

      emit(state.copyWith(
        netCash: netCash,
        hasError: false,
        errorMessage: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}