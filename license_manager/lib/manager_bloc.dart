import 'dart:io';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'core/security/vault.dart';
import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'issuer.dart';
import 'history.dart';
import 'features/backup/ledger_backup.dart';
import 'features/devices/devices.dart';

part 'manager_bloc.freezed.dart';

enum ActionType {
  load,
  generate,
  importSeed,
  exportConfig,
  issue,
  backup,
  restore,
  saveCopy,
  importDocument,
}

typedef Job = ({
  ActionType type,
  List<String> fields,
  List<String> trustFiles,
  String? source,
  String? target,
});

@freezed
abstract class ManagerState with _$ManagerState {
  const factory ManagerState({
    required bool busy,
    required String message,
    required List<String> docs,
  }) = _ManagerState;
}

@injectable
class ManagerBloc extends Bloc<Job, ManagerState> {
  final History history;
  final issuer = Issuer();
  ManagerBloc(this.history)
    : super(ManagerState(busy: false, message: '', docs: const <String>[])) {
    on<Job>((job, emit) async {
      if (state.busy) return;
      emit(ManagerState(busy: true, message: '', docs: state.docs));
      try {
        final f = job.fields;
        Future<void> save(String value) async {
          final file = File(job.target!);
          await file.create(exclusive: true);
          await file.writeAsString(value, flush: true);
        }

        switch (job.type) {
          case ActionType.load:
            break;
          case ActionType.generate:
          case ActionType.importSeed:
            final seed = job.type == ActionType.importSeed
                ? (await File(job.source!).readAsString()).trim()
                : null;
            await save(await issuer.protect(f.first, seed: seed));
          case ActionType.backup:
            await save(await LedgerBackup(history, issuer).export(f.first));
          case ActionType.importDocument:
            await history.restore(
              [await File(job.source!).readAsString()],
              await Future.wait(
                job.trustFiles.map((p) => File(p).readAsString()),
              ),
            );
          case ActionType.restore:
            await LedgerBackup(
              history,
              issuer,
            ).restore(File(job.source!), f.first, job.trustFiles);
          case ActionType.saveCopy:
            if (!await issuer.trustedDocument(
              job.source!,
              await Future.wait(
                job.trustFiles.map((p) => File(p).readAsString()),
              ),
            )) {
              throw const FormatException();
            }
            await save(job.source!);
          case ActionType.issue:
          case ActionType.exportConfig:
            final pair = job.source == null
                ? await openVault(issuer, f[10])
                : await issuer.unlock(
                    await File(job.source!).readAsString(),
                    f.first,
                  );
            if (job.type == ActionType.exportConfig) {
              await save(await issuer.config(pair));
            } else {
              final devices = parseDevices(f[3]);
              final limit = int.parse(f[4]);
              final start = DateTime.parse(f[5]);
              final end = DateTime.parse(f[6]);
              if (f[9].isEmpty ||
                  !end.isAfter(DateTime.now()) ||
                  (f[10].isNotEmpty &&
                      jsonDecode(
                            await issuer.config(pair),
                          )['LICENSE_PUBLIC_KEY'] !=
                          f[10])) {
                throw const FormatException();
              }
              final doc = await history.issue(
                f[1],
                f[2],
                devices,
                limit,
                start,
                end,
                () => issuer.issue(
                  pair,
                  f[1],
                  f[2],
                  devices,
                  limit,
                  start,
                  end,
                  plan: f[7],
                  phone: f[8],
                  number: f[9],
                ),
              );
              await save(doc);
            }
        }
        emit(
          ManagerState(
            busy: false,
            message: job.type == ActionType.load ? '' : 'تمت العملية',
            docs: await history.list(),
          ),
        );
      } catch (e) {
        emit(
          ManagerState(
            busy: false,
            message: job.type == ActionType.restore
                ? 'تعذر الدمج. تحقق من كلمة مرور النسخة وملفات المفاتيح العامة الموثوقة وتوقيعات السجل.'
                : e is FileSystemException
                ? 'تعذر فتح الملف أو الكتابة. اختر اسماً جديداً وتحقق من السجل.'
                : 'تعذرت العملية. تحقق من المفتاح وكلمة المرور والحقول والتواريخ.',
            docs: await history.list().catchError((_) => state.docs),
          ),
        );
      }
    });
  }
  @override
  Future<void> close() async {
    await super.close();
    await history.close();
  }
}
