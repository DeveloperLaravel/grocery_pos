import 'package:injectable/injectable.dart';
import 'package:grocery_pos/core/database/daos/pos/cashier_shifts_dao.dart';
import 'package:grocery_pos/features/pos/terminals/data/repositories/pos_installation.dart';

import '../models/shift_desk_model.dart';

@lazySingleton
class ShiftDirectorySource {
  final CashierShiftsDao dao;
  final PosInstallation installation;
  ShiftDirectorySource(this.dao, this.installation);
  Future<ShiftContextModel> inspect() async {
    final id = installation.currentId;
    final data = await dao.readShiftContext(id);
    return (
      rows: [for (final row in data.rows) ShiftDeskModel(row, id)],
      hasStore: data.hasStore,
      hasTerminal: data.hasTerminal,
      terminalId: data.local?.id,
      terminal: data.local?.name,
      terminalActive: data.local?.isActive ?? false,
      storeId: data.local?.storeId,
      store: data.store?.name,
      storeActive: data.store?.isActive ?? false,
    );
  }
}
