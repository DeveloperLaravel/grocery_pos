
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/discount_rule.dart';


part 'discount_rules_state.freezed.dart';

@freezed
abstract class DiscountRulesState with _$DiscountRulesState {
  const factory DiscountRulesState({
    @Default([]) List<DiscountRule> rules,
    @Default([]) List<DiscountRule> activeRules,
    @Default([]) List<DiscountRule> productRules,
    @Default([]) List<DiscountRule> searchResults,
    DiscountRule? selectedRule,
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isWatching,
    String? errorMessage,
    String? successMessage,
  }) = _DiscountRulesState;
}
