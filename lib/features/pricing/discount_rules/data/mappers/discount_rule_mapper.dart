
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/discount_rule.dart';
import '../models/discount_rule_model.dart';

class DiscountRuleMapper {
  const DiscountRuleMapper._();

  static DiscountType _discountTypeFromDb(String value) {
    return DiscountType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => DiscountType.percentage,
    );
  }

  static DiscountAppliesTo _appliesToFromDb(String value) {
    return DiscountAppliesTo.values.firstWhere(
      (e) => e.name == value,
      orElse: () => DiscountAppliesTo.invoice,
    );
  }

  static DiscountRuleModel fromDb(DiscountRuleDb db) {
    return DiscountRuleModel(
      id: db.id,
      name: db.name,
      code: db.code,
      discountType: _discountTypeFromDb(db.discountType),
      appliesTo: _appliesToFromDb(db.appliesTo),
      productId: db.productId,
      discountValue: db.discountValue,
      minimumAmount: db.minimumAmount,
      maximumDiscount: db.maximumDiscount,
      minimumQuantity: db.minimumQuantity,
      allowWithOtherDiscounts: db.allowWithOtherDiscounts,
      startsAt: db.startsAt,
      endsAt: db.endsAt,
      priority: db.priority,
      isActive: db.isActive,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static DiscountRule toEntity(DiscountRuleDb db) {
    return fromDb(db).toEntity();
  }

  static List<DiscountRule> toEntities(
    List<DiscountRuleDb> rows,
  ) {
    return rows.map(toEntity).toList();
  }

  static DiscountRulesCompanion toCompanion(
    DiscountRule entity,
  ) {
    return DiscountRulesCompanion(
      name: Value(entity.name),
      code: Value(entity.code),
      discountType: Value(entity.discountType.name),
      appliesTo: Value(entity.appliesTo.name),
      productId: Value(entity.productId),
      discountValue: Value(entity.discountValue),
      minimumAmount: Value(entity.minimumAmount),
      maximumDiscount: Value(entity.maximumDiscount),
      minimumQuantity: Value(entity.minimumQuantity),
      allowWithOtherDiscounts:
          Value(entity.allowWithOtherDiscounts),
      startsAt: Value(entity.startsAt),
      endsAt: Value(entity.endsAt),
      priority: Value(entity.priority),
      isActive: Value(entity.isActive),
      createdAt: Value(entity.createdAt),
      updatedAt: Value(entity.updatedAt),
    );
  }
}
