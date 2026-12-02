
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/pos_terminal.dart';
import '../models/pos_terminal_model.dart';

// استيراد PosTerminalDb من قاعدة البيانات.

class PosTerminalMapper {
  const PosTerminalMapper._();

  // =====================================================
  // Database -> Model
  // =====================================================

  static PosTerminalModel fromDb(PosTerminalDb db) {
    return PosTerminalModel(
      id: db.id,
      storeId: db.storeId,
      terminalCode: db.terminalCode,
      name: db.name,
      deviceId: db.deviceId,
      description: db.description,
      deviceName: db.deviceName,
      operatingSystem: db.operatingSystem,
      appVersion: db.appVersion,
      isActive: db.isActive,
      isDefault: db.isDefault,
      createdBy: db.createdBy,
      updatedBy: db.updatedBy,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
      notes: db.notes,
    );
  }

  // =====================================================
  // Model -> Entity
  // =====================================================

  static PosTerminal toEntity(PosTerminalModel model) {
    return PosTerminal(
      id: model.id,
      storeId: model.storeId,
      terminalCode: model.terminalCode,
      name: model.name,
      deviceId: model.deviceId,
      description: model.description,
      deviceName: model.deviceName,
      operatingSystem: model.operatingSystem,
      appVersion: model.appVersion,
      isActive: model.isActive,
      isDefault: model.isDefault,
      createdBy: model.createdBy,
      updatedBy: model.updatedBy,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
      notes: model.notes,
    );
  }

  // =====================================================
  // Entity -> Model
  // =====================================================

  static PosTerminalModel fromEntity(PosTerminal entity) {
    return PosTerminalModel(
      id: entity.id,
      storeId: entity.storeId,
      terminalCode: entity.terminalCode,
      name: entity.name,
      deviceId: entity.deviceId,
      description: entity.description,
      deviceName: entity.deviceName,
      operatingSystem: entity.operatingSystem,
      appVersion: entity.appVersion,
      isActive: entity.isActive,
      isDefault: entity.isDefault,
      createdBy: entity.createdBy,
      updatedBy: entity.updatedBy,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      notes: entity.notes,
    );
  }

  // =====================================================
  // Model -> Database
  // =====================================================

  static PosTerminalDb toDb(PosTerminalModel model) {
    return PosTerminalDb(
      id: model.id,
      storeId: model.storeId,
      terminalCode: model.terminalCode,
      name: model.name,
      deviceId: model.deviceId,
      description: model.description,
      deviceName: model.deviceName,
      operatingSystem: model.operatingSystem,
      appVersion: model.appVersion,
      isActive: model.isActive,
      isDefault: model.isDefault,
      createdBy: model.createdBy,
      updatedBy: model.updatedBy,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
      notes: model.notes,
    );
  }

  // =====================================================
  // Model -> Entity List
  // =====================================================

  static List<PosTerminal> toEntityList(
    List<PosTerminalModel> models,
  ) {
    return models.map(toEntity).toList();
  }
}
