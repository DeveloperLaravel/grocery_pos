
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/discount_rule_repository.dart';


@lazySingleton
class SetDiscountRuleActive {
  final DiscountRuleRepository _repository;

  SetDiscountRuleActive(this._repository);

  TaskEither<String, bool> call({
    required int id,
    required bool active,
  }) {
    return TaskEither.tryCatch(
      () => _repository.setActive(id, active),
      (error, _) => error.toString(),
    );
  }
}