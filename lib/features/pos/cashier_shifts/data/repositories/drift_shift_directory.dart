import 'package:injectable/injectable.dart';
import 'package:grocery_pos/core/database/app_database.dart';

import '../../domain/repositories/shift_directory.dart';

@LazySingleton(as: ShiftDirectory)
class DriftShiftDirectory implements ShiftDirectory {
  final AppDatabase db;
  DriftShiftDirectory(this.db);

  @override
  Future<List<ShiftDesk>> read() => db.transaction(() async {
    final stores = {for (final x in await db.select(db.stores).get()) x.id: x};
    final devices = {
      for (final x in await db.select(db.posTerminals).get()) x.id: x,
    };
    final rules = {
      for (final x in await db.select(db.posSettings).get())
        (x.terminalId, x.storeId): x,
    };
    final desks = <ShiftDesk>[];
    for (final box in await db.select(db.cashRegisters).get()) {
      final device = devices[box.terminalId];
      final store = stores[box.storeId];
      if (device == null || store == null) continue;
      desks.add((
        registerId: box.id,
        register: '${box.name} · ${box.registerCode}',
        terminalId: device.id,
        terminal: '${device.name} · ${device.terminalCode}',
        storeId: store.id,
        store: store.name,
        preferred: box.isDefault,
        active:
            box.isActive &&
            store.isActive &&
            device.isActive &&
            store.id == device.storeId,
        requireCount: rules[(device.id, store.id)]?.requireClosingCount ?? true,
      ));
    }
    desks.sort((a, b) => a.registerId.compareTo(b.registerId));
    return desks;
  });
}
