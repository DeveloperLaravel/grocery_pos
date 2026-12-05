
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/sale_tax.dart';
import '../models/sale_tax_model.dart';

class SaleTaxMapper {
  const SaleTaxMapper._();

  static SaleTaxModel fromDb(SaleTaxDb db) {
    return SaleTaxModel(
      id: db.id,
      saleId: db.saleId,
      taxId: db.taxId,
      productId: db.productId,
      taxName: db.taxName,
      taxRate: db.taxRate,
      taxType: db.taxType,
      taxableAmount: db.taxableAmount,
      taxAmount: db.taxAmount,
      isInclusive: db.isInclusive,
      createdAt: db.createdAt,
    );
  }

  static SaleTax toEntity(SaleTaxDb db) {
    return fromDb(db).toEntity();
  }

  static List<SaleTax> toEntities(List<SaleTaxDb> rows) {
    return rows.map(toEntity).toList();
  }

  static SaleTaxesCompanion toCompanion(SaleTax entity) {
    return SaleTaxesCompanion(
      saleId: Value(entity.saleId),
      taxId: Value(entity.taxId),
      productId: Value(entity.productId),
      taxName: Value(entity.taxName),
      taxRate: Value(entity.taxRate),
      taxType: Value(entity.taxType),
      taxableAmount: Value(entity.taxableAmount),
      taxAmount: Value(entity.taxAmount),
      isInclusive: Value(entity.isInclusive),
      createdAt: Value(entity.createdAt),
    );
  }

  static List<SaleTaxesCompanion> toCompanions(
    List<SaleTax> taxes,
  ) {
    return taxes.map(toCompanion).toList();
  }
}
