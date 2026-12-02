
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../models/cash_register_model.dart';
import '../../domain/entities/cash_register.dart';

class CashRegisterMapper {
  const CashRegisterMapper._();

  // Database -> Model
  static CashRegisterModel fromDb(CashRegisterDb db) {
    return CashRegisterModel(
      id: db.id,
      terminalId: db.terminalId,
      storeId: db.storeId,
      registerCode: db.registerCode,
      name: db.name,
      description: db.description,
      drawerCode: db.drawerCode,
      isActive: db.isActive,
      isDefault: db.isDefault,
      createdBy: db.createdBy,
      updatedBy: db.updatedBy,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
      notes: db.notes,
    );
  }

  // Model -> Entity
  static CashRegister toEntity(CashRegisterModel model) {
    return CashRegister(
      id: model.id,
      terminalId: model.terminalId,
      storeId: model.storeId,
      registerCode: model.registerCode,
      name: model.name,
      description: model.description,
      drawerCode: model.drawerCode,
      isActive: model.isActive,
      isDefault: model.isDefault,
      createdBy: model.createdBy,
      updatedBy: model.updatedBy,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
      notes: model.notes,
    );
  }

  // Entity -> Model
  static CashRegisterModel fromEntity(CashRegister entity) {
    return CashRegisterModel(
      id: entity.id,
      terminalId: entity.terminalId,
      storeId: entity.storeId,
      registerCode: entity.registerCode,
      name: entity.name,
      description: entity.description,
      drawerCode: entity.drawerCode,
      isActive: entity.isActive,
      isDefault: entity.isDefault,
      createdBy: entity.createdBy,
      updatedBy: entity.updatedBy,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      notes: entity.notes,
    );
  }

  // Model -> Drift Companion (Insert)
  static CashRegistersCompanion toCompanion(
    CashRegisterModel model,
  ) {
    return CashRegistersCompanion.insert(
      terminalId: model.terminalId,
      storeId: model.storeId,
      registerCode: model.registerCode,
      name: model.name,
      description: Value(model.description),
      drawerCode: Value(model.drawerCode),
      isActive: Value(model.isActive),
      isDefault: Value(model.isDefault),
      createdBy: Value(model.createdBy),
      updatedBy: Value(model.updatedBy),
      createdAt: Value(model.createdAt),
      updatedAt: Value(model.updatedAt),
      notes: Value(model.notes),
    );
  }

  // Model -> Drift DataClass (Update)
  static CashRegisterDb toDb(CashRegisterModel model) {
    return CashRegisterDb(
      id: model.id!,
      terminalId: model.terminalId,
      storeId: model.storeId,
      registerCode: model.registerCode,
      name: model.name,
      description: model.description,
      drawerCode: model.drawerCode,
      isActive: model.isActive,
      isDefault: model.isDefault,
      createdBy: model.createdBy,
      updatedBy: model.updatedBy,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
      notes: model.notes,
    );
  }
}
