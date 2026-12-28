import 'package:injectable/injectable.dart';

import '../repositories/shift_directory.dart';

@lazySingleton
class ReadShiftDirectory {
  final ShiftDirectory repository;
  ReadShiftDirectory(this.repository);
  Future<ShiftSnapshot> call() async {
    final f = await repository.inspect();
    final issue = switch (f) {
      _ when f.terminalId == null && !f.hasStore => SetupIssue.noStore,
      _ when !f.hasTerminal => SetupIssue.noTerminal,
      _ when f.terminalId == null => SetupIssue.unregistered,
      _ when !f.terminalActive => SetupIssue.disabledTerminal,
      _ when !f.storeActive => SetupIssue.disabledStore,
      _ when !f.hasDrawer => SetupIssue.missingDrawer,
      _ when !f.linkedDrawer => SetupIssue.wrongStore,
      _ =>
        f.desks.any((d) => d.active)
            ? SetupIssue.ready
            : SetupIssue.disabledDrawer,
    };
    return (
      desks: f.desks,
      setup: (
        issue: issue,
        terminalId: f.terminalId,
        terminal: f.terminal,
        storeId: f.storeId,
        store: f.store,
      ),
    );
  }
}
