
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/discount_rule.dart';
import '../repositories/discount_rule_repository.dart';

@lazySingleton
class InsertDiscountRule {
  final DiscountRuleRepository _repository;

  InsertDiscountRule(this._repository);

  TaskEither<String, int> call(DiscountRule rule) {
    return TaskEither.tryCatch(
      () => _repository.insert(rule),
      (error, _) => error.toString(),
    );
  }
}
