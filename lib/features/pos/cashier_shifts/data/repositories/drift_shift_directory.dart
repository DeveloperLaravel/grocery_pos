import 'package:injectable/injectable.dart';

import '../../domain/repositories/shift_directory.dart';
import '../datasources/shift_directory_source.dart';
import '../mappers/shift_desk_mapper.dart';

@LazySingleton(as: ShiftDirectory)
class DriftShiftDirectory implements ShiftDirectory {
  final ShiftDirectorySource source;
  DriftShiftDirectory(this.source);
  @override
  Future<ShiftFacts> inspect() async {
    final facts = await source.inspect();
    final all = List<ShiftDesk>.unmodifiable(
      facts.rows.map((m) => m.toEntity()),
    );
    final local = all.where((e) => e.terminalId == facts.terminalId);
    return (
      desks: all,
      hasStore: facts.hasStore,
      hasTerminal: facts.hasTerminal,
      terminalId: facts.terminalId,
      terminal: facts.terminal,
      terminalActive: facts.terminalActive,
      storeId: facts.storeId,
      store: facts.store,
      storeActive: facts.storeActive,
      hasDrawer: local.isNotEmpty,
      linkedDrawer: local.any((e) => e.storeId == facts.storeId),
    );
  }
}
