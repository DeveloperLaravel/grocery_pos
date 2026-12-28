import 'package:grocery_pos/core/database/daos/pos/cashier_shifts_dao.dart';

/// The installation ID never leaves the data layer.
final class ShiftDeskModel {
  final ShiftDeskRow row;
  final bool local;
  ShiftDeskModel(this.row, String? installationId)
    : local =
          installationId != null &&
          installationId.isNotEmpty &&
          row.device.deviceId == installationId;
}

typedef ShiftContextModel = ({
  List<ShiftDeskModel> rows,
  bool hasStore,
  bool hasTerminal,
  int? terminalId,
  String? terminal,
  bool terminalActive,
  int? storeId,
  String? store,
  bool storeActive,
});
