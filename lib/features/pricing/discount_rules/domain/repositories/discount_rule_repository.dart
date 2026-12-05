
import '../entities/discount_rule.dart';

abstract class DiscountRuleRepository {
  Future<List<DiscountRule>> getAll();

  Stream<List<DiscountRule>> watchAll();

  Future<DiscountRule?> getById(int id);

  Future<DiscountRule?> getByCode(String code);

  Future<List<DiscountRule>> getActiveRules();

  Stream<List<DiscountRule>> watchActiveRules();

  Future<List<DiscountRule>> getByProduct(int productId);

  Future<List<DiscountRule>> search(String query);

  Future<int> insert(DiscountRule rule);

  Future<bool> update(int id, DiscountRule rule);

  Future<bool> setActive(int id, bool active);

  Future<int> delete(int id);
}
