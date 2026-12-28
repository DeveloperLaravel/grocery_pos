import '../models/shift_desk_model.dart';
import '../../domain/repositories/shift_directory.dart';

extension ShiftDeskMapper on ShiftDeskModel {
  ShiftDesk toEntity() {
    final (:box, :device, :store, :rules) = row;
    return (
      registerId: box.id,
      register: '${box.name} · ${box.registerCode}',
      terminalId: device.id,
      terminal: '${device.name} · ${device.terminalCode}',
      storeId: store.id,
      store: store.name,
      preferred: box.isDefault,
      active:
          local &&
          device.isActive &&
          store.isActive &&
          box.isActive &&
          store.id == device.storeId,
      requireCount: rules?.requireClosingCount ?? true,
    );
  }
}
