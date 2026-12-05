
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/discount_rule.dart';

part 'discount_rules_event.freezed.dart';

@freezed
sealed class DiscountRulesEvent with _$DiscountRulesEvent {
  // Load
  const factory DiscountRulesEvent.load() = _Load;

  // Watch
  const factory DiscountRulesEvent.watch() = _Watch;

  // Get by ID
  const factory DiscountRulesEvent.getById(int id) = _GetById;

  // Get by Code
  const factory DiscountRulesEvent.getByCode(String code) = _GetByCode;

  // Active Rules
  const factory DiscountRulesEvent.loadActive() = _LoadActive;

  const factory DiscountRulesEvent.watchActive() = _WatchActive;

  // Product
  const factory DiscountRulesEvent.getByProduct(int productId) =
      _GetByProduct;

  // Search
  const factory DiscountRulesEvent.search(String query) = _Search;

  // CRUD
  const factory DiscountRulesEvent.insert(
    DiscountRule rule,
  ) = _Insert;

  const factory DiscountRulesEvent.update({
    required int id,
    required DiscountRule rule,
  }) = _Update;

  const factory DiscountRulesEvent.setActive({
    required int id,
    required bool active,
  }) = _SetActive;

  const factory DiscountRulesEvent.delete(int id) = _Delete;

  // Stream internal events
  const factory DiscountRulesEvent.watchUpdated(
    List<DiscountRule> rules,
  ) = _WatchUpdated;

  const factory DiscountRulesEvent.watchError(
    String message,
  ) = _WatchError;

  // Clear
  const factory DiscountRulesEvent.clear() = _Clear;
}
