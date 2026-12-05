
import 'package:injectable/injectable.dart';

import '../entities/discount_rule.dart';
import '../repositories/discount_rule_repository.dart';

@lazySingleton
class WatchDiscountRules {
  final DiscountRuleRepository _repository;

  WatchDiscountRules(this._repository);

  Stream<List<DiscountRule>> call() {
    return _repository.watchAll();
  }
}
