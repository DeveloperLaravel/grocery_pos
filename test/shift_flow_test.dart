import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/features/pos/terminals/data/repositories/pos_installation.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/data/datasources/cashier_shifts_local_data_source_impl.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/data/datasources/shift_directory_source.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/data/repositories/drift_shift_directory.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/data/repositories/cashier_shift_repository_impl.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/entities/shift_input.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/entities/cashier_shift_filter.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/get_cashier_shifts.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/get_cashier_shift_by_id.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/get_open_shift_for_register.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/open_cashier_shift.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/close_cashier_shift.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/cancel_cashier_shift.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/read_shift_directory.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/resolve_shift_desk.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/watch_cashier_shifts.dart'
    as watch;
import 'package:grocery_pos/features/pos/cashier_shifts/presentation/bloc/cashier_shifts_bloc.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/presentation/bloc/cashier_shifts_event.dart';

void main() {
  test('Input rules preserve optional cash and Arabic digits', () {
    expect(ShiftInput.employee('٠'), isNull);
    expect(ShiftInput.employee('١٧'), 17);
    expect(ShiftInput.validMoney('0.1234', optional: true), isFalse);
    expect(ShiftInput.validMoney('', optional: true), isTrue);
    expect(ShiftInput.validMoney('', optional: false), isFalse);
  });
  test('BLoC selects a drawer, opens, filters and closes through real repositories', () async {
    SharedPreferences.setMockInitialValues({PosInstallation.key: 'local'});
    final installation = PosInstallation(await SharedPreferences.getInstance());
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final store = await db
        .into(db.stores)
        .insert(StoresCompanion.insert(name: 'Main'));
    final terminal = await db
        .into(db.posTerminals)
        .insert(
          PosTerminalsCompanion.insert(
            storeId: store,
            terminalCode: 'T',
            name: 'POS',
            deviceId: const Value('local'),
          ),
        );
    for (final code in ['A', 'B']) {
      await db
          .into(db.cashRegisters)
          .insert(
            CashRegistersCompanion.insert(
              storeId: store,
              terminalId: terminal,
              registerCode: code,
              name: code,
              isDefault: Value(code == 'A'),
            ),
          );
    }
    final dao = db.cashierShiftsDao;
    final repo = CashierShiftsRepositoryImpl(
      CashierShiftsLocalDataSourceImpl(dao, installation),
    );
    final directory = DriftShiftDirectory(
      ShiftDirectorySource(dao, installation),
    );
    final bloc = CashierShiftsBloc(
      GetCashierShifts(repo),
      watch.WatchCashierShifts(repo),
      GetCashierShiftById(repo),
      GetOpenShiftForRegister(repo),
      OpenCashierShift(repo),
      CloseCashierShift(repo),
      CancelCashierShift(repo),
      ReadShiftDirectory(directory),
      ResolveShiftDesk(),
    );
    addTearDown(bloc.close);
    bloc.add(const CashierShiftsEvent.directory());
    await bloc.stream.firstWhere((s) => s.desks.length == 2);
    expect(bloc.selection().selected?.register, startsWith('A'));
    final box = bloc.state.desks.last.registerId;
    bloc.add(CashierShiftsEvent.selectRegister(box));
    await bloc.stream.firstWhere((s) => s.selectedRegisterId == box);
    expect(bloc.selection().selected?.register, startsWith('B'));
    bloc.add(
      CashierShiftsEvent.watch(
        filter: CashierShiftFilter(terminalId: terminal, status: 'open'),
      ),
    );
    await bloc.stream.firstWhere((s) => s.isWatching && !s.isLoading);
    expect(
      bloc.submitInput(
        const ShiftInput(cashier: '٣', amount: '١٢٫٣٥٠', note: ''),
        desk: bloc.selection().selected,
      ),
      isTrue,
    );
    final opened = await bloc.stream.firstWhere(
      (s) => s.shifts.isNotEmpty && !s.isOpening,
    );
    final row = opened.shifts.single;
    expect(row.registerId, box);
    expect(row.cashierId, 3);
    expect(row.openingCash, 12.35);
    expect(bloc.requiresCount(box), isTrue);
    expect(
      bloc.submitInput(
        const ShiftInput(cashier: '', amount: '12.350', note: ''),
        shift: row,
      ),
      isTrue,
    );
    final closed = await bloc.stream.firstWhere(
      (s) => s.selectedShift?.status == 'closed' && s.shifts.isEmpty,
    );
    expect(closed.selectedShift!.cashDifference, 0);
    expect(closed.filter.terminalId, terminal);
  });
}
