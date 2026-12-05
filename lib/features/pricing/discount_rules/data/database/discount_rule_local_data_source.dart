
import '../models/discount_rule_model.dart';

abstract class DiscountRuleLocalDataSource {
  Future<List<DiscountRuleModel>> getAll();

  Stream<List<DiscountRuleModel>> watchAll();

  Future<DiscountRuleModel?> getById(int id);

  Future<DiscountRuleModel?> getByCode(String code);

  Future<List<DiscountRuleModel>> getActiveRules();

  Stream<List<DiscountRuleModel>> watchActiveRules();

  Future<List<DiscountRuleModel>> getByProduct(int productId);

  Future<List<DiscountRuleModel>> search(String query);

  Future<int> insert(DiscountRuleModel rule);

  Future<bool> update(int id, DiscountRuleModel rule);

  Future<bool> setActive(int id, bool active);

  Future<int> delete(int id);
}
