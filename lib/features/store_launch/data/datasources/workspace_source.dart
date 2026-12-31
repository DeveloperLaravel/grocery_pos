import 'package:injectable/injectable.dart';
import '../../../../core/staff/staff_store.dart';
import '../../../../core/utils/sale_posting.dart';
import '../../../pos/terminals/data/repositories/pos_installation.dart';
import '../../domain/entities/workspace.dart';
import '../models/workspace_model.dart';

@lazySingleton
class WorkspaceSource {
  final StaffStore staff;
  final PosInstallation installation;
  WorkspaceSource(this.staff, this.installation);

  bool get manager => staff.session.admin;
  Future<bool> isEmpty() async =>
      (await staff.rows(_counts)).single['configured'] == 0;

  static const _counts = '''
    SELECT (EXISTS(SELECT 1 FROM stores) OR EXISTS(SELECT 1 FROM pos_terminals)
      OR EXISTS(SELECT 1 FROM cash_registers)) AS configured,
      EXISTS(SELECT 1 FROM products) AS products,
      EXISTS(SELECT 1 FROM product_stocks WHERE quantity>0) AS stock,
      EXISTS(SELECT 1 FROM sales) AS sold
  ''';
  static const _desks = '''
    SELECT r.id,r.name,r.terminal_id,
      (SELECT max(h.id) FROM cashier_shifts h WHERE h.register_id=r.id
        AND h.status='open' AND h.terminal_id=t.id AND h.cashier_id=?) AS mine,
      NOT EXISTS(SELECT 1 FROM pos_settings ps WHERE ps.terminal_id=t.id
        AND ps.store_id=s.id AND ps.allow_multiple_shifts=1)
        AND EXISTS(SELECT 1 FROM cashier_shifts h WHERE h.register_id=r.id
        AND h.status='open') AS taken
    FROM cash_registers r JOIN pos_terminals t ON t.id=r.terminal_id
    JOIN stores s ON s.id=t.store_id AND r.store_id=s.id
    WHERE t.device_id=? AND t.is_active=1 AND r.is_active=1 AND s.is_active=1
    ORDER BY r.is_default DESC,r.id
  ''';
  Future<WorkspaceModel> read() => staff.db.transaction(() async {
    if (!await staff.refresh()) throw LaunchIssue.access;
    final session = staff.session;
    final id = session.id!;
    final canSell = session.allows('/pos');
    final device = installation.currentId;
    return (
      actor:id, admin:session.admin, sell:canSell,
      counts:(await staff.rows(_counts)).single,
      terminals:session.admin ? await staff.rows('''
        SELECT t.id,t.store_id,t.name,t.terminal_code,s.name AS site
        FROM pos_terminals t JOIN stores s ON s.id=t.store_id
        WHERE t.is_active=1 AND s.is_active=1 ORDER BY t.is_default DESC,t.name
      ''') : const <DbRow>[],
      desks:canSell && device!=null ? await staff.rows(_desks,[id,device]) : const <DbRow>[],
    );
  });

  Future<void> create(Setup s,int actor) async {
    if (!manager || staff.session.id!=actor) throw LaunchIssue.access;
    final device = await installation.installationId();
    await staff.managed(() async {
      if (staff.session.id!=actor) throw LaunchIssue.access;
      if ((await staff.rows(_counts)).single['configured']!=0) throw LaunchIssue.changed;
      await staff.sql('INSERT INTO stores(store_code,name,phone,address,is_main,is_active) VALUES(?,?,?,?,1,1)',
        ['STR-001',s.name,s.phone,s.address]);
      final store = (await staff.rows("SELECT id FROM stores WHERE store_code='STR-001'")).single['id'] as int;
      await staff.sql('INSERT INTO pos_terminals(store_id,terminal_code,name,device_id,is_active,is_default) VALUES(?,?,?,?,1,1)',
        [store,'POS-001',s.terminal,device]);
      final terminal = (await staff.rows('SELECT id FROM pos_terminals WHERE device_id=?',[device])).single['id'] as int;
      await staff.sql('INSERT INTO cash_registers(terminal_id,store_id,register_code,name,is_active,is_default) VALUES(?,?,?,?,1,1)',
        [terminal,store,'REG-001',s.english?'Main drawer':'الصندوق الرئيسي']);
      await staff.sql('INSERT INTO pos_settings(terminal_id,store_id) VALUES(?,?)',[terminal,store]);
      for (final m in [('cash','نقدي','Cash'),('card','بطاقة','Card'),('bank_transfer','تحويل مصرفي','Bank transfer')]) {
        await staff.sql('''INSERT INTO payment_methods(code,name,type,is_default)
          SELECT ?,?,?,CASE WHEN ?='cash' AND NOT EXISTS(SELECT 1 FROM payment_methods WHERE is_default=1) THEN 1 ELSE 0 END
          WHERE NOT EXISTS(SELECT 1 FROM payment_methods WHERE type=? OR code=?)''',
          [m.$1,s.english?m.$3:m.$2,m.$1,m.$1,m.$1,m.$1]);
      }
      for (final account in TradeAccount.values) {
        final credit = account.type=='liability' || account.type=='revenue';
        await staff.sql('''INSERT INTO accounts(code,name,name_en,account_type,normal_balance)
          SELECT ?,?,?,?,? WHERE NOT EXISTS(SELECT 1 FROM accounts WHERE code=?)''',
          [account.code,account.label,account.name,account.type,credit?'credit':'debit',account.code]);
      }
      final ready = await staff.rows('''
        SELECT 1 FROM stores s JOIN pos_terminals t ON t.store_id=s.id
        JOIN cash_registers r ON r.terminal_id=t.id AND r.store_id=s.id
        JOIN pos_settings p ON p.terminal_id=t.id AND p.store_id=s.id
        WHERE s.id=? AND t.id=? AND t.device_id=? AND s.is_active=1
          AND t.is_active=1 AND r.is_active=1
      ''',[store,terminal,device]);
      if (ready.isEmpty) throw LaunchIssue.storage;
      await staff.log('store_setup','Initial store setup');
    });
    staff.db.markTablesUpdated(staff.db.allTables.toSet());
  }

  Future<int> enter(int actor,int register,int? expected,int? millis) =>
    staff.db.transaction(() async {
      if (!await staff.refresh() || !staff.session.allows('/pos') ||
          staff.session.id!=actor) {
        throw LaunchIssue.access;
      }
      final device = installation.currentId;
      if (device==null) throw LaunchIssue.missingDevice;
      final matches = (await staff.rows(_desks,[actor,device])).where((r)=>r['id']==register);
      if (matches.length!=1) throw LaunchIssue.changed;
      final row = matches.single;
      if (row['mine']!=expected) throw LaunchIssue.changed;
      if (expected!=null) return expected;
      if (row['taken']==1) throw LaunchIssue.busy;
      if (millis==null || millis<0) throw LaunchIssue.invalidCash;
      return staff.db.cashierShiftsDao.openShift(
        installationId:device, registerId:register, terminalId:row['terminal_id'] as int,
        cashierId:actor, openedBy:actor, shiftNumber:'', openingCash:millis/1000,
      );
    });
}
