
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/discount_rule.dart';
import '../repositories/discount_rule_repository.dart';

@lazySingleton
class GetDiscountRuleById {
  final DiscountRuleRepository _repository;

  GetDiscountRuleById(this._repository);

  TaskEither<String, DiscountRule?> call(int id) {
    return TaskEither.tryCatch(
      () => _repository.getById(id),
      (error, _) => error.toString(),
    );
  }
}
