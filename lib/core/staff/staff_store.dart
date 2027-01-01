import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../database/app_database.dart';
import 'access.dart';

typedef RowData = Map<String, Object?>;

@lazySingleton
class StaffStore {
  final AppDatabase db;
  final StaffSession session;
  StaffStore(this.db, this.session);
  Future<void> sql(String s, [List<Object> a = const []]) =>
      db.customStatement(s, a);
  Future<List<RowData>> rows(String s, [List<Object> a = const []]) async =>
      (await db
              .customSelect(
                s,
                variables: [
                  for (final v in a)
                    if (v is int)
                      Variable<int>(v)
                    else
                      Variable<String>(v as String),
                ],
              )
              .get())
          .map((r) => r.data)
          .toList();
  Future<void> init() => db.transaction(() async {
    for (final q in [
      'CREATE TABLE IF NOT EXISTS staff_roles(id INTEGER PRIMARY KEY,name TEXT UNIQUE NOT NULL COLLATE NOCASE)',
      'CREATE TABLE IF NOT EXISTS staff_users(id INTEGER PRIMARY KEY,name TEXT UNIQUE NOT NULL COLLATE NOCASE,secret TEXT NOT NULL,role INTEGER NOT NULL REFERENCES staff_roles(id),active INTEGER NOT NULL DEFAULT 1,rev INTEGER NOT NULL DEFAULT 1,fails INTEGER NOT NULL DEFAULT 0,until_ms INTEGER NOT NULL DEFAULT 0)',
      'CREATE TABLE IF NOT EXISTS staff_grants(role INTEGER NOT NULL REFERENCES staff_roles(id),code TEXT NOT NULL,PRIMARY KEY(role,code))',
      "INSERT OR IGNORE INTO staff_roles(id,name) VALUES(1,'مدير النظام')",
    ]) {
      await sql(q);
    }
  });
  Future<void> log(String action, String info, {int? actor}) async {
    final uid = actor ?? session.id;
    await sql(
      "INSERT INTO audit_logs(action,entity_type,user_id,user_name,description,created_at) VALUES(?,'staff',?,COALESCE((SELECT name FROM staff_users WHERE id=?),'غير معروف'),?,CAST(strftime('%s','now') AS INTEGER))",
      [action, uid?.toString() ?? '-', uid ?? 0, info],
    );
  }

  Future<bool> refresh() async {
    final id = session.id;
    final generation = session.generation;
    if (id == null) return false;
    final u = await rows(
      'SELECT role FROM staff_users WHERE id=? AND rev=? AND active=1',
      [id, session.revision],
    );
    if (generation != session.generation || id != session.id) return false;
    if (u.isEmpty) {
      session.clear();
      return false;
    }
    final role = u.first['role'] as int;
    final rights = await rows('SELECT code FROM staff_grants WHERE role=?', [
      role,
    ]);
    if (generation != session.generation || id != session.id) return false;
    session.set(
      id,
      session.revision,
      role == 1,
      rights.map((v) => v['code'] as String),
    );
    return true;
  }

  Future<T> managed<T>(Future<T> Function() work) => db.transaction(() async {
    if (!await refresh() || !session.admin) {
      throw const StaffError('هذه العملية لمدير النظام فقط');
    }
    return work();
  });
}
