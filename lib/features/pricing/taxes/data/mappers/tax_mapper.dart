
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/tax.dart';
import '../models/tax_model.dart';

class TaxMapper {
  const TaxMapper._();

  // =====================================================
  // DATABASE -> MODEL
  // =====================================================

  static TaxModel fromDb(TaxDb db) {
    return TaxModel(
      id: db.id,
      name: db.name,
      code: db.code,
      taxType: db.taxType,
      rate: db.rate,
      isInclusive: db.isInclusive,
      isCompound: db.isCompound,
      isDefault: db.isDefault,
      isActive: db.isActive,
      description: db.description,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // =====================================================
  // DATABASE -> ENTITY
  // =====================================================

  static Tax toEntity(TaxDb db) {
    return fromDb(db).toEntity();
  }

  static List<Tax> toEntities(List<TaxDb> rows) {
    return rows.map(toEntity).toList();
  }

  // =====================================================
  // ENTITY -> MODEL
  // =====================================================

  static TaxModel fromEntity(Tax entity) {
    return TaxModel(
      id: entity.id,
      name: entity.name,
      code: entity.code,
      taxType: entity.taxType.name,
      rate: entity.rate,
      isInclusive: entity.isInclusive,
      isCompound: entity.isCompound,
      isDefault: entity.isDefault,
      isActive: entity.isActive,
      description: entity.description,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  // =====================================================
  // MODEL -> DRIFT COMPANION
  // =====================================================

  static TaxesCompanion toCompanion(
    TaxModel model, {
    bool includeId = false,
  }) {
    return TaxesCompanion(
      id: includeId
          ? Value(model.id)
          : const Value.absent(),

      name: Value(model.name),
      code: Value(model.code),
      taxType: Value(model.taxType),
      rate: Value(model.rate),
      isInclusive: Value(model.isInclusive),
      isCompound: Value(model.isCompound),
      isDefault: Value(model.isDefault),
      isActive: Value(model.isActive),
      description: Value(model.description),
      createdAt: Value(model.createdAt),
      updatedAt: Value(model.updatedAt),
    );
  }
}
