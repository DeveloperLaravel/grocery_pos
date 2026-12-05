
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/discount_rule.dart';

part 'discount_rule_model.freezed.dart';

@freezed
abstract class DiscountRuleModel with _$DiscountRuleModel {
  const DiscountRuleModel._();

  const factory DiscountRuleModel({
    required int id,
    required String name,
    String? code,
    @Default(DiscountType.percentage)
    DiscountType discountType,
    @Default(DiscountAppliesTo.invoice)
    DiscountAppliesTo appliesTo,
    int? productId,
    required double discountValue,
    @Default(0) double minimumAmount,
    double? maximumDiscount,
    @Default(0) double minimumQuantity,
    @Default(false) bool allowWithOtherDiscounts,
    DateTime? startsAt,
    DateTime? endsAt,
    @Default(0) int priority,
    @Default(true) bool isActive,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _DiscountRuleModel;

  factory DiscountRuleModel.fromEntity(DiscountRule entity) {
    return DiscountRuleModel(
      id: entity.id,
      name: entity.name,
      code: entity.code,
      discountType: entity.discountType,
      appliesTo: entity.appliesTo,
      productId: entity.productId,
      discountValue: entity.discountValue,
      minimumAmount: entity.minimumAmount,
      maximumDiscount: entity.maximumDiscount,
      minimumQuantity: entity.minimumQuantity,
      allowWithOtherDiscounts: entity.allowWithOtherDiscounts,
      startsAt: entity.startsAt,
      endsAt: entity.endsAt,
      priority: entity.priority,
      isActive: entity.isActive,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  DiscountRule toEntity() {
    return DiscountRule(
      id: id,
      name: name,
      code: code,
      discountType: discountType,
      appliesTo: appliesTo,
      productId: productId,
      discountValue: discountValue,
      minimumAmount: minimumAmount,
      maximumDiscount: maximumDiscount,
      minimumQuantity: minimumQuantity,
      allowWithOtherDiscounts: allowWithOtherDiscounts,
      startsAt: startsAt,
      endsAt: endsAt,
      priority: priority,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
