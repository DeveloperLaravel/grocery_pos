import 'package:fpdart/fpdart.dart' show Either;

import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/pos_terminal.dart';
import '../../domain/usecases/create_terminal.dart';
import '../../domain/usecases/delete_terminal.dart';
import '../../domain/usecases/get_all_terminals.dart';
import '../../domain/usecases/get_terminal_by_code.dart';
import '../../domain/usecases/get_terminal_by_device_id.dart';
import '../../domain/usecases/get_terminal_by_id.dart';
import '../../domain/usecases/set_default_terminal.dart';
import '../../domain/usecases/set_terminal_active.dart';
import '../../domain/usecases/update_terminal.dart';
import '../../domain/usecases/watch_all_terminals.dart';

import 'pos_terminals_event.dart';
import 'pos_terminals_state.dart';

@injectable
class PosTerminalsBloc extends Bloc<PosTerminalsEvent, PosTerminalsState> {
  final CreateTerminal createTerminal;
  final DeleteTerminal deleteTerminal;
  final GetAllTerminals getAllTerminals;
  final GetTerminalByCode getTerminalByCode;
  final GetTerminalByDeviceId getTerminalByDeviceId;
  final GetTerminalById getTerminalById;
  final SetDefaultTerminal setDefaultTerminal;
  final SetTerminalActive setTerminalActive;
  final UpdateTerminal updateTerminal;
  final WatchAllTerminals watchAllTerminals;

  List<PosTerminal> visible(PosTerminalsState state) {
    final query = state.query.trim().toLowerCase();
    return state.terminals
        .where(
          (item) =>
              (state.activeFilter == null ||
                  item.isActive == state.activeFilter) &&
              (query.isEmpty ||
                  [
                    item.name,
                    item.terminalCode,
                    item.deviceName,
                    item.deviceId,
                  ].any((v) => v?.toLowerCase().contains(query) ?? false)),
        )
        .toList(growable: false);
  }

  int _generation = 0;
  StreamSubscription? _subscription;

  PosTerminalsBloc({
    required this.createTerminal,
    required this.deleteTerminal,
    required this.getAllTerminals,
    required this.getTerminalByCode,
    required this.getTerminalByDeviceId,
    required this.getTerminalById,
    required this.setDefaultTerminal,
    required this.setTerminalActive,
    required this.updateTerminal,
    required this.watchAllTerminals,
  }) : super(PosTerminalsState.initial()) {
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
      filter: (query, active) {
        emit(state.copyWith(query: query, activeFilter: active));
      },
      load: (storeId, activeOnly) => _loadTerminals(storeId, activeOnly, emit),
      watch: (storeId, activeOnly) =>
          _watchTerminals(storeId, activeOnly, emit),
      stopWatching: () => _stopWatching(emit),
      getById: (id) => _lookup(() => getTerminalById(id), emit),
      getByCode: (code) => _lookup(() => getTerminalByCode(code), emit),
      getByDeviceId: (deviceId) =>
          _lookup(() => getTerminalByDeviceId(deviceId), emit),
      watchData: (terminals) {
        emit(
          state.copyWith(
            terminals: terminals,
            isLoading: false,
            isWatching: true,
            errorMessage: null,
          ),
        );
      },
      watchError: (message) {
        emit(state.copyWith(isLoading: false, errorMessage: message));
      },
      create:
          (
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
          ) => _createTerminal(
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
      update: (terminal) => _updateTerminal(terminal, emit),
      setActive: (id, isActive) => _setTerminalActive(id, isActive, emit),
      setDefault: (storeId, terminalId) =>
          _setDefaultTerminal(storeId, terminalId, emit),
      delete: (id) => _deleteTerminal(id, emit),
      clearMessages: () {
        emit(state.copyWith(errorMessage: null, successMessage: null));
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
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
        successMessage: null,
        storeId: storeId,
        activeOnly: activeOnly,
      ),
    );

    final result = await getAllTerminals(
      storeId: storeId,
      activeOnly: activeOnly,
    );

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error.toString()));
      },
      (terminals) {
        emit(
          state.copyWith(
            isLoading: false,
            terminals: terminals,
            errorMessage: null,
          ),
        );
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
    final generation = ++_generation;
    await _subscription?.cancel();
    if (generation != _generation || isClosed) return;

    emit(
      state.copyWith(
        isWatching: true,
        isLoading: true,
        storeId: storeId,
        activeOnly: activeOnly,
        errorMessage: null,
      ),
    );

    _subscription = watchAllTerminals(storeId: storeId, activeOnly: activeOnly)
        .listen(
          (result) {
            if (isClosed || generation != _generation) return;
            result.fold(
              (error) {
                add(PosTerminalsEvent.watchError(message: error.toString()));
              },
              (terminals) {
                add(PosTerminalsEvent.watchData(terminals: terminals));
              },
            );
          },
          onError: (Object error) {
            if (isClosed || generation != _generation) return;
            add(PosTerminalsEvent.watchError(message: error.toString()));
          },
        );
  }

  // =====================================================
  // Stop Watching
  // =====================================================

  Future<void> _stopWatching(Emitter<PosTerminalsState> emit) async {
    ++_generation;
    await _subscription?.cancel();
    _subscription = null;

    emit(state.copyWith(isWatching: false));
  }

  // =====================================================
  // A late response must not replace a newer selection.
  int _lookupRevision = 0;
  Future<void> _lookup(
    Future<Either<Exception, PosTerminal?>> Function() fetch,
    Emitter<PosTerminalsState> emit,
  ) async {
    final revision = ++_lookupRevision;
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = await fetch();
    if (revision != _lookupRevision || emit.isDone) return;
    result.fold(
      (error) => emit(
        state.copyWith(isLoading: false, errorMessage: error.toString()),
      ),
      (terminal) =>
          emit(state.copyWith(isLoading: false, selectedTerminal: terminal)),
    );
  }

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
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await createTerminal(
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
        emit(state.copyWith(isSaving: false, errorMessage: error.toString()));
      },
      (id) async {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم إنشاء نقطة البيع بنجاح',
          ),
        );

        add(
          PosTerminalsEvent.load(
            storeId: state.storeId ?? storeId,
            activeOnly: state.activeOnly,
          ),
        );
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
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await updateTerminal(terminal);

    result.fold(
      (error) {
        emit(state.copyWith(isSaving: false, errorMessage: error.toString()));
      },
      (success) {
        if (!success) {
          emit(
            state.copyWith(
              isSaving: false,
              errorMessage: 'لم يتم العثور على نقطة البيع لتحديثها',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isSaving: false,
            selectedTerminal: terminal,
            successMessage: 'تم تحديث نقطة البيع بنجاح',
          ),
        );

        add(
          PosTerminalsEvent.load(
            storeId: state.storeId,
            activeOnly: state.activeOnly,
          ),
        );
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
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await setTerminalActive(id: id, isActive: isActive);

    result.fold(
      (error) {
        emit(state.copyWith(isSaving: false, errorMessage: error.toString()));
      },
      (count) {
        if (count == 0) {
          emit(
            state.copyWith(
              isSaving: false,
              errorMessage: 'لم يتم العثور على نقطة البيع',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isSaving: false,
            successMessage: isActive
                ? 'تم تفعيل نقطة البيع'
                : 'تم إيقاف نقطة البيع',
          ),
        );

        add(
          PosTerminalsEvent.load(
            storeId: state.storeId,
            activeOnly: state.activeOnly,
          ),
        );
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
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await setDefaultTerminal(
      storeId: storeId,
      terminalId: terminalId,
    );

    result.fold(
      (error) {
        emit(state.copyWith(isSaving: false, errorMessage: error.toString()));
      },
      (count) {
        if (count == 0) {
          emit(
            state.copyWith(
              isSaving: false,
              errorMessage: 'تعذر تعيين نقطة البيع الافتراضية',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم تعيين نقطة البيع الافتراضية بنجاح',
          ),
        );

        add(
          PosTerminalsEvent.load(
            storeId: storeId,
            activeOnly: state.activeOnly,
          ),
        );
      },
    );
  }

  // =====================================================
  // Delete Terminal
  // =====================================================

  Future<void> _deleteTerminal(int id, Emitter<PosTerminalsState> emit) async {
    emit(
      state.copyWith(
        isDeleting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await deleteTerminal(id);

    result.fold(
      (error) {
        emit(state.copyWith(isDeleting: false, errorMessage: error.toString()));
      },
      (count) {
        if (count == 0) {
          emit(
            state.copyWith(
              isDeleting: false,
              errorMessage: 'لم يتم العثور على نقطة البيع لحذفها',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isDeleting: false,
            selectedTerminal: state.selectedTerminal?.id == id
                ? null
                : state.selectedTerminal,
            successMessage: 'تم حذف نقطة البيع بنجاح',
          ),
        );

        add(
          PosTerminalsEvent.load(
            storeId: state.storeId,
            activeOnly: state.activeOnly,
          ),
        );
      },
    );
  }

  // =====================================================
  // Close
  // =====================================================

  @override
  Future<void> close() async {
    ++_generation;
    await _subscription?.cancel();
    _subscription = null;
    return super.close();
  }
}
