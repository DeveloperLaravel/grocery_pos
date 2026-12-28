import 'package:injectable/injectable.dart';

import '../repositories/shift_directory.dart';

typedef ShiftSelection = ({
  ShiftDesk? device,
  List<ShiftDesk> boxes,
  ShiftDesk? selected,
  bool otherDevice,
});

/// Never substitute a second register after an explicit choice becomes invalid.
@lazySingleton
class ResolveShiftDesk {
  ShiftSelection call(
    List<ShiftDesk> desks, {
    int? terminalId,
    int? registerId,
  }) {
    final active = desks.where((d) => d.active).toList();
    final options = active
        .where((d) => terminalId == null || terminalId == d.terminalId)
        .toList();
    final unique =
        options.map((d) => (d.terminalId, d.storeId)).toSet().length == 1;
    final boxes = unique ? options : const <ShiftDesk>[];
    final preferred = boxes.where((d) => d.preferred).toList();
    final selected = registerId != null
        ? boxes.where((d) => d.registerId == registerId).firstOrNull
        : boxes.length == 1
        ? boxes.single
        : preferred.length == 1
        ? preferred.single
        : null;
    return (
      device: boxes.firstOrNull,
      boxes: List<ShiftDesk>.unmodifiable(boxes),
      selected: selected,
      otherDevice: active.isNotEmpty && options.isEmpty,
    );
  }
}
