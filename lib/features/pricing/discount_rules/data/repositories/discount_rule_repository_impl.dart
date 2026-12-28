import 'package:injectable/injectable.dart';

import '../../domain/entities/discount_rule.dart';
import '../../domain/repositories/discount_rule_repository.dart';
import '../datasources/discount_rule_local_data_source.dart';
import '../models/discount_rule_model.dart';

@LazySingleton(as: DiscountRuleRepository)
class DiscountRuleRepositoryImpl implements DiscountRuleRepository {
  final DiscountRuleLocalDataSource _localDataSource;

  DiscountRuleRepositoryImpl(this._localDataSource);

  @override
  Future<List<DiscountRule>> getAll() async {
    final rows = await _localDataSource.getAll();
    return rows.map((e) => e.toEntity()).toList();
  }

  @override
  Stream<List<DiscountRule>> watchAll() {
    return _localDataSource.watchAll().map(
          (rows) => rows.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  Future<DiscountRule?> getById(int id) async {
    final result = await _localDataSource.getById(id);
    return result?.toEntity();
  }

  @override
  Future<DiscountRule?> getByCode(String code) async {
    final result = await _localDataSource.getByCode(code);
    return result?.toEntity();
  }

  @override
  Future<List<DiscountRule>> getActiveRules() async {
    final rows = await _localDataSource.getActiveRules();
    return rows.map((e) => e.toEntity()).toList();
  }

  @override
  Stream<List<DiscountRule>> watchActiveRules() {
    return _localDataSource.watchActiveRules().map(
          (rows) => rows.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  Future<List<DiscountRule>> getByProduct(
    int productId,
  ) async {
    final rows = await _localDataSource.getByProduct(productId);
    return rows.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<DiscountRule>> search(String query) async {
    final rows = await _localDataSource.search(query);
    return rows.map((e) => e.toEntity()).toList();
  }

  @override
  Future<int> insert(DiscountRule rule) {
    return _localDataSource.insert(
      DiscountRuleModel.fromEntity(rule),
    );
  }

  @override
  Future<bool> update(int id, DiscountRule rule) {
    return _localDataSource.update(
      id,
      DiscountRuleModel.fromEntity(rule),
    );
  }

  @override
  Future<bool> setActive(int id, bool active) {
    return _localDataSource.setActive(id, active);
  }

  @override
  Future<int> delete(int id) {
    return _localDataSource.delete(id);
  }
}
