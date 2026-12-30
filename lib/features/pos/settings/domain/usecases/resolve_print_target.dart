import '../../../terminals/domain/entities/pos_terminal.dart';
import '../../../terminals/domain/repositories/terminal_device.dart';
import '../../../terminals/domain/usecases/get_all_terminals.dart';

typedef PrintTargets = ({PosTerminal? current, List<PosTerminal> choices});

class ResolvePrintTarget {
  final TerminalDeviceSource device;
  final GetAllTerminals terminals;
  const ResolvePrintTarget(this.device, this.terminals);

  static PrintTargets select(List<PosTerminal> rows, String? id) {
    final active = rows
        .where((e) => e.isActive && e.id > 0 && e.storeId > 0)
        .toList(growable: false);
    final key = id?.trim() ?? '';
    final matches = active
        .where((e) => key.isNotEmpty && e.deviceId?.trim() == key)
        .toList();
    return (
      current: matches.length == 1 ? matches.single : null,
      choices: List<PosTerminal>.unmodifiable(active),
    );
  }

  Future<PrintTargets> call() async {
    String? id;
    try {
      id = (await device.read().timeout(const Duration(seconds: 5))).id;
    } catch (_) {
      /* Manual selection remains available without a device ID. */
    }
    final result = await terminals(
      activeOnly: true,
    ).timeout(const Duration(seconds: 10));
    return result.fold((error) => throw error, (rows) => select(rows, id));
  }
}
