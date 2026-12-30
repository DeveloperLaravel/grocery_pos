import 'package:flutter/foundation.dart'
    show ValueNotifier, ValueListenable, VoidCallback;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../../domain/repositories/backup_repository.dart';
import '../../domain/usecases/backup_usecases.dart';
import 'backup_event.dart';
import 'backup_state.dart';
import 'restore_session.dart';

@injectable
class BackupBloc extends Bloc<BackupEvent, BackupState> {
  final _cancel = ValueNotifier<VoidCallback?>(null);
  ValueListenable<VoidCallback?> get cancelWaiting => _cancel;
  bool _closing = false;
  @override
  Future<void> close() async {
    _closing = true;
    _cancel.value?.call();
    await super.close();
    _cancel.dispose();
  }

  final ConnectGoogleDrive connect;
  final DisconnectGoogleDrive disconnect;
  final IsGoogleDriveConnected isConnected;
  final GetBackups getBackups;
  final CreateBackup createBackup;
  final RestoreBackup restoreBackup;
  final DeleteBackup deleteBackup;
  final RestoreSession session;
  BackupBloc(
    this.connect,
    this.disconnect,
    this.isConnected,
    this.getBackups,
    this.createBackup,
    this.restoreBackup,
    this.deleteBackup,
    this.session,
  ) : super(const BackupState()) {
    on<BackupEvent>(_handle);
  }
  Future<T> _value<T>(TaskEither<Failure, T> task) async =>
      (await task.run()).match<T>((error) => throw error, (value) => value);
  Future<void> _handle(BackupEvent event, Emitter<BackupState> emit) async {
    if (state.loading || state.restartRequired || session.locked) return;
    if (!state.connected &&
        event is! BackupStarted &&
        event is! BackupConnectRequested) {
      return;
    }
    final restoring = event is BackupRestoreRequested;
    if (restoring) session.start();
    emit(state.copyWith(loading: true, error: null, message: null));
    String? notice;
    String? success;
    var connected = state.connected;
    try {
      switch (event) {
        case BackupStarted():
          connected = await _value(isConnected());
          break;
        case BackupConnectRequested():
          await _value(
            connect(
              onWaiting: (cancel) {
                if (_closing) {
                  cancel?.call();
                  return;
                }
                _cancel.value = cancel;
              },
            ),
          );
          connected = true;
          success = 'تم ربط Google Drive.';
          break;
        case BackupDisconnectRequested():
          await _value(disconnect());
          connected = false;
          success = 'تم فصل Google Drive.';
          break;
        case BackupRefreshRequested():
          break;
        case BackupCreateRequested():
          await _value(createBackup());
          success = 'تم رفع النسخة الاحتياطية.';
          break;
        case BackupDeleteRequested(:final id):
          await _value(deleteBackup(id));
          success = 'تم حذف النسخة.';
          break;
        case BackupRestoreRequested(:final id):
          await _value(restoreBackup(id));
          notice = 'تمت الاستعادة. أغلق التطبيق بالكامل ثم افتحه من جديد.';
          if (!emit.isDone) {
            emit(BackupState(restartRequired: true, message: notice));
          }
          return;
      }
      if (emit.isDone) return;
      if (!connected) {
        emit(BackupState(message: success));
        return;
      }
      final items = await _value(getBackups());
      if (!emit.isDone) {
        emit(BackupState(connected: true, backups: items, message: success));
      }
    } catch (e) {
      final error = e is Failure
          ? e.message
          : 'تعذّر إتمام العملية. حاول مجددًا.';
      if (e is Failure && e.code == restartAfterRestore) notice = error;
      if (!emit.isDone) {
        emit(
          state.copyWith(
            loading: false,
            connected: connected,
            restartRequired: notice != null,
            error: success == null ? error : '$success $error',
            backups: success == null ? state.backups : const [],
          ),
        );
      }
    } finally {
      if (restoring) session.finish(notice);
    }
  }
}
