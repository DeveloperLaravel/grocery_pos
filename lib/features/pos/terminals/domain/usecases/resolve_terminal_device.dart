import 'package:injectable/injectable.dart';

import '../repositories/terminal_device.dart';
import '../entities/pos_terminal.dart';
import 'get_terminal_by_device_id.dart';

enum DeviceStatus {
  ready,
  foreign,
  missingId,
  lookupFailed,
  duplicate,
  incomplete,
}

typedef DeviceResolution = ({
  DeviceStatus status,
  TerminalDevice? device,
  PosTerminal? existing,
});

@lazySingleton
class ResolveTerminalDevice {
  final TerminalDeviceSource source;
  final GetTerminalByDeviceId find;
  ResolveTerminalDevice(this.source, this.find);

  Future<DeviceResolution> call({int? editingId, String? savedId}) async {
    final d = await source.read().timeout(const Duration(seconds: 9));
    if (editingId != null && (d.id.isEmpty || savedId != d.id)) {
      return (status: DeviceStatus.foreign, device: null, existing: null);
    }
    if (d.id.isEmpty) {
      return (status: DeviceStatus.missingId, device: d, existing: null);
    }
    final result = await find(d.id).timeout(const Duration(seconds: 5));
    return result.fold<DeviceResolution>(
      (_) => (status: DeviceStatus.lookupFailed, device: d, existing: null),
      (existing) {
        if (existing != null && existing.id != editingId) {
          return (
            status: DeviceStatus.duplicate,
            device: d,
            existing: existing,
          );
        }
        final incomplete = d.name.isEmpty || d.version.isEmpty;
        return (
          status: incomplete ? DeviceStatus.incomplete : DeviceStatus.ready,
          device: d,
          existing: null,
        );
      },
    );
  }
}
