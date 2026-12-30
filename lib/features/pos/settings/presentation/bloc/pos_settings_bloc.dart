import '../../domain/usecases/prepare_pos_settings.dart';
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/pos_settings.dart';
import '../../domain/usecases/delete_pos_settings.dart';
import '../../domain/usecases/get_pos_settings.dart';
import '../../domain/usecases/save_pos_settings.dart';
import '../../domain/usecases/update_pos_settings.dart';
import '../../domain/usecases/watch_pos_settings.dart' as watch_pos_settings;
import 'pos_settings_event.dart';
import 'pos_settings_state.dart';

@injectable
class PosSettingsBloc extends Bloc<PosSettingsEvent, PosSettingsState> {
  final GetPosSettings getPosSettings;
  final watch_pos_settings.WatchPosSettings watchPosSettings;
  final SavePosSettings savePosSettings;
  final UpdatePosSettings updatePosSettings;
  final DeletePosSettings deletePosSettings;

  StreamSubscription<PosSetting?>? _subscription;

  PosSettingsBloc({
    required this.getPosSettings,
    required this.watchPosSettings,
    required this.savePosSettings,
    required this.updatePosSettings,
    required this.deletePosSettings,
  }) : super(const PosSettingsState()) {
    // Load
    on<LoadPosSettings>(_onLoad);

    // Watch
    on<WatchPosSettings>(_onWatch);

    // Stream updates
    on<PosSettingsStreamUpdated>(_onStreamUpdated);

    // Stream errors
    on<PosSettingsWatchFailed>(_onWatchFailed);

    // Save
    on<SavePosSettingsRequested>(_onSave);

    // Update
    on<UpdatePosSettingsRequested>(_onUpdate);

    // Delete
    on<DeletePosSettingsRequested>(_onDelete);

    // Stop watching
    on<StopWatchingPosSettings>(_onStopWatching);

    // Clear messages
    on<ClearPosSettingsMessages>(_onClearMessages);
  }

  // ============================================================
  // Load Settings
  // ============================================================

  void submit({
    required PosSetting draft,
    required int terminalId,
    required int storeId,
    required String discount,
    required String currency,
    required String symbol,
  }) {
    if (state.isSaving ||
        state.isUpdating ||
        state.isLoading ||
        !state.isWatching ||
        state.terminalId != terminalId) {
      return;
    }
    final value = PreparePosSettings.fromForm(
      draft: draft,
      saved: state.settings,
      terminalId: terminalId,
      storeId: storeId,
      discount: discount,
      currency: currency,
      symbol: symbol,
    );
    add(
      state.settings == null
          ? PosSettingsEvent.save(settings: value)
          : PosSettingsEvent.update(settings: value),
    );
  }

  Future<void> _onLoad(
    LoadPosSettings event,
    Emitter<PosSettingsState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        terminalId: event.terminalId,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      final settings = await getPosSettings(event.terminalId);

      emit(
        state.copyWith(
          settings: settings,
          terminalId: event.terminalId,
          isLoading: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: _errorMessage(e)));
    }
  }

  // ============================================================
  // Watch Settings
  // ============================================================

  Future<void> _onWatch(
    WatchPosSettings event,
    Emitter<PosSettingsState> emit,
  ) async {
    await _subscription?.cancel();
    _subscription = null;

    emit(
      state.copyWith(
        isLoading: true,
        isWatching: true,
        terminalId: event.terminalId,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      final stream = watchPosSettings(event.terminalId);

      _subscription = stream.listen(
        (settings) {
          if (!isClosed) {
            add(PosSettingsEvent.streamUpdated(settings: settings));
          }
        },
        onError: (Object error, StackTrace stackTrace) {
          if (!isClosed) {
            add(PosSettingsEvent.watchFailed(message: _errorMessage(error)));
          }
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          isWatching: false,
          errorMessage: _errorMessage(e),
        ),
      );
    }
  }

  // ============================================================
  // Stream Updated
  // ============================================================

  void _onStreamUpdated(
    PosSettingsStreamUpdated event,
    Emitter<PosSettingsState> emit,
  ) {
    emit(
      state.copyWith(
        settings: event.settings,
        isLoading: false,
        isWatching: true,
        errorMessage: null,
      ),
    );
  }

  // ============================================================
  // Watch Failed
  // ============================================================

  void _onWatchFailed(
    PosSettingsWatchFailed event,
    Emitter<PosSettingsState> emit,
  ) {
    emit(
      state.copyWith(
        isLoading: false,
        isWatching: false,
        errorMessage: event.message,
      ),
    );
  }

  // ============================================================
  // Save Settings
  // ============================================================

  Future<void> _onSave(
    SavePosSettingsRequested event,
    Emitter<PosSettingsState> emit,
  ) async {
    if (state.isSaving || state.isUpdating || state.isLoading) {
      return;
    }
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    try {
      await savePosSettings(event.settings);

      final settings = await getPosSettings(event.settings.terminalId);

      emit(
        state.copyWith(
          settings: settings,
          terminalId: event.settings.terminalId,
          isSaving: false,
          errorMessage: null,
          successMessage: 'تم حفظ إعدادات نقطة البيع بنجاح.',
        ),
      );
    } catch (e) {
      emit(state.copyWith(isSaving: false, errorMessage: _errorMessage(e)));
    }
  }

  // ============================================================
  // Update Settings
  // ============================================================

  Future<void> _onUpdate(
    UpdatePosSettingsRequested event,
    Emitter<PosSettingsState> emit,
  ) async {
    if (state.isSaving || state.isUpdating || state.isLoading) {
      return;
    }
    emit(
      state.copyWith(
        isUpdating: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      final result = await updatePosSettings(event.settings);

      if (result == 0) {
        throw StateError(
          'لم يتم العثور على إعدادات نقطة البيع المطلوب تحديثها.',
        );
      }

      final settings = await getPosSettings(event.settings.terminalId);

      emit(
        state.copyWith(
          settings: settings,
          terminalId: event.settings.terminalId,
          isUpdating: false,
          errorMessage: null,
          successMessage: 'تم تحديث إعدادات نقطة البيع بنجاح.',
        ),
      );
    } catch (e) {
      emit(state.copyWith(isUpdating: false, errorMessage: _errorMessage(e)));
    }
  }

  // ============================================================
  // Delete Settings
  // ============================================================

  Future<void> _onDelete(
    DeletePosSettingsRequested event,
    Emitter<PosSettingsState> emit,
  ) async {
    emit(
      state.copyWith(
        isDeleting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      final result = await deletePosSettings(event.terminalId);

      if (result == 0) {
        throw StateError('لا توجد إعدادات مسجلة لهذا الجهاز.');
      }

      emit(
        state.copyWith(
          settings: null,
          terminalId: event.terminalId,
          isDeleting: false,
          errorMessage: null,
          successMessage: 'تم حذف إعدادات نقطة البيع بنجاح.',
        ),
      );
    } catch (e) {
      emit(state.copyWith(isDeleting: false, errorMessage: _errorMessage(e)));
    }
  }

  // ============================================================
  // Stop Watching
  // ============================================================

  Future<void> _onStopWatching(
    StopWatchingPosSettings event,
    Emitter<PosSettingsState> emit,
  ) async {
    await _subscription?.cancel();
    _subscription = null;

    emit(state.copyWith(isWatching: false, isLoading: false));
  }

  // ============================================================
  // Clear Messages
  // ============================================================

  void _onClearMessages(
    ClearPosSettingsMessages event,
    Emitter<PosSettingsState> emit,
  ) {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }

  // ============================================================
  // Error Handler
  // ============================================================

  String _errorMessage(Object error) {
    final message = error.toString();

    if (message.startsWith('Bad state: ')) {
      return message.replaceFirst('Bad state: ', '');
    }

    if (message.startsWith('Invalid argument(s): ')) {
      return message.replaceFirst('Invalid argument(s): ', '');
    }

    return message;
  }

  // ============================================================
  // Close
  // ============================================================

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    _subscription = null;

    return super.close();
  }
}
