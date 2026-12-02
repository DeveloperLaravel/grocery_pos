
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/cash_register.dart';
import '../../domain/usecases/create_register_usecase.dart';
import '../../domain/usecases/delete_register_usecase.dart';
import '../../domain/usecases/get_all_registers_usecase.dart';
import '../../domain/usecases/get_register_by_id_usecase.dart';
import '../../domain/usecases/set_default_register_usecase.dart';
import '../../domain/usecases/set_register_active_usecase.dart';
import '../../domain/usecases/update_register_usecase.dart';
import '../../domain/usecases/watch_registers_usecase.dart';

import 'cash_registers_event.dart';
import 'cash_registers_state.dart';

@injectable
class CashRegistersBloc
    extends Bloc<CashRegistersEvent, CashRegistersState> {
  final GetAllRegistersUseCase _getAllRegisters;
  final WatchRegistersUseCase _watchRegisters;
  final GetRegisterByIdUseCase _getRegisterById;
  final CreateRegisterUseCase _createRegister;
  final UpdateRegisterUseCase _updateRegister;
  final SetRegisterActiveUseCase _setRegisterActive;
  final SetDefaultRegisterUseCase _setDefaultRegister;
  final DeleteRegisterUseCase _deleteRegister;

  StreamSubscription? _registersSubscription;

  CashRegistersBloc(
    this._getAllRegisters,
    this._watchRegisters,
    this._getRegisterById,
    this._createRegister,
    this._updateRegister,
    this._setRegisterActive,
    this._setDefaultRegister,
    this._deleteRegister,
  ) : super(CashRegistersState.initial()) {
    on<LoadCashRegisters>(_onLoad);
    on<WatchCashRegisters>(_onWatch);
    on<GetCashRegisterById>(_onGetById);
    on<CreateCashRegister>(_onCreate);
    on<UpdateCashRegister>(_onUpdate);
    on<SetCashRegisterActive>(_onSetActive);
    on<SetDefaultCashRegister>(_onSetDefault);
    on<DeleteCashRegister>(_onDelete);
    on<StopWatchingCashRegisters>(_onStopWatching);
on<RegistersUpdated>((event, emit) {
  emit(state.copyWith(
    isLoading: false,
    registers: event.registers,
    errorMessage: null,
  ));
});

on<WatchRegistersFailed>((event, emit) {
  emit(state.copyWith(
    isLoading: false,
    errorMessage: event.message,
  ));
});

  }

  // Load registers
  Future<void> _onLoad(
    LoadCashRegisters event,
    Emitter<CashRegistersState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _getAllRegisters(
      storeId: event.storeId,
      terminalId: event.terminalId,
      activeOnly: event.activeOnly,
    );

    result.match(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (registers) => emit(state.copyWith(
        isLoading: false,
        registers: registers,
        errorMessage: null,
      )),
    );
  }

  // Watch registers
Future<void> _onWatch(
  WatchCashRegisters event,
  Emitter<CashRegistersState> emit,
) async {
  await _registersSubscription?.cancel();

  emit(state.copyWith(
    isLoading: true,
    errorMessage: null,
  ));

  _registersSubscription = _watchRegisters(
    storeId: event.storeId,
    terminalId: event.terminalId,
    activeOnly: event.activeOnly,
  ).listen(
    (result) {
      result.match(
        (error) => add(
          CashRegistersEvent.watchFailed(
            message: error.toString(),
          ),
        ),
        (registers) => add(
          CashRegistersEvent.registersUpdated(
            registers: registers,
          ),
        ),
      );
    },
    onError: (Object error) {
      add(CashRegistersEvent.watchFailed(
        message: error.toString(),
      ));
    },
  );
}

  // Get register by ID
  Future<void> _onGetById(
    GetCashRegisterById event,
    Emitter<CashRegistersState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getRegisterById(event.id);

    result.match(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (register) => emit(state.copyWith(
        isLoading: false,
        selectedRegister: register,
      )),
    );
  }

  // Create register
  Future<void> _onCreate(
    CreateCashRegister event,
    Emitter<CashRegistersState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _createRegister(event.register);

    result.match(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (id) => emit(state.copyWith(
        isLoading: false,
        successMessage: 'تم إنشاء صندوق الكاشير بنجاح.',
      )),
    );

    if (result.isRight()) {
      add(CashRegistersEvent.load(
        storeId: event.register.storeId,
        terminalId: event.register.terminalId,
      ));
    }
  }

  // Update register
  Future<void> _onUpdate(
    UpdateCashRegister event,
    Emitter<CashRegistersState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _updateRegister(event.register);

    result.match(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (updated) => emit(state.copyWith(
        isLoading: false,
        successMessage: updated
            ? 'تم تحديث صندوق الكاشير بنجاح.'
            : 'لم يتم العثور على صندوق الكاشير.',
      )),
    );

    if (result.isRight()) {
      add(CashRegistersEvent.load(
        storeId: event.register.storeId,
        terminalId: event.register.terminalId,
      ));
    }
  }

  // Activate / Deactivate
  Future<void> _onSetActive(
    SetCashRegisterActive event,
    Emitter<CashRegistersState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _setRegisterActive(
      id: event.id,
      isActive: event.isActive,
    );

    result.match(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (updated) => emit(state.copyWith(
        isLoading: false,
        successMessage: updated
            ? 'تم تحديث حالة الصندوق بنجاح.'
            : 'لم يتم العثور على الصندوق.',
      )),
    );

    if (result.isRight()) {
      add(const CashRegistersEvent.load());
    }
  }

  // Set default
  Future<void> _onSetDefault(
    SetDefaultCashRegister event,
    Emitter<CashRegistersState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _setDefaultRegister(
      terminalId: event.terminalId,
      registerId: event.registerId,
    );

    result.match(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (updated) => emit(state.copyWith(
        isLoading: false,
        successMessage: updated
            ? 'تم تعيين الصندوق الافتراضي بنجاح.'
            : 'تعذر تعيين الصندوق الافتراضي.',
      )),
    );

    if (result.isRight()) {
      add(CashRegistersEvent.load(
        terminalId: event.terminalId,
      ));
    }
  }

  // Delete register
  Future<void> _onDelete(
    DeleteCashRegister event,
    Emitter<CashRegistersState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _deleteRegister(event.id);

    result.match(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (deleted) => emit(state.copyWith(
        isLoading: false,
        successMessage: deleted
            ? 'تم حذف صندوق الكاشير بنجاح.'
            : 'لم يتم العثور على الصندوق.',
        selectedRegister: null,
      )),
    );

    if (result.isRight()) {
      add(const CashRegistersEvent.load());
    }
  }

  // Stop watching
  Future<void> _onStopWatching(
    StopWatchingCashRegisters event,
    Emitter<CashRegistersState> emit,
  ) async {
    await _registersSubscription?.cancel();
    _registersSubscription = null;

    emit(state.copyWith(isLoading: false));
  }

  // Stream state helper
  void emitFromStream(List<CashRegister> registers) {
    // This method is intentionally not used.
  }

  @override
  Future<void> close() async {
    await _registersSubscription?.cancel();
    return super.close();
  }
}
