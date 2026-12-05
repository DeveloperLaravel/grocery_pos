
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/discount_rule_repository.dart';


@lazySingleton
class DeleteDiscountRule {
  final DiscountRuleRepository _repository;

  DeleteDiscountRule(this._repository);

  TaskEither<String, int> call(int id) {
    return TaskEither.tryCatch(
      () => _repository.delete(id),
      (error, _) => error.toString(),
    );
  }
}