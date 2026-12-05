
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/discount_rule.dart';
import '../repositories/discount_rule_repository.dart';

@lazySingleton
class SearchDiscountRules {
  final DiscountRuleRepository _repository;

  SearchDiscountRules(this._repository);

  TaskEither<String, List<DiscountRule>> call(String query) {
    return TaskEither.tryCatch(
      () => _repository.search(query),
      (error, _) => error.toString(),
    );
  }
}
