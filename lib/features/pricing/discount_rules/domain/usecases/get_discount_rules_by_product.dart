
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/discount_rule.dart';
import '../repositories/discount_rule_repository.dart';

@lazySingleton
class GetDiscountRulesByProduct {
  final DiscountRuleRepository _repository;

  GetDiscountRulesByProduct(this._repository);

  TaskEither<String, List<DiscountRule>> call(int productId) {
    return TaskEither.tryCatch(
      () => _repository.getByProduct(productId),
      (error, _) => error.toString(),
    );
  }
}
