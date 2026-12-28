import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/pricing/discount_rules_dao.dart';
import '../mappers/discount_rule_mapper.dart';
import '../models/discount_rule_model.dart';
import 'discount_rule_local_data_source.dart';

@LazySingleton(as: DiscountRuleLocalDataSource)
class DiscountRuleLocalDataSourceImpl implements DiscountRuleLocalDataSource {
  final DiscountRulesDao _dao;

  DiscountRuleLocalDataSourceImpl(this._dao);

  @override
  Future<List<DiscountRuleModel>> getAll() async {
    final rows = await _dao.getAll();
    return rows
        .map(DiscountRuleMapper.fromDb)
        .cast<DiscountRuleModel>()
        .toList();
  }

  @override
  Stream<List<DiscountRuleModel>> watchAll() {
    return _dao.watchAll().map(
          (rows) => rows
              .map(DiscountRuleMapper.fromDb)
              .cast<DiscountRuleModel>()
              .toList(),
        );
  }

  @override
  Future<DiscountRuleModel?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : DiscountRuleMapper.fromDb(row);
  }

  @override
  Future<DiscountRuleModel?> getByCode(String code) async {
    final row = await _dao.getByCode(code);
    return row == null ? null : DiscountRuleMapper.fromDb(row);
  }

  @override
  Future<List<DiscountRuleModel>> getActiveRules() async {
    final rows = await _dao.getActiveRules();
    return rows
        .map(DiscountRuleMapper.fromDb)
        .cast<DiscountRuleModel>()
        .toList();
  }

  @override
  Stream<List<DiscountRuleModel>> watchActiveRules() {
    return _dao.watchActiveRules().map(
          (rows) => rows
              .map(DiscountRuleMapper.fromDb)
              .cast<DiscountRuleModel>()
              .toList(),
        );
  }

  @override
  Future<List<DiscountRuleModel>> getByProduct(
    int productId,
  ) async {
    final rows = await _dao.getByProduct(productId);
    return rows
        .map(DiscountRuleMapper.fromDb)
        .cast<DiscountRuleModel>()
        .toList();
  }

  @override
  Future<List<DiscountRuleModel>> search(String query) async {
    final rows = await _dao.search(query);
    return rows
        .map(DiscountRuleMapper.fromDb)
        .cast<DiscountRuleModel>()
        .toList();
  }

  @override
  Future<int> insert(DiscountRuleModel rule) {
    return _dao.insertRule(
      DiscountRuleMapper.toCompanion(rule.toEntity()),
    );
  }

  @override
  Future<bool> update(int id, DiscountRuleModel rule) {
    return _dao.updateRule(
      id,
      DiscountRuleMapper.toCompanion(rule.toEntity()),
    );
  }

  @override
  Future<bool> setActive(int id, bool active) {
    return _dao.setActive(id, active);
  }

  @override
  Future<int> delete(int id) {
    return _dao.deleteRule(id);
  }
}
