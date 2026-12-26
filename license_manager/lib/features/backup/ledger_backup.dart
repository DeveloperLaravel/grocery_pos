import 'dart:io';
import '../../history.dart';
import '../../issuer.dart';

class LedgerBackup {
  LedgerBackup(this.history, this.issuer);
  final History history;
  final Issuer issuer;
  Future<String> export(String password) async =>
      issuer.encryptHistory(await history.list(), password);
  Future<void> restore(
    File source,
    String password,
    List<String> trustFiles,
  ) async {
    final docs = await issuer.readHistory(
      await source.readAsString(),
      password,
    );
    await history.restore(
      docs,
      await Future.wait(trustFiles.map((path) => File(path).readAsString())),
    );
  }
}
