import 'dart:io';
import 'dart:isolate';
import 'package:path_provider/path_provider.dart';
import '../../../backup/data/datasources/google_auth_datasource.dart';
import '../../../backup/data/datasources/local_backup_datasource.dart';
import '../../../backup/data/models/backup_manifest.dart';
// ignore: depend_on_referenced_packages
import 'package:archive/archive_io.dart' show Archive, ArchiveFile, ZipEncoder;

// Already resolved by drift in this project's pubspec.lock.
// ignore: depend_on_referenced_packages
import 'package:sqlite3/sqlite3.dart' as sqlite;

import '../../../auth/data/datasources/passwords.dart' show matches;

import '../../domain/entities/workspace.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;

import '../../../../core/constants/app_constants.dart';
import '../../../../core/staff/staff_store.dart';
import '../../../backup/data/datasources/backup_database_source.dart';
import '../../../developer/domain/entities/developer_license.dart';
import '../../../developer/domain/usecases/developer_guard.dart';

// Explicit allowlist, children first. Never use clearAllData for this operation.
const _allBusiness = <String>[
  'refund_records', 'return_items', 'returns', 'customer_payment_allocations',
  'customer_payments', 'coupon_usages', 'coupons', 'discount_rules',
  'sale_taxes', 'sale_payments', 'sale_items', 'sales',
  'pos_held_sale_items', 'pos_held_sales', 'cash_movements', 'cashier_shifts',
  'purchase_receipt_items', 'purchase_receipts', 'purchase_payments',
  'purchase_items', 'purchase_orders', 'supplier_products',
  'stock_transfer_items', 'stock_transfers', 'stock_count_items', 'stock_counts',
  'stock_adjustment_items', 'stock_adjustments', 'stock_movements',
  'product_stocks', 'price_list_items', 'price_lists', 'product_taxes',
  'product_barcodes', 'product_images', 'product_units', 'products',
  'brands', 'categories', 'expenses', 'customer_transactions',
  'supplier_transactions', 'journal_entry_lines', 'journal_entries',
  'customers', 'suppliers',
];

const _guard = 'protect_posted_entries';
const _developer = bool.fromEnvironment('DEVELOPER_BUILD');
const _name = _developer ? 'grocery_pos_developer_test' : 'grocery_pos';

const _keepParties = {'customers', 'suppliers'};
const _ownerOnly = [
  'pos_settings','cash_registers','pos_terminals','stores','expense_categories',
  'payment_methods','taxes','accounts','number_sequences','sync_logs','sync_queue',
  'device_registrations','reference_test_children','reference_test_parents',
  'audit_logs','staff_grants','staff_users','staff_roles',
];

@injectable
class ResetSource {
  final StaffStore staff;
  final DeveloperGuard developer;
  final LocalBackupDataSource local;
  final BackupDatabaseSource backup;
  final GoogleAuthDataSource cloud;
  ResetSource(this.staff,this.developer,this.local,this.backup,this.cloud);
  Future<ResetReport> inspectReset() async {
    if (!_developer || !await staff.refresh() || !staff.session.admin) {
      throw LaunchIssue.access;
    }
    final active = await backup.activeFile();
    if (!identical(staff.db,backup.db) || p.basename(active.path) != '$_name.sqlite') {
      throw LaunchIssue.changed;
    }
    final row = (await staff.rows('''SELECT (SELECT count(*) FROM products) AS products,
      (SELECT count(*) FROM stores) AS stores,
      (SELECT count(*) FROM staff_users) AS staff,
      (SELECT count(*) FROM cashier_shifts WHERE status='open') AS shifts,
      (SELECT count(*) FROM sync_queue WHERE synced_at IS NULL) AS pending,
      (SELECT max(created_at) FROM audit_logs WHERE action='ownership_reset') AS last_reset,
      EXISTS(SELECT 1 FROM sqlite_master WHERE type='trigger' AND name='protect_posted_entries') AS protection''')).single;
    final version = (await staff.rows('PRAGMA user_version')).single.values.single;
    final fk = (await staff.rows('PRAGMA foreign_keys')).single.values.single;
    return (products:row['products'] as int, stores:row['stores'] as int,
      staff:row['staff'] as int, shifts:row['shifts'] as int,
      pending:row['pending'] as int, lastReset:row['last_reset'] as int?,
      protection:row['protection']==1,versionOk:version==14,relations:fk==1);
  }
  Future<void> _authorize(StaffStore staff, String password) async {
  if (AppConstants.databaseName != _name ||
      !await staff.refresh() || !staff.session.admin) {
    throw const ResetFailure('التصفير متاح لمدير النظام فقط.');
  }
  if (_developer) {
    final rights = await developer.access();
    if (!rights.contains(Permission.dashboard) ||
        !rights.contains(Permission.database)) {
      throw const ResetFailure('يلزم تفعيل المطوّر بصلاحية قاعدة البيانات.');
    }
  } else if (!await staff.db.authorizeSale()) {
    throw const ResetFailure('تحقق من تفعيل نسخة العميل قبل التصفير.');
  }
  final id = staff.session.id!;
  final rev = staff.session.revision;
  const denied = ResetFailure('تحقق من كلمة مرور المدير أو حاول لاحقًا.');
  final now = DateTime.now().millisecondsSinceEpoch;
  const query = 'SELECT secret, fails FROM staff_users WHERE id=? AND rev=? '
      'AND role=1 AND active=1 AND until_ms<=?';
  final user = await staff.rows(query, [id, rev, now]);
  if (user.isEmpty) throw denied;
  final secret = user.single['secret'] as String;
  final ok = await matches(password, secret);
  final accepted = await staff.managed(() async {
    final current = await staff.rows(query, [id, rev, now]);
    if (current.isEmpty || current.single['secret'] != secret ||
        staff.session.id != id || staff.session.revision != rev) {
      return false;
    }
    final n = ok ? 0 : (current.single['fails'] as int) + 1;
    await staff.sql('UPDATE staff_users SET fails=?,until_ms=? WHERE id=?',
        [n >= 5 ? 0 : n, n >= 5 ? now + 300000 : 0, id]);
    if (!ok) await staff.log('denied', 'رفض محاولة تصفير البيانات');
    return ok;
  });
  if (!accepted) throw denied;
}

static Future<bool> _verifyFile(String path) => Isolate.run(() => _validCopy(path));

static bool _validCopy(String path) {
  final snapshot = sqlite.sqlite3.open(path, mode: sqlite.OpenMode.readOnly);
  try {
    return snapshot.select('PRAGMA integrity_check').single.values.first == 'ok' &&
        snapshot.select('PRAGMA user_version').single.values.first == 14 &&
        snapshot.select('SELECT 1 FROM staff_users WHERE role=1 LIMIT 1').isNotEmpty &&
        snapshot.select("SELECT 1 FROM sqlite_master WHERE type='trigger' "
            "AND name='protect_posted_entries'").isNotEmpty;
  } finally {
    snapshot.dispose();
  }
}

// A restored copy in the other edition may refer to the same managed image.
static Set<String> _otherImages(String path) {
  final db = sqlite.sqlite3.open(path, mode: sqlite.OpenMode.readOnly);
  try {
    final names = <String>{};
    for (final table in ['product_images','brands','categories','customers','suppliers']) {
      for (final row in db.select('SELECT image_path FROM "$table" WHERE image_path IS NOT NULL')) {
        final name = p.basename((row['image_path'] as String).replaceAll('\\', '/'));
        names.add(name.toLowerCase());
        names.add('thumb_${name.toLowerCase()}');
      }
    }
    return names;
  } finally {
    db.dispose();
  }
}

static Future<Set<String>> _sharedImages(File active) async {
  final other = p.join(active.parent.path,
      _developer ? 'grocery_pos.sqlite' : 'grocery_pos_developer_test.sqlite');
  if (!await File(other).exists()) return <String>{};
  try {
    return await Isolate.run(() => _otherImages(other));
  } catch (_) {
    throw const ResetFailure('تعذّر فحص الصور المشتركة. أغلق النسخة الأخرى وأعد المحاولة.');
  }
}

// Only copy and remove app-managed image files referenced by this database.
Future<Map<String, File>> _media(StaffStore staff, {bool partiesOnly = false}) async {
  final root = await (await getApplicationSupportDirectory()).resolveSymbolicLinks();
  final files = <String, File>{};
  Future<void> add(String path) async {
    final full = p.normalize(path);
    if (!p.isWithin(root, full) ||
        await FileSystemEntity.type(full, followLinks: false) != FileSystemEntityType.file) {
      return;
    }
    final file = File(full);
    final real = await file.resolveSymbolicLinks();
    if (!p.equals(real, full)) return;
    final relative = p.split(p.relative(full, from: root));
    if (relative.length == 2 && relative.first == 'product_media' &&
        RegExp(r'^(thumb_)?[0-9a-f-]{36}\.jpg$').hasMatch(relative.last) ||
        relative.length == 3 && relative.first == 'images' &&
        RegExp(r'^[0-9]{13,20}\.[a-zA-Z0-9]{1,8}$').hasMatch(relative.last)) {
      files[relative.join('/')] = file;
    }
  }

  for (final table in ['product_images','brands','categories','customers','suppliers']) {
    if (partiesOnly && !_keepParties.contains(table)) continue;
    for (final row in await staff.rows('SELECT image_path FROM "$table" WHERE image_path IS NOT NULL')) {
      final path = row['image_path'] as String;
      if (path.startsWith('product_media/')) {
        final name = p.basename(path);
        await add(p.join(root, 'product_media', name));
        await add(p.join(root, 'product_media', 'thumb_$name'));
      } else if (p.isAbsolute(path)) {
        await add(path);
      }
    }
  }
  return files;
}

Future<String> _export(BackupDatabaseSource source, Directory folder,
    Map<String, File> media) async {
  final temp = await (await getTemporaryDirectory()).createTemp('store_export_');
  try {
    final snapshot = await source.snapshot(temp, 'before_reset');
    final bytes = await snapshot.readAsBytes();
    const filename = '$_name.sqlite';
    final manifest = BackupManifest(
      schemaVersion: source.version, filename: filename, bytes: bytes.length,
    ).encode(appVersion: await source.appVersion(),
        platform: Platform.operatingSystem, time: DateTime.now());
    final archive = Archive()
      ..addFile(ArchiveFile(filename, bytes.length, bytes))
      ..addFile(ArchiveFile('manifest.json', manifest.length, manifest));
    for (final entry in media.entries) {
      final data = await entry.value.readAsBytes();
      archive.addFile(ArchiveFile(entry.key, data.length, data));
    }
    final file = File(p.join(folder.path,
        '${_name}_before_reset_${DateTime.now().microsecondsSinceEpoch}.zip'));
    await file.create(exclusive: true);
    await file.writeAsBytes(ZipEncoder().encode(archive), flush: true);
    final check = await local.extract(
      file, maxVersion: source.version, folder: temp);
    if (!await _verifyFile(check.database.path)) {
      throw const ResetFailure('لم تجتز النسخة الاحتياطية فحص السلامة. أُلغي التصفير.');
    }
    return file.path;
  } finally {
    await temp.delete(recursive: true);
  }
}



Future<String> reset(String password, ResetKind mode, String path, bool english) async {
  final folder = Directory(path);
  final owner = mode == ResetKind.owner;
  final training = mode == ResetKind.training;
  if (training && !_developer) {
    throw const ResetFailure('مسح بيانات التجربة متاح في قاعدة المطوّر فقط.');
  }
  final clearParties = owner || training;

  final actor = staff.session.id;
  final revision = staff.session.revision;
  await _authorize(staff, password);
  final db = staff.db;

  final active = await backup.activeFile();
  if (!identical(db, backup.db) || db.schemaVersion != 14 ||
      p.basename(active.path) != '$_name.sqlite') {
    throw const ResetFailure('توقفت العملية. قاعدة البيانات أو إصدارها غير مطابق.');
  }
  Future<int> scalar(String sql) async =>
      (await db.customSelect(sql).getSingle()).data.values.single as int;
  Future<String> trigger() async => (await db.customSelect(
    "SELECT sql FROM sqlite_master WHERE type='trigger' "
    "AND name='$_guard' AND tbl_name='journal_entries'",
  ).getSingle()).read<String>('sql');

  Future<void> check() async {
    if (await scalar('PRAGMA foreign_keys') != 1 ||
        await scalar('PRAGMA user_version') != 14) {
      throw const ResetFailure('تعذّر التحقق من بنية القاعدة وحماية العلاقات.');
    }
    if (await scalar("SELECT count(*) FROM cashier_shifts WHERE status='open'") > 0) {
      throw const ResetFailure('أغلق الوردية المفتوحة أولًا.');
    }
    if (await scalar('SELECT count(*) FROM sync_queue WHERE synced_at IS NULL') > 0) {
      throw const ResetFailure('توجد عمليات لم تتم مزامنتها. أوقفنا التصفير لحمايتها.');
    }
  }

  await check();
  if ((await db.customSelect('PRAGMA quick_check').getSingle())
          .data.values.single != 'ok') {
    throw const ResetFailure('تعذّر التحقق من سلامة قاعدة البيانات.');
  }
  if (owner && await cloud.isConnected()) {
    throw const ResetFailure('افصل حساب Google Drive من النسخ الاحتياطي أولًا.');
  }
  final targets = [
    for (final table in _allBusiness)
      if (clearParties || !_keepParties.contains(table)) table,
    if (owner) ..._ownerOnly,
  ];
  final version = await scalar('PRAGMA data_version');
  final changes = await scalar('SELECT total_changes()');
  final media = await _media(staff);
  final retained = clearParties ? <String>{} :
      (await _media(staff, partiesOnly: true)).keys.map((k) => k.toLowerCase()).toSet();
  final shared = media.isNotEmpty ? await _sharedImages(active) : <String>{};
  final copyPath = await _export(backup, folder, media);
  await staff.managed(() async {
    if (staff.session.id != actor || staff.session.revision != revision) {
      throw const ResetFailure('تغيّرت جلسة المدير. أعد تسجيل الدخول.');
    }
    if (await scalar('PRAGMA data_version') != version ||
        await scalar('SELECT total_changes()') != changes) {
      throw const ResetFailure('تغيّرت البيانات أثناء النسخ. أوقف العمليات الأخرى وأعد المحاولة.');
    }
    await check();
    if (owner) {
      final names = await staff.rows(
          "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'");
      for (final row in names) {
        final name = row['name'] as String;
        if (targets.contains(name) ||
            const {'local_licenses','activated_devices','android_metadata'}.contains(name)) {
          continue;
        }
        if (RegExp(r'^legacy_(stock_movements|returns|return_items)(_[0-9]+)?$').hasMatch(name)) {
          targets.add(name);
        } else {
          throw ResetFailure('جدول غير معروف: $name. أوقفنا التهيئة لمراجعته.');
        }
      }
    }
    final original = await trigger();
    if (!original.contains('BEFORE DELETE ON journal_entries') ||
        !original.contains("OLD.status IN ('posted','reversed')") ||
        !original.contains('RAISE(ABORT')) {
      throw const ResetFailure('تغيّرت حماية القيود. لم نبدأ الحذف.');
    }
    // All DDL and DML stay inside StaffStore.managed's single transaction.
    for (final table in targets) {
      if (table == 'customer_transactions' || table == 'supplier_transactions') {
        await staff.sql('UPDATE "$table" SET reversed_transaction_id = NULL '
            'WHERE reversed_transaction_id IS NOT NULL');
      }
      if (table == 'journal_entries') {
        await staff.sql('DROP TRIGGER main.$_guard');
        await staff.sql('DELETE FROM main.journal_entries');
        await staff.sql(original);
        if (await trigger() != original) throw const ResetFailure('تعذرت إعادة الحماية.');
      } else {
        await staff.sql('DELETE FROM main."$table"');
      }
    }
    for (final table in targets) {
      if (await scalar('SELECT EXISTS(SELECT 1 FROM main."$table")') != 0) {
        throw const ResetFailure('لم يكتمل التصفير. تم إلغاء التغييرات.');
      }
    }
    if ((await staff.rows('PRAGMA foreign_key_check')).isNotEmpty) {
      throw const ResetFailure('فشل التحقق من العلاقات. تم التراجع عن التصفير.');
    }
    if (owner) {
      await staff.sql("INSERT INTO staff_roles(id,name) VALUES(1,'مدير النظام')");
      await staff.sql('INSERT INTO audit_logs(action,entity_type,description,created_at) '
          "VALUES('ownership_reset','system','تهيئة لمالك جديد',CAST(strftime('%s','now') AS INTEGER))");
    } else if (training) {
      await staff.log('training_reset', 'مسح بيانات التجربة بما فيها المنتجات والأطراف');
    } else {
      await staff.sql('UPDATE customers SET opening_balance=0,current_balance=0,'
          'loyalty_points=0,last_sale_at=NULL,last_payment_at=NULL');
      await staff.sql('UPDATE suppliers SET opening_balance=0,current_balance=0,'
          'last_purchase_at=NULL,last_payment_at=NULL');
      await staff.log('activity_reset', 'تصفير النشاط وحذف المنتجات');
    }
  });
  if (owner) staff.session.clear();
  db.markTablesUpdated(db.allTables.toSet());
  var failed = 0;
  var kept = 0;
  for (final entry in media.entries) {
    if (retained.contains(entry.key.toLowerCase())) continue;
    if (shared.contains(p.basename(entry.value.path).toLowerCase())) {
      kept++;
      continue;
    }
    try {
      if (await entry.value.exists()) await entry.value.delete();
    } on FileSystemException {
      failed++;
    }
  }
  return [
    copyPath,
    if (failed > 0) english ? 'Could not delete $failed image files. Review them before handover.' : 'تعذّر حذف $failed من ملفات الصور. راجعها قبل التسليم.',
    if (kept > 0) english ? '$kept images are shared with the other edition. Review before handover.' : 'بقيت $kept صور مشتركة مع النسخة الأخرى. راجعها قبل التسليم.',
  ].join('\n');
}

}
