import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';
import '../../../utils/sale_posting.dart';
import '../../tables/pos/cash_movements_table.dart';
import '../../tables/pos/cash_registers_table.dart';
import '../../tables/pos/cashier_shifts_table.dart';
import '../../tables/pos/pos_settings_table.dart';
import '../../tables/pos/pos_terminals_table.dart';

part 'cashier_shifts_dao.g.dart';

typedef ShiftDeskRow = ({
  CashRegisterDb box,
  PosTerminalDb device,
  StoreDb store,
  PosSettingDb? rules,
});

@DriftAccessor(
  tables: [
    CashierShifts,
    CashRegisters,
    PosTerminals,
    PosSettings,
    CashMovements,
  ],
)
@lazySingleton
class CashierShiftsDao extends DatabaseAccessor<AppDatabase>
    with _$CashierShiftsDaoMixin {
  CashierShiftsDao(super.db);

  Future<
    ({
      List<ShiftDeskRow> rows,
      PosTerminalDb? local,
      StoreDb? store,
      bool hasStore,
      bool hasTerminal,
    })
  >
  readShiftContext(String? id) => transaction(() async {
    final stores = attachedDatabase.stores;
    final local = id == null || id.isEmpty
        ? null
        : await (select(
            posTerminals,
          )..where((t) => t.deviceId.equals(id))).getSingleOrNull();
    final store = local == null
        ? null
        : await (attachedDatabase.select(
            stores,
          )..where((s) => s.id.equals(local.storeId))).getSingleOrNull();
    final hasStore =
        store?.isActive == true ||
        await (attachedDatabase.select(stores)
                  ..where((s) => s.isActive.equals(true))
                  ..limit(1))
                .getSingleOrNull() !=
            null;
    final hasTerminal =
        local != null ||
        await (select(posTerminals)..limit(1)).getSingleOrNull() != null;
    return (
      rows: await readDeskRows(),
      local: local,
      store: store,
      hasStore: hasStore,
      hasTerminal: hasTerminal,
    );
  });

  /// Include historical desks for the shift ledger. Availability is checked separately.
  Future<List<ShiftDeskRow>> readDeskRows() async {
    final stores = attachedDatabase.stores;
    final query = select(cashRegisters).join([
      innerJoin(
        posTerminals,
        posTerminals.id.equalsExp(cashRegisters.terminalId),
      ),
      innerJoin(stores, stores.id.equalsExp(cashRegisters.storeId)),
      leftOuterJoin(
        posSettings,
        posSettings.terminalId.equalsExp(posTerminals.id) &
            posSettings.storeId.equalsExp(stores.id),
      ),
    ])..orderBy([OrderingTerm.asc(cashRegisters.id)]);
    return query
        .map(
          (row) => (
            box: row.readTable(cashRegisters),
            device: row.readTable(posTerminals),
            store: row.readTable(stores),
            rules: row.readTableOrNull(posSettings),
          ),
        )
        .get();
  }

  SimpleSelectStatement<CashierShifts, CashierShiftDb> _filtered({
    int? registerId,
    int? terminalId,
    int? cashierId,
    String? status,
    DateTime? from,
    DateTime? to,
  }) {
    final query = select(cashierShifts);
    if (registerId != null) {
      query.where((t) => t.registerId.equals(registerId));
    }
    if (terminalId != null) {
      query.where((t) => t.terminalId.equals(terminalId));
    }
    if (cashierId != null) {
      query.where((t) => t.cashierId.equals(cashierId));
    }
    if (status != null) {
      query.where((t) => t.status.equals(status));
    }
    if (from != null) {
      query.where((t) => t.openedAt.isBiggerOrEqualValue(from));
    }
    if (to != null) {
      query.where((t) => t.openedAt.isSmallerOrEqualValue(to));
    }
    query.orderBy([
      (t) => OrderingTerm.desc(t.openedAt),
      (t) => OrderingTerm.desc(t.id),
    ]);
    return query;
  }

  Future<List<CashierShiftDb>> getShifts({
    int? registerId,
    int? terminalId,
    int? cashierId,
    String? status,
    DateTime? from,
    DateTime? to,
  }) => _filtered(
    registerId: registerId,
    terminalId: terminalId,
    cashierId: cashierId,
    status: status,
    from: from,
    to: to,
  ).get();

  Stream<List<CashierShiftDb>> watchShifts({
    int? registerId,
    int? terminalId,
    int? cashierId,
    String? status,
    DateTime? from,
    DateTime? to,
  }) => _filtered(
    registerId: registerId,
    terminalId: terminalId,
    cashierId: cashierId,
    status: status,
    from: from,
    to: to,
  ).watch();

  Future<CashierShiftDb?> getShiftById(int id) {
    return (select(
      cashierShifts,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<CashierShiftDb?> getOpenShiftForRegister(int registerId) {
    return (select(cashierShifts)
          ..where(
            (t) => t.registerId.equals(registerId) & t.status.equals('open'),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.openedAt)])
          ..limit(1))
        .getSingleOrNull();
  }

  /// يفتح وردية مع التحقق من تطابق الصندوق والجهاز.
  /// allowMultipleShifts في PosSettings هو الذي يحدد سياسة تعدد الورديات.
  Future<int> openShift({
    required String installationId,
    required int registerId,
    required int terminalId,
    required int cashierId,
    required String shiftNumber,
    required double openingCash,
    int? openedBy,
    String? openingNote,
  }) {
    return transaction(() async {
      if (cashierId <= 0) throw StateError('رقم الكاشير غير صالح');
      final db = attachedDatabase;
      final openingUnits = millimes(openingCash);

      final register = await (select(
        cashRegisters,
      )..where((t) => t.id.equals(registerId))).getSingleOrNull();
      if (register == null) {
        throw StateError('الصندوق غير موجود.');
      }
      if (!register.isActive) {
        throw StateError('لا يمكن فتح وردية لصندوق غير نشط.');
      }
      if (register.terminalId != terminalId) {
        throw StateError('الصندوق لا يتبع جهاز نقطة البيع المحدد.');
      }

      final terminal = await (select(
        posTerminals,
      )..where((t) => t.id.equals(terminalId))).getSingleOrNull();
      if (terminal == null || !terminal.isActive) {
        throw StateError('جهاز نقطة البيع غير موجود أو غير نشط.');
      }

      if (installationId.trim().isEmpty ||
          terminal.deviceId != installationId) {
        throw StateError(
          'نقطة البيع لا تطابق الجهاز الحالي. حدّث بيانات الورديات.',
        );
      }
      final store = await (db.select(
        db.stores,
      )..where((s) => s.id.equals(register.storeId))).getSingleOrNull();
      if (store == null || !store.isActive || terminal.storeId != store.id) {
        throw StateError('راجع المخزن المرتبط بالجهاز والصندوق');
      }
      final settings =
          await (select(posSettings)..where(
                (t) =>
                    t.terminalId.equals(terminalId) &
                    t.storeId.equals(store.id),
              ))
              .getSingleOrNull();
      final allowMultiple = settings?.allowMultipleShifts ?? false;

      if (!allowMultiple) {
        final openShift = await getOpenShiftForRegister(registerId);
        if (openShift != null) {
          throw StateError('يوجد بالفعل وردية مفتوحة لهذا الصندوق.');
        }
      }

      var number = shiftNumber.trim();
      if (number.isEmpty) {
        const key = 'pos.cashier.shift.v1';
        await db
            .into(db.numberSequences)
            .insert(
              NumberSequencesCompanion.insert(
                sequenceKey: key,
                name: 'ترقيم ورديات الكاشير',
                prefix: const Value('SH-'),
              ),
              mode: InsertMode.insertOrIgnore,
            );
        final sequence = await db.numberSequencesDao.getByKey(key);
        if (sequence == null ||
            !sequence.isActive ||
            sequence.startValue <= 0 ||
            sequence.paddingLength > 32) {
          throw StateError('راجع تسلسل أرقام الورديات');
        }
        number = await db.numberSequencesDao.generateNextNumber(key);
        if (number.length > 40) throw StateError('رقم الوردية طويل جدًا');
        // A number may already exist from an earlier manually numbered shift.
        while (await (select(cashierShifts)
                  ..where((row) => row.shiftNumber.equals(number)))
                .getSingleOrNull() !=
            null) {
          number = await db.numberSequencesDao.generateNextNumber(key);
        }
      }
      if (number.length > 40) throw StateError('رقم الوردية طويل جدًا');
      final duplicateNumber = await (select(
        cashierShifts,
      )..where((t) => t.shiftNumber.equals(number))).getSingleOrNull();
      if (duplicateNumber != null) {
        throw StateError('رقم الوردية مستخدم مسبقاً.');
      }

      return into(cashierShifts).insert(
        CashierShiftsCompanion.insert(
          registerId: registerId,
          terminalId: terminalId,
          cashierId: cashierId,
          shiftNumber: number,
          openingCash: Value(openingUnits / 1000),
          openedBy: Value(openedBy),
          openingNote: Value(openingNote),
          status: const Value('open'),
        ),
      );
    });
  }

  /// إغلاق الوردية وحساب الرصيد المتوقع والفرق.
  /// الحركات adjustment لا تدخل في الحساب تلقائياً؛ سجل التسوية كـ cash_in أو cash_out.
  Future<CashierShiftDb> closeShift({
    required int shiftId,
    required double? countedCash,
    int? closedBy,
    String? closingNote,
  }) {
    return transaction(() async {
      final countedUnits = countedCash == null ? null : millimes(countedCash);

      final shift = await (select(
        cashierShifts,
      )..where((t) => t.id.equals(shiftId))).getSingleOrNull();

      if (shift == null) {
        throw StateError('الوردية غير موجودة.');
      }
      if (shift.status != 'open') {
        throw StateError('لا يمكن إغلاق وردية ليست مفتوحة.');
      }

      final register = await (select(cashRegisters)
            ..where((row) => row.id.equals(shift.registerId)))
          .getSingleOrNull();
      if (register == null || register.terminalId != shift.terminalId) {
        throw StateError('راجع ارتباط الصندوق بجهاز الوردية قبل الإغلاق');
      }
      final rules = await (select(posSettings)
            ..where((p) => p.terminalId.equals(shift.terminalId) &
                p.storeId.equals(register.storeId)))
          .getSingleOrNull();
      if (countedUnits == null && (rules?.requireClosingCount ?? true)) {
        throw StateError('عد النقدية مطلوب قبل الإغلاق');
      }
      final net = await attachedDatabase.cashMovementsDao.netMillimes(shiftId);
      final expectedUnits = millimes(shift.openingCash) + net;
      final expectedCash = expectedUnits / 1000;
      final difference = countedUnits == null
          ? null
          : (countedUnits - expectedUnits) / 1000;

      await (update(cashierShifts)..where((t) => t.id.equals(shiftId))).write(
        CashierShiftsCompanion(
          status: const Value('closed'),
          closedAt: Value(DateTime.now()),
          expectedCash: Value(expectedCash),
          countedCash: Value(countedUnits == null ? null : countedUnits / 1000),
          cashDifference: Value(difference),
          closedBy: Value(closedBy),
          closingNote: Value(closingNote),
          updatedAt: Value(DateTime.now()),
        ),
      );

      return (select(
        cashierShifts,
      )..where((t) => t.id.equals(shiftId))).getSingle();
    });
  }

  Future<int> cancelShift({required int shiftId, required String reason}) {
    return transaction(() async {
      final shift = await (select(
        cashierShifts,
      )..where((t) => t.id.equals(shiftId))).getSingleOrNull();
      if (shift == null) {
        throw StateError('الوردية غير موجودة.');
      }
      if (shift.status != 'open') {
        throw StateError('يمكن إلغاء الورديات المفتوحة فقط.');
      }

      if (reason.trim().isEmpty) throw StateError('سبب الإلغاء مطلوب');
      final db = attachedDatabase;
      final cash =
          await (select(cashMovements)
                ..where((m) => m.shiftId.equals(shiftId))
                ..limit(1))
              .getSingleOrNull();
      final held =
          await (db.select(db.posHeldSales)
                ..where((h) => h.shiftId.equals(shiftId))
                ..limit(1))
              .getSingleOrNull();
      // Older counter invoices have the exact S-<shiftId>- prefix and no shift FK.
      final sale =
          await (db.select(db.sales)
                ..where((s) => s.invoiceNumber.like('S-$shiftId-%'))
                ..limit(1))
              .getSingleOrNull();
      if (cash != null || held != null || sale != null) {
        throw StateError(
          'الوردية مرتبطة بعمليات. راجعها ثم أغلقها بدل الإلغاء',
        );
      }
      return (update(cashierShifts)..where((t) => t.id.equals(shiftId))).write(
        CashierShiftsCompanion(
          status: const Value('cancelled'),
          closedAt: Value(DateTime.now()),
          cancellationReason: Value(reason.trim()),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }
}
