import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:grocery_pos/core/error/failure.dart';
import 'package:grocery_pos/features/backup/data/mappers/drive_backup_mapper.dart';
import 'package:grocery_pos/features/backup/data/models/backup_manifest.dart';
import 'package:grocery_pos/features/backup/data/models/drive_backup_model.dart';
import 'package:grocery_pos/features/backup/domain/entities/backup_file.dart';
import 'package:grocery_pos/features/backup/domain/repositories/backup_repository.dart';
import 'package:grocery_pos/features/backup/domain/usecases/backup_usecases.dart';
import 'package:grocery_pos/features/backup/presentation/bloc/backup_bloc.dart';
import 'package:grocery_pos/features/backup/presentation/bloc/backup_event.dart';
import 'package:grocery_pos/features/backup/presentation/bloc/backup_state.dart';
import 'package:grocery_pos/features/backup/presentation/bloc/restore_session.dart';

class _Repo implements BackupRepository {
  final file = const BackupFile(id: '1', name: 'example.zip');
  int uploads = 0, deletes = 0;
  bool connected = true;
  Failure? restoreFailure;
  final pending = Completer<void>();
  TaskEither<Failure, T> ok<T>(T value) => TaskEither<Failure, T>.right(value);
  bool waitForBrowser = false;
  @override
  TaskEither<Failure, Unit> connect({
    void Function(void Function()? cancel)? onWaiting,
  }) {
    if (waitForBrowser) {
      return TaskEither<Failure, Unit>(() async {
        final stopped = Completer<void>();
        onWaiting?.call(() => stopped.complete());
        await stopped.future;
        onWaiting?.call(null);
        return left(const UnknownFailure(message: 'cancelled'));
      });
    }
    connected = true;
    return ok(unit);
  }

  @override
  TaskEither<Failure, Unit> disconnect() {
    connected = false;
    return ok(unit);
  }

  @override
  TaskEither<Failure, bool> isConnected() => ok(connected);
  @override
  TaskEither<Failure, List<BackupFile>> getBackups() => ok([file]);
  @override
  TaskEither<Failure, BackupFile> createBackup() =>
      TaskEither<Failure, BackupFile>(() async {
        uploads++;
        await pending.future;
        return Right(file);
      });
  @override
  TaskEither<Failure, Unit> deleteBackup(String id) {
    deletes++;
    return ok(unit);
  }

  @override
  TaskEither<Failure, Unit> restoreBackup(String id) {
    final error = restoreFailure;
    return error == null ? ok(unit) : TaskEither<Failure, Unit>.left(error);
  }
}

void main() {
  test('Drive metadata maps to an immutable domain object', () {
    final file = const DriveBackupModel(id: 'abc', size: '150').toDomain();
    expect(file.sizeBytes, 150);
    expect(file.id, 'abc');
    expect(file.name, isNotEmpty);
    expect(
      const DriveBackupModel(id: 'b', size: '-1').toDomain().sizeBytes,
      isNull,
    );
  });
  test('Format 1 header, filename, schema and byte count are checked', () {
    const m = BackupManifest(
      schemaVersion: 14,
      filename: 'store.sqlite',
      bytes: 100,
    );
    final decoded = BackupManifest.decode(
      m.encode(appVersion: '1', platform: 'windows', time: DateTime.utc(2026)),
    );
    final header = Uint8List(100)
      ..setAll(0, ascii.encode('SQLite format 3\x00'));
    ByteData.sublistView(header).setUint32(60, 14);
    void check({int max = 14, String name = 'store.sqlite'}) =>
        decoded.validate(header, expectedFile: name, maxVersion: max);
    check();
    expect(() => check(max: 13), throwsFormatException);
    expect(() => check(name: 'other.sqlite'), throwsFormatException);
    expect(
      () => decoded.validate(
        header.sublist(1),
        expectedFile: 'store.sqlite',
        maxVersion: 14,
      ),
      throwsFormatException,
    );
    header[0] = 0;
    expect(() => check(), throwsFormatException);
  });
  group('BackupBloc', () {
    late _Repo repo;
    late BackupBloc bloc;
    late RestoreSession session;
    Future<BackupState> dispatch(BackupEvent event) {
      final next = bloc.stream
          .firstWhere((s) => !s.loading)
          .timeout(const Duration(seconds: 3));
      bloc.add(event);
      return next;
    }

    setUp(() async {
      repo = _Repo();
      session = RestoreSession();
      bloc = BackupBloc(
        ConnectGoogleDrive(repo),
        DisconnectGoogleDrive(repo),
        IsGoogleDriveConnected(repo),
        GetBackups(repo),
        CreateBackup(repo),
        RestoreBackup(repo),
        DeleteBackup(repo),
        session,
      );
      final start = await dispatch(const BackupEvent.started());
      expect(start.connected, isTrue);
      expect(start.backups.single.id, '1');
    });
    tearDown(() async {
      if (!repo.pending.isCompleted) repo.pending.complete();
      await bloc.close();
      session.dispose();
    });
    test('Stop waiting unlocks retry', () async {
      await dispatch(const BackupEvent.disconnectRequested());
      repo.waitForBrowser = true;
      final done = dispatch(const BackupEvent.connectRequested());
      await Future<void>.delayed(Duration.zero);
      bloc.cancelWaiting.value!();
      expect((await done).connected, isFalse);
      expect(bloc.cancelWaiting.value, isNull);
      repo.waitForBrowser = false;
      expect(
        (await dispatch(const BackupEvent.connectRequested())).connected,
        isTrue,
      );
    });
    test('Disconnect clears entries', () async {
      final state = await dispatch(const BackupEvent.disconnectRequested());
      expect(state.connected, isFalse);
      expect(state.backups, isEmpty);
    });
    test('Ignore concurrent uploads and deletion', () async {
      final done = dispatch(const BackupEvent.createRequested());
      bloc.add(const BackupEvent.createRequested());
      bloc.add(const BackupEvent.deleteRequested('1'));
      await Future<void>.delayed(Duration.zero);
      repo.pending.complete();
      await done;
      expect(repo.uploads, 1);
      expect(repo.deletes, 0);
    });
    test('Restoration requires restart', () async {
      final state = await dispatch(const BackupEvent.restoreRequested('1'));
      expect(state.restartRequired, isTrue);
      expect(session.notice, isNotNull);
    });
    test('Failure before closing keeps current database available', () async {
      repo.restoreFailure = const UnknownFailure(message: 'bad archive');
      final state = await dispatch(const BackupEvent.restoreRequested('1'));
      expect(state.error, 'bad archive');
      expect(session.locked, isFalse);
    });
    test('Failure after closing requires restart', () async {
      repo.restoreFailure = const UnknownFailure(
        message: 'restart',
        code: restartAfterRestore,
      );
      final state = await dispatch(const BackupEvent.restoreRequested('1'));
      expect(state.restartRequired, isTrue);
      expect(session.notice, 'restart');
    });
  });
}
