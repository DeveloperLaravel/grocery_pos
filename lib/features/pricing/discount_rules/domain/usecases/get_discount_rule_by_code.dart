
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/discount_rule.dart';
import '../repositories/discount_rule_repository.dart';

@lazySingleton
class GetDiscountRuleByCode {
  final DiscountRuleRepository _repository;

  GetDiscountRuleByCode(this._repository);

  TaskEither<String, DiscountRule?> call(String code) {
    return TaskEither.tryCatch(
      () => _repository.getByCode(code),
      (error, _) => error.toString(),
    );
  }
}
