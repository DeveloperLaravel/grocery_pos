import 'package:drift/drift.dart';

/// Installed on the production connection. Drift opens and migrates the
/// database before the first application query. Activation needs its own
/// two tables even when there is no entitlement yet.
class LicensedWrites extends QueryInterceptor {
  late final Future<bool> Function() authorize;
  bool _opened = false;
  @override
  Future<bool> ensureOpen(
      QueryExecutor executor, QueryExecutorUser user) async {
    final ready = await executor.ensureOpen(user);
    if (ready) _opened = true;
    return ready;
  }

  static final _activation = RegExp(
      r'^\s*(?:INSERT(?: OR \w+)? INTO|UPDATE|DELETE FROM)\s+"?(?:local_licenses|activated_devices)"?(?:\s|\()',
      caseSensitive: false);
  Future<void> _check(String sql) async {
    if (!_opened || _activation.hasMatch(sql)) return;
    if (!await authorize()) {
      throw StateError('تعذر حفظ العملية. تحقق من الترخيص وساعة الجهاز.');
    }
  }

  @override
  Future<int> runInsert(
      QueryExecutor executor, String statement, List<Object?> args) async {
    await _check(statement);
    return executor.runInsert(statement, args);
  }

  @override
  Future<int> runUpdate(
      QueryExecutor executor, String statement, List<Object?> args) async {
    await _check(statement);
    return executor.runUpdate(statement, args);
  }

  @override
  Future<int> runDelete(
      QueryExecutor executor, String statement, List<Object?> args) async {
    await _check(statement);
    return executor.runDelete(statement, args);
  }

  @override
  Future<void> runBatched(
      QueryExecutor executor, BatchedStatements statements) async {
    for (final sql in statements.statements) {
      await _check(sql);
    }
    return executor.runBatched(statements);
  }

  @override
  Future<void> runCustom(
      QueryExecutor executor, String statement, List<Object?> args) async {
    if (RegExp(r'^\s*(insert|update|delete|replace|with)\b',
            caseSensitive: false)
        .hasMatch(statement)) {
      await _check(statement);
    }
    return executor.runCustom(statement, args);
  }

  @override
  Future<List<Map<String, Object?>>> runSelect(
      QueryExecutor executor, String statement, List<Object?> args) async {
    // INSERT/UPDATE ... RETURNING also uses runSelect.
    if (RegExp(r'^\s*(insert|update|delete|replace)\b', caseSensitive: false)
        .hasMatch(statement)) {
      await _check(statement);
    }
    return executor.runSelect(statement, args);
  }
}
