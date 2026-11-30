import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/stock_transfer.dart';
import '../../domain/params/create_store_params.dart';
import '../../domain/params/update_store_params.dart';
import '../models/stock_count_item_model.dart';

class StoreMapper {
  const StoreMapper._();

  // Drift DB -> Model
  static StoreModel fromDb(StoreDb db) {
    return StoreModel(
      id: db.id,
      storeCode: db.storeCode,
      name: db.name,
      description: db.description,
      phone: db.phone,
      email: db.email,
      address: db.address,
      city: db.city,
      isMain: db.isMain,
      isActive: db.isActive,
      notes: db.notes,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // Model -> Domain Entity
  static Store toEntity(StoreModel model) {
    return Store(
      id: model.id,
      storeCode: model.storeCode,
      name: model.name,
      description: model.description,
      phone: model.phone,
      email: model.email,
      address: model.address,
      city: model.city,
      isMain: model.isMain,
      isActive: model.isActive,
      notes: model.notes,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  // Domain Entity -> Model
  static StoreModel fromEntity(Store entity) {
    return StoreModel(
      id: entity.id ?? 0,
      storeCode: entity.storeCode,
      name: entity.name,
      description: entity.description,
      phone: entity.phone,
      email: entity.email,
      address: entity.address,
      city: entity.city,
      isMain: entity.isMain,
      isActive: entity.isActive,
      notes: entity.notes,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  // Model -> Drift DB DataClass
  static StoreDb toDb(StoreModel model) {
    return StoreDb(
      id: model.id,
      storeCode: model.storeCode,
      name: model.name,
      description: model.description,
      phone: model.phone,
      email: model.email,
      address: model.address,
      city: model.city,
      isMain: model.isMain,
      isActive: model.isActive,
      notes: model.notes,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  // Create Params -> Model
  static StoreModel fromCreateParams(
    CreateStoreParams params,
  ) {
    final now = DateTime.now();

    return StoreModel(
      id: 0,
      storeCode: _normalize(params.storeCode),
      name: params.name.trim(),
      description: _normalize(params.description),
      phone: _normalize(params.phone),
      email: _normalize(params.email),
      address: _normalize(params.address),
      city: _normalize(params.city),
      isMain: params.isMain,
      isActive: params.isActive,
      notes: _normalize(params.notes),
      createdAt: now,
    );
  }

  // Update Params -> Model
  static StoreModel fromUpdateParams(
    UpdateStoreParams params, {
    required DateTime createdAt,
  }) {
    return StoreModel(
      id: params.id,
      storeCode: _normalize(params.storeCode),
      name: params.name.trim(),
      description: _normalize(params.description),
      phone: _normalize(params.phone),
      email: _normalize(params.email),
      address: _normalize(params.address),
      city: _normalize(params.city),
      isMain: params.isMain,
      isActive: params.isActive,
      notes: _normalize(params.notes),
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  static String? _normalize(String? value) {
    final normalized = value?.trim();
    return normalized == null || normalized.isEmpty ? null : normalized;
  }

  static StoresCompanion toCompanion(StoreModel model) {
    return StoresCompanion(
      storeCode: Value(model.storeCode),
      name: Value(model.name),
      description: Value(model.description),
      phone: Value(model.phone),
      email: Value(model.email),
      address: Value(model.address),
      city: Value(model.city),
      isMain: Value(model.isMain),
      isActive: Value(model.isActive),
      notes: Value(model.notes),
      createdAt: Value(model.createdAt),
      updatedAt: Value(model.updatedAt),
    );
  }
}
