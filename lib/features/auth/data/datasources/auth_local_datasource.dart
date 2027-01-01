import 'package:injectable/injectable.dart';
import '../../../../core/staff/staff_store.dart';
import '../models/auth_model.dart';
import 'passwords.dart';
import '../../../../core/staff/access.dart';

@lazySingleton
class AuthLocalDataSource {
  final StaffStore s;
  AuthLocalDataSource(this.s);

  Future<AuthModel> status() async {
    await s.init();
    final generation = s.session.generation;
    if (await s.refresh()) {
      final data = await s.rows('SELECT name FROM staff_users WHERE id=?', [
        s.session.id!,
      ]);
      if (generation != s.session.generation) return const AuthModel();
      return AuthModel(
        name: data.single['name'] as String,
        admin: s.session.admin,
      );
    }
    return AuthModel(
      first: (await s.rows('SELECT id FROM staff_users LIMIT 1')).isEmpty,
    );
  }

  Future<AuthModel> logout() async {
    final actor = s.session.id;
    s.session.clear();
    try {
      if (actor != null) await s.log('logout', 'تسجيل خروج', actor: actor);
    } catch (_) {
      return const AuthModel(auditFailed: true);
    }
    return const AuthModel();
  }

  Future<AuthModel> createManager(String name, String password) =>
      s.session.authenticate(() async {
        final generation = s.session.generation;
        await s.init();
        final session = s.session;
        final hash = await protect(password);
        await s.db.transaction(() async {
          if ((await s.rows('SELECT id FROM staff_users LIMIT 1')).isNotEmpty) {
            throw const StaffError('تم إعداد المدير بالفعل');
          }
          await s.sql(
            'INSERT INTO staff_users(id,name,secret,role) VALUES(1,?,?,1)',
            [name, hash],
          );
          await s.log('setup', 'إنشاء أول مدير', actor: 1);
        });
        if (session.generation != generation) return const AuthModel();
        session.set(1, 1, true, []);

        return AuthModel(name: name, admin: true);
      });
  Future<AuthModel> login(
    String name,
    String password,
  ) => s.session.authenticate(() async {
    final generation = s.session.generation;
    await s.init();
    final session = s.session;
    const denied = StaffError('تحقق من بيانات الدخول أو حاول لاحقًا');
    final found = await s.rows('SELECT * FROM staff_users WHERE name=?', [
      name,
    ]);
    final u = found.firstOrNull;
    final now = DateTime.now().millisecondsSinceEpoch;
    if (u == null || u['active'] != 1 || (u['until_ms'] as int) > now) {
      await s.log('denied', 'دخول مرفوض', actor: u?['id'] as int?);
      throw denied;
    }
    final id = u['id'] as int;
    final ok = await matches(password, u['secret'] as String);
    final accepted = await s.db.transaction(() async {
      final current = await s.rows(
        'SELECT * FROM staff_users WHERE id=? AND active=1 AND rev=? AND until_ms<=?',
        [id, u['rev'] as int, now],
      );
      if (current.isEmpty) return false;
      if (!ok) {
        final n = (current.first['fails'] as int) + 1;
        await s.sql('UPDATE staff_users SET fails=?,until_ms=? WHERE id=?', [
          n >= 5 ? 0 : n,
          n >= 5 ? now + 300000 : 0,
          id,
        ]);
        await s.log('denied', 'فشل تسجيل الدخول', actor: id);
        return false;
      }
      await s.sql('UPDATE staff_users SET fails=0,until_ms=0 WHERE id=?', [id]);
      await s.log('login', 'تسجيل دخول', actor: id);
      return true;
    });
    if (!accepted) throw denied;

    if (session.generation != generation) return const AuthModel();
    session.set(id, u['rev'] as int, false, []);
    try {
      return await status();
    } catch (_) {
      session.clear();
      rethrow;
    }
  });
  Future<AuthModel> changePassword(String password, String next) async {
    final session = s.session;
    if (!await s.refresh()) throw const StaffError('سجّل الدخول');
    final id = session.id!;
    final rev = session.revision;
    final u = (await s.rows('SELECT secret FROM staff_users WHERE id=?', [
      id,
    ])).single;
    if (!await matches(password, u['secret'] as String)) {
      throw const StaffError('كلمة المرور الحالية غير صحيحة');
    }
    final hash = await protect(next);
    await s.db.transaction(() async {
      if (!await s.refresh() || session.id != id || session.revision != rev) {
        throw const StaffError('أعد تسجيل الدخول');
      }
      await s.sql('UPDATE staff_users SET secret=?,rev=rev+1 WHERE id=?', [
        hash,
        id,
      ]);
      await s.log('password', 'تغيير كلمة المرور');
    });
    session.clear();
    return const AuthModel();
  }
}
