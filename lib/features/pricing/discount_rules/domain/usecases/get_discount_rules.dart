
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/discount_rule.dart';
import '../repositories/discount_rule_repository.dart';

@lazySingleton
class GetDiscountRules {
  final DiscountRuleRepository _repository;

  GetDiscountRules(this._repository);

  TaskEither<String, List<DiscountRule>> call() {
    return TaskEither.tryCatch(
      () => _repository.getAll(),
      (error, _) => error.toString(),
    );
  }
}
