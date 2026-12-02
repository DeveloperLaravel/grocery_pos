
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/pos_terminal.dart';
import '../../domain/repositories/pos_terminal_repository.dart';
import 'pos_terminals_event.dart';
import 'pos_terminals_state.dart';

@injectable
class PosTerminalsBloc
    extends Bloc<PosTerminalsEvent, PosTerminalsState> {
  final PosTerminalsRepository _repository;

  StreamSubscription? _subscription;

  PosTerminalsBloc(this._repository)
      : super(PosTerminalsState.initial()) {
    on<PosTerminalsEvent>(_onEvent);
  }

  // =====================================================
  // Event Handler
  // =====================================================

  Future<void> _onEvent(
    PosTerminalsEvent event,
    Emitter<PosTerminalsState> emit,
  ) async {
    await event.when(

      load: (storeId, activeOnly) =>
          _loadTerminals(storeId, activeOnly, emit),

      watch: (storeId, activeOnly) =>
          _watchTerminals(storeId, activeOnly, emit),

      stopWatching: () => _stopWatching(emit),

      getById: (id) => _getTerminalById(id, emit),

      getByCode: (code) => _getTerminalByCode(code, emit),

      getByDeviceId: (deviceId) =>
          _getTerminalByDeviceId(deviceId, emit),

      watchData: (terminals) {
        emit(state.copyWith(
          terminals: terminals,
          isLoading: false,
          isWatching: true,
          errorMessage: null,
        ));
      },

      watchError: (message) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: message,
        ));
      },

      create: (
        storeId,
        terminalCode,
        name,
        deviceId,
        description,
        deviceName,
        operatingSystem,
        appVersion,
        isActive,
        isDefault,
        createdBy,
        notes,
      ) =>
          _createTerminal(
        storeId: storeId,
        terminalCode: terminalCode,
        name: name,
        deviceId: deviceId,
        description: description,
        deviceName: deviceName,
        operatingSystem: operatingSystem,
        appVersion: appVersion,
        isActive: isActive,
        isDefault: isDefault,
        createdBy: createdBy,
        notes: notes,
        emit: emit,
      ),

      update: (terminal) =>
          _updateTerminal(terminal, emit),

      setActive: (id, isActive) =>
          _setTerminalActive(id, isActive, emit),

      setDefault: (storeId, terminalId) =>
          _setDefaultTerminal(storeId, terminalId, emit),

      delete: (id) => _deleteTerminal(id, emit),

      clearMessages: () {
        emit(state.copyWith(
          errorMessage: null,
          successMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Load All Terminals
  // =====================================================

  Future<void> _loadTerminals(
    int? storeId,
    bool activeOnly,
    Emitter<PosTerminalsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
      storeId: storeId,
      activeOnly: activeOnly,
    ));

    final result = await _repository.getAllTerminals(
      storeId: storeId,
      activeOnly: activeOnly,
    );

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (terminals) {
        emit(state.copyWith(
          isLoading: false,
          terminals: terminals,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Watch All Terminals
  // =====================================================

 
Future<void> _watchTerminals(
  int? storeId,
  bool activeOnly,
  Emitter<PosTerminalsState> emit,
) async {
  await _subscription?.cancel();

  emit(state.copyWith(
    isWatching: true,
    isLoading: true,
    storeId: storeId,
    activeOnly: activeOnly,
    errorMessage: null,
  ));

  _subscription = _repository
      .watchAllTerminals(
        storeId: storeId,
        activeOnly: activeOnly,
      )
      .listen(
    (result) {
      result.fold(
        (error) {
          add(PosTerminalsEvent.watchError(
            message: error.toString(),
          ));
        },
        (terminals) {
          add(PosTerminalsEvent.watchData(
            terminals: terminals,
          ));
        },
      );
    },
    onError: (Object error) {
      add(PosTerminalsEvent.watchError(
        message: error.toString(),
      ));
    },
  );
}


  // =====================================================
  // Stop Watching
  // =====================================================

  Future<void> _stopWatching(
    Emitter<PosTerminalsState> emit,
  ) async {
    await _subscription?.cancel();
    _subscription = null;

    emit(state.copyWith(
      isWatching: false,
    ));
  }

  // =====================================================
  // Get Terminal By ID
  // =====================================================

  Future<void> _getTerminalById(
    int id,
    Emitter<PosTerminalsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _repository.getTerminalById(id);

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (terminal) {
        emit(state.copyWith(
          isLoading: false,
          selectedTerminal: terminal,
        ));
      },
    );
  }

  // =====================================================
  // Get Terminal By Code
  // =====================================================

  Future<void> _getTerminalByCode(
    String code,
    Emitter<PosTerminalsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _repository.getTerminalByCode(code);

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (terminal) {
        emit(state.copyWith(
          isLoading: false,
          selectedTerminal: terminal,
        ));
      },
    );
  }

  // =====================================================
  // Get Terminal By Device ID
  // =====================================================

  Future<void> _getTerminalByDeviceId(
    String deviceId,
    Emitter<PosTerminalsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result =
        await _repository.getTerminalByDeviceId(deviceId);

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (terminal) {
        emit(state.copyWith(
          isLoading: false,
          selectedTerminal: terminal,
        ));
      },
    );
  }

  // =====================================================
  // Create Terminal
  // =====================================================

  Future<void> _createTerminal({
    required int storeId,
    required String terminalCode,
    required String name,
    String? deviceId,
    String? description,
    String? deviceName,
    String? operatingSystem,
    String? appVersion,
    required bool isActive,
    required bool isDefault,
    int? createdBy,
    String? notes,
    required Emitter<PosTerminalsState> emit,
  }) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _repository.createTerminal(
      storeId: storeId,
      terminalCode: terminalCode,
      name: name,
      deviceId: deviceId,
      description: description,
      deviceName: deviceName,
      operatingSystem: operatingSystem,
      appVersion: appVersion,
      isActive: isActive,
      isDefault: isDefault,
      createdBy: createdBy,
      notes: notes,
    );

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error.toString(),
        ));
      },
      (id) async {
        emit(state.copyWith(
          isSaving: false,
          successMessage: 'تم إنشاء نقطة البيع بنجاح',
        ));

        add(PosTerminalsEvent.load(
          storeId: state.storeId ?? storeId,
          activeOnly: state.activeOnly,
        ));
      },
    );
  }

  // =====================================================
  // Update Terminal
  // =====================================================

  Future<void> _updateTerminal(
    PosTerminal terminal,
    Emitter<PosTerminalsState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _repository.updateTerminal(terminal);

    result.fold(
      (error) {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error.toString(),
        ));
      },
      (success) {
        if (!success) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'لم يتم العثور على نقطة البيع لتحديثها',
          ));
          return;
        }

        emit(state.copyWith(
          isSaving: false,
          selectedTerminal: terminal,
          successMessage: 'تم تحديث نقطة البيع بنجاح',
        ));

        add(PosTerminalsEvent.load(
          storeId: state.storeId,
          activeOnly: state.activeOnly,
        ));
      },
    );
  }

  // =====================================================
  // Set Terminal Active
  // =====================================================

  Future<void> _setTerminalActive(
    int id,
    bool isActive,
    Emitter<PosTerminalsState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _repository.setTerminalActive(
      id: id,
      isActive: isActive,
    );

    result.fold(
      (error) {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error.toString(),
        ));
      },
      (count) {
        if (count == 0) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'لم يتم العثور على نقطة البيع',
          ));
          return;
        }

        emit(state.copyWith(
          isSaving: false,
          successMessage: isActive
              ? 'تم تفعيل نقطة البيع'
              : 'تم إيقاف نقطة البيع',
        ));

        add(PosTerminalsEvent.load(
          storeId: state.storeId,
          activeOnly: state.activeOnly,
        ));
      },
    );
  }

  // =====================================================
  // Set Default Terminal
  // =====================================================

  Future<void> _setDefaultTerminal(
    int storeId,
    int terminalId,
    Emitter<PosTerminalsState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _repository.setDefaultTerminal(
      storeId: storeId,
      terminalId: terminalId,
    );

    result.fold(
      (error) {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error.toString(),
        ));
      },
      (count) {
        if (count == 0) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'تعذر تعيين نقطة البيع الافتراضية',
          ));
          return;
        }

        emit(state.copyWith(
          isSaving: false,
          successMessage: 'تم تعيين نقطة البيع الافتراضية بنجاح',
        ));

        add(PosTerminalsEvent.load(
          storeId: storeId,
          activeOnly: state.activeOnly,
        ));
      },
    );
  }

  // =====================================================
  // Delete Terminal
  // =====================================================

  Future<void> _deleteTerminal(
    int id,
    Emitter<PosTerminalsState> emit,
  ) async {
    emit(state.copyWith(
      isDeleting: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _repository.deleteTerminal(id);

    result.fold(
      (error) {
        emit(state.copyWith(
          isDeleting: false,
          errorMessage: error.toString(),
        ));
      },
      (count) {
        if (count == 0) {
          emit(state.copyWith(
            isDeleting: false,
            errorMessage: 'لم يتم العثور على نقطة البيع لحذفها',
          ));
          return;
        }

        emit(state.copyWith(
          isDeleting: false,
          selectedTerminal:
              state.selectedTerminal?.id == id
                  ? null
                  : state.selectedTerminal,
          successMessage: 'تم حذف نقطة البيع بنجاح',
        ));

        add(PosTerminalsEvent.load(
          storeId: state.storeId,
          activeOnly: state.activeOnly,
        ));
      },
    );
  }

  // =====================================================
  // Close
  // =====================================================

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    _subscription = null;
    return super.close();
  }
}
