
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/discount_rule.dart';
import '../repositories/discount_rule_repository.dart';


@lazySingleton
class UpdateDiscountRule {
  final DiscountRuleRepository _repository;

  UpdateDiscountRule(this._repository);

  TaskEither<String, bool> call({
    required int id,
    required DiscountRule rule,
  }) {
    return TaskEither.tryCatch(
      () => _repository.update(id, rule),
      (error, _) => error.toString(),
    );
  }
}