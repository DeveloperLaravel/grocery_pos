import 'package:grocery_pos/features/pos/cashier_shifts/domain/repositories/shift_directory.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/read_shift_directory.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/data/datasources/shift_directory_source.dart';
import 'package:grocery_pos/features/pos/terminals/data/repositories/pos_installation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/data/datasources/cashier_shifts_local_data_source_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/data/repositories/drift_shift_directory.dart';

void main() {
  late AppDatabase db;
  late PosInstallation installation;
  late int terminal, register, store;
  setUp(() async {
    SharedPreferences.setMockInitialValues({PosInstallation.key: 'local'});
    installation = PosInstallation(await SharedPreferences.getInstance());
    db = AppDatabase.forTesting(NativeDatabase.memory());
    store = await db
        .into(db.stores)
        .insert(StoresCompanion.insert(name: 'Main'));
    terminal = await db
        .into(db.posTerminals)
        .insert(
          PosTerminalsCompanion.insert(
            storeId: store,
            terminalCode: 'T1',
            deviceId: const Value('local'),
            name: 'POS',
          ),
        );
    register = await db
        .into(db.cashRegisters)
        .insert(
          CashRegistersCompanion.insert(
            terminalId: terminal,
            storeId: store,
            registerCode: 'R1',
            name: 'Drawer',
          ),
        );
    await db
        .into(db.posSettings)
        .insert(
          PosSettingsCompanion.insert(terminalId: terminal, storeId: store),
        );
  });
  tearDown(() => db.close());
  Future<int> open([String number = '']) => db.cashierShiftsDao.openShift(
    installationId: 'local',
    registerId: register,
    terminalId: terminal,
    cashierId: 1,
    shiftNumber: number,
    openingCash: 200,
  );
  test('Opening a new shift preserves the closed drawer history', () async {
    final first = await open();
    final closed = await db.cashierShiftsDao.closeShift(
      shiftId: first, countedCash: 200, closedBy: 1,
    );
    final second = await open();
    final latest = await db.cashierShiftsDao.getShiftById(second);
    final previous = await db.cashierShiftsDao.getShiftById(first);
    expect(second, isNot(first));
    expect(previous?.status, 'closed');
    expect(previous?.closedAt, closed.closedAt);
    expect(previous?.countedCash, 200);
    expect(latest?.status, 'open');
    expect(latest?.registerId, register);
    expect(latest?.shiftNumber, isNot(closed.shiftNumber));
  });

  test('Automatic numbering and simultaneous opens', () async {
    final results = await Future.wait([
      for (var i = 0; i < 2; i++) open().onError<StateError>((_, _) => -1),
    ]);
    expect(results.where((id) => id > 0), hasLength(1));
    final first = await db.select(db.cashierShifts).getSingle();
    expect(first.shiftNumber, startsWith('SH-'));
    await db.cashierShiftsDao.closeShift(shiftId: first.id, countedCash: 200);
    await expectLater(open(first.shiftNumber), throwsStateError);
    final next = await open();
    expect(
      (await db.cashierShiftsDao.getShiftById(next))!.shiftNumber,
      isNot(first.shiftNumber),
    );
  });
  test('Cash in and out, required count and exact shortage', () async {
    final id = await open();
    for (final m in [('cash_in', 35.125), ('cash_out', 10.025)]) {
      await db
          .into(db.cashMovements)
          .insert(
            CashMovementsCompanion.insert(
              shiftId: id,
              registerId: register,
              movementNumber: m.$1,
              movementType: m.$1,
              amount: m.$2,
              reason: 'Test',
            ),
          );
    }
    await expectLater(
      db.cashierShiftsDao.cancelShift(shiftId: id, reason: 'cancel'),
      throwsStateError,
    );
    await expectLater(
      db.cashierShiftsDao.closeShift(shiftId: id, countedCash: null),
      throwsStateError,
    );
    final row = await db.cashierShiftsDao.closeShift(
      shiftId: id,
      countedCash: 225,
    );
    expect(row.expectedCash, 225.1);
    expect(row.cashDifference, -0.1);
    await expectLater(
      db.cashierShiftsDao.closeShift(shiftId: id, countedCash: 225),
      throwsStateError,
    );
  });
  test('Optional count does not fabricate a zero or difference', () async {
    await db
        .update(db.posSettings)
        .write(
          const PosSettingsCompanion(
            requireClosingCount: Value(false),
            allowMultipleShifts: Value(true),
          ),
        );
    final id = await open();
    await open();
    final row = await db.cashierShiftsDao.closeShift(
      shiftId: id,
      countedCash: null,
    );
    expect(row.expectedCash, 200);
    expect(row.countedCash, isNull);
    expect(row.cashDifference, isNull);
  });
  test('Directory and stale selection', () async {
    final directory = DriftShiftDirectory(
      ShiftDirectorySource(db.cashierShiftsDao, installation),
    );
    expect((await directory.inspect()).desks.single.store, 'Main');
    await db
        .update(db.stores)
        .write(const StoresCompanion(isActive: Value(false)));
    expect((await directory.inspect()).desks.where((x) => x.active), isEmpty);
    await expectLater(open(), throwsStateError);
  });
  test(
    'Cancellation records its own reason and filters apply to both queries',
    () async {
      final id = await open();
      await expectLater(
        db.cashierShiftsDao.cancelShift(shiftId: id, reason: ' '),
        throwsStateError,
      );
      await db.cashierShiftsDao.cancelShift(shiftId: id, reason: ' mistake ');
      final row = await db.cashierShiftsDao.getShiftById(id);
      expect(row!.cancellationReason, 'mistake');
      expect(row.closingNote, isNull);
      final from = DateTime.now().add(const Duration(days: 1));
      expect(await db.cashierShiftsDao.getShifts(from: from), isEmpty);
      expect(await db.cashierShiftsDao.watchShifts(from: from).first, isEmpty);
    },
  );

  test('Closed shift rejects a card sale before posting', () async {
    db.authorizeSale = () async => true;
    final id = await open();
    await db.cashierShiftsDao.closeShift(shiftId: id, countedCash: 200);
    final product = await db
        .into(db.products)
        .insert(ProductsCompanion.insert(name: 'Milk'));
    await expectLater(
      db.salesDao.createSaleWithItems(
        shiftId: id,
        sale: SalesCompanion.insert(
          invoiceNumber: 'S-$id-1',
          storeId: store,
          status: const Value('completed'),
          paymentMethod: const Value('card'),
        ),
        items: [
          SaleItemsCompanion.insert(
            saleId: 0,
            productId: product,
            productName: 'Milk',
            unitName: 'pack',
          ),
        ],
      ),
      throwsA(
        isA<StateError>().having(
          (e) => e.message,
          'reason',
          'حدد وردية مفتوحة',
        ),
      ),
    );
    expect(await db.select(db.sales).get(), isEmpty);
    expect(await db.select(db.saleItems).get(), isEmpty);
  });
  test(
    'Held tickets and numbered counter invoices prevent cancellation',
    () async {
      final id = await open();
      await db
          .into(db.posHeldSales)
          .insert(
            PosHeldSalesCompanion.insert(
              terminalId: terminal,
              registerId: register,
              shiftId: Value(id),
              cashierId: 1,
              heldNumber: 'H-1',
            ),
          );
      await expectLater(
        db.cashierShiftsDao.cancelShift(shiftId: id, reason: 'test'),
        throwsStateError,
      );
      await db.delete(db.posHeldSales).go();
      await db
          .into(db.sales)
          .insert(
            SalesCompanion.insert(
              invoiceNumber: 'S-$id-123',
              storeId: store,
              paymentMethod: const Value('card'),
            ),
          );
      await expectLater(
        db.cashierShiftsDao.cancelShift(shiftId: id, reason: 'test'),
        throwsStateError,
      );
    },
  );

  test(
    'Two active stores and devices resolve only this installation',
    () async {
      final other = await db
          .into(db.stores)
          .insert(StoresCompanion.insert(name: 'Branch'));
      final t = await db
          .into(db.posTerminals)
          .insert(
            PosTerminalsCompanion.insert(
              storeId: other,
              terminalCode: 'T2',
              name: 'Branch PC',
              deviceId: const Value('remote'),
              isDefault: const Value(true),
            ),
          );
      final b = await db
          .into(db.cashRegisters)
          .insert(
            CashRegistersCompanion.insert(
              storeId: other,
              terminalId: t,
              name: 'Branch drawer',
              registerCode: 'R2',
            ),
          );
      final directory = DriftShiftDirectory(
        ShiftDirectorySource(db.cashierShiftsDao, installation),
      );
      final all = (await directory.inspect()).desks;
      expect(all, hasLength(2));
      expect(all.singleWhere((d) => d.active).registerId, register);
      expect(all.singleWhere((d) => d.active).store, 'Main');
      final source = CashierShiftsLocalDataSourceImpl(
        db.cashierShiftsDao,
        installation,
      );
      await expectLater(
        source.openShift(
          registerId: b,
          terminalId: t,
          cashierId: 2,
          shiftNumber: '',
          openingCash: 0,
        ),
        throwsStateError,
      );
      await installation.preferences.setString(PosInstallation.key, 'remote');
      expect(
        (await directory.inspect()).desks.singleWhere((d) => d.active).store,
        'Branch',
      );
      final id = await source.openShift(
        registerId: b,
        terminalId: t,
        cashierId: 2,
        shiftNumber: '',
        openingCash: 0,
      );
      expect((await db.cashierShiftsDao.getShiftById(id))!.terminalId, t);
    },
  );
  test(
    'No ID never falls back to a single terminal or creates an ID',
    () async {
      await installation.preferences.remove(PosInstallation.key);
      expect(
        (await DriftShiftDirectory(
          ShiftDirectorySource(db.cashierShiftsDao, installation),
        ).inspect()).desks.single.active,
        isFalse,
      );
      final source = CashierShiftsLocalDataSourceImpl(
        db.cashierShiftsDao,
        installation,
      );
      await expectLater(
        Future.sync(
          () => source.openShift(
            registerId: register,
            terminalId: terminal,
            cashierId: 1,
            shiftNumber: '',
            openingCash: 10,
          ),
        ),
        throwsStateError,
      );
      expect(installation.currentId, isNull);
    },
  );
  test(
    'Changing device registration after loading invalidates the open request',
    () async {
      final directory = DriftShiftDirectory(
        ShiftDirectorySource(db.cashierShiftsDao, installation),
      );
      expect((await directory.inspect()).desks.single.active, isTrue);
      await db
          .update(db.posTerminals)
          .write(const PosTerminalsCompanion(deviceId: Value('remote')));
      await expectLater(open(), throwsStateError);
      expect((await directory.inspect()).desks.single.active, isFalse);
      expect(await db.select(db.cashierShifts).get(), isEmpty);
    },
  );
  test('Inactive devices and registers are unavailable', () async {
    final directory = DriftShiftDirectory(
      ShiftDirectorySource(db.cashierShiftsDao, installation),
    );
    await db
        .update(db.posTerminals)
        .write(const PosTerminalsCompanion(isActive: Value(false)));
    expect((await directory.inspect()).desks.single.active, isFalse);
    await expectLater(open(), throwsStateError);
    await db
        .update(db.posTerminals)
        .write(const PosTerminalsCompanion(isActive: Value(true)));
    await db
        .update(db.cashRegisters)
        .write(const CashRegistersCompanion(isActive: Value(false)));
    expect((await directory.inspect()).desks.single.active, isFalse);
    await expectLater(open(), throwsStateError);
  });

  test(
    'Reports exact reason even with no drawer and never chooses another device',
    () async {
      final inspect = ReadShiftDirectory(
        DriftShiftDirectory(
          ShiftDirectorySource(db.cashierShiftsDao, installation),
        ),
      );
      expect((await inspect()).setup.issue, SetupIssue.ready);
      await db
          .update(db.cashRegisters)
          .write(const CashRegistersCompanion(isActive: Value(false)));
      expect((await inspect()).setup.issue, SetupIssue.disabledDrawer);
      await db.delete(db.cashRegisters).go();
      final missing = (await inspect()).setup;
      expect(missing.issue, SetupIssue.missingDrawer);
      expect(missing.terminalId, terminal);
      expect(missing.storeId, store);
      expect(missing.store, 'Main');
      await db
          .update(db.stores)
          .write(const StoresCompanion(isActive: Value(false)));
      expect((await inspect()).setup.issue, SetupIssue.disabledStore);
      await db
          .update(db.stores)
          .write(const StoresCompanion(isActive: Value(true)));
      await db
          .update(db.posTerminals)
          .write(const PosTerminalsCompanion(isActive: Value(false)));
      expect((await inspect()).setup.issue, SetupIssue.disabledTerminal);
      await installation.preferences.remove(PosInstallation.key);
      expect((await inspect()).setup.issue, SetupIssue.unregistered);
    },
  );
  test('An active main store alone is not a registered device', () async {
    final inspect = ReadShiftDirectory(
      DriftShiftDirectory(
        ShiftDirectorySource(db.cashierShiftsDao, installation),
      ),
    );
    await db.delete(db.cashRegisters).go();
    await db.delete(db.posSettings).go();
    await db.delete(db.posTerminals).go();
    await db
        .update(db.stores)
        .write(
          const StoresCompanion(
            isMain: Value(true),
            storeCode: Value('STR-001'),
          ),
        );
    expect((await inspect()).setup.issue, SetupIssue.noTerminal);
    await db
        .update(db.stores)
        .write(const StoresCompanion(isActive: Value(false)));
    expect((await inspect()).setup.issue, SetupIssue.noStore);
  });
}
