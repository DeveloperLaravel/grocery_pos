
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/discount_rule.dart';
import '../repositories/discount_rule_repository.dart';

@lazySingleton
class GetActiveDiscountRules {
  final DiscountRuleRepository _repository;

  GetActiveDiscountRules(this._repository);

  TaskEither<String, List<DiscountRule>> call() {
    return TaskEither.tryCatch(
      () => _repository.getActiveRules(),
      (error, _) => error.toString(),
    );
  }
}
