import 'package:go_router/go_router.dart';
import 'package:grocery_pos/app/router/app_routes.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/resolve_shift_desk.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/read_shift_directory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/cancel_cashier_shift.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/close_cashier_shift.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/get_cashier_shift_by_id.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/get_cashier_shifts.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/get_open_shift_for_register.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/open_cashier_shift.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/usecases/watch_cashier_shifts.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/entities/cashier_shift.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/entities/cashier_shift_filter.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/repositories/shift_directory.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/repositories/cashier_shift_repository.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/presentation/widgets/shift_dialog.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/presentation/bloc/cashier_shifts_bloc.dart';

class _Directory implements ShiftDirectory {
  final bool ready;
  _Directory({this.ready = true});
  @override
  Future<ShiftFacts> inspect() async => (
    hasStore: true,
    hasTerminal: true,
    terminalId: 3,
    terminal: 'POS',
    terminalActive: true,
    storeId: 1,
    store: 'Store',
    storeActive: true,
    hasDrawer: ready,
    linkedDrawer: ready,
    desks: [
      if (ready)
        (
          registerId: 4,
          register: 'Drawer',
          terminalId: 3,
          terminal: 'POS',
          storeId: 1,
          store: 'Store',
          preferred: true,
          active: true,
          requireCount: true,
        ),
    ],
  );
}

class _Repo implements CashierShiftsRepository {
  int calls = 0;
  (int, int, int, double)? last;
  @override
  Future<int> openShift({
    required int registerId,
    required int terminalId,
    required int cashierId,
    required String shiftNumber,
    required double openingCash,
    int? openedBy,
    String? openingNote,
  }) async {
    last = (registerId, terminalId, cashierId, openingCash);
    if (++calls == 1) throw StateError('Conflict');
    return 42;
  }

  @override
  Future<List<CashierShift>> getShifts(CashierShiftFilter filter) async => [];
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  for (final width in [360.0, 1200.0]) {
    testWidgets('RTL shift validation, failure and retry at $width', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(Size(width, 740));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final repo = _Repo();
      final bloc = CashierShiftsBloc(
        GetCashierShifts(repo),
        WatchCashierShifts(repo),
        GetCashierShiftById(repo),
        GetOpenShiftForRegister(repo),
        OpenCashierShift(repo),
        CloseCashierShift(repo),
        CancelCashierShift(repo),
        ReadShiftDirectory(_Directory()),
        ResolveShiftDesk(),
      );
      addTearDown(bloc.close);
      int? id;
      await tester.pumpWidget(
        MaterialApp(
          builder: (_, child) =>
              Directionality(textDirection: TextDirection.rtl, child: child!),
          home: BlocProvider.value(
            value: bloc,
            child: Scaffold(
              body: Builder(
                builder: (context) => TextButton(
                  onPressed: () async {
                    id = await showShiftDialog(
                      context,
                      terminalId: id == 42 ? 7 : null,
                    );
                  },
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('جهاز نقطة البيع • POS'), findsOneWidget);
      expect(find.text('المخزن • Store'), findsOneWidget);
      final submit = find.byKey(const ValueKey('shift-submit'));
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(repo.calls, 0);
      await tester.enterText(find.byKey(const ValueKey('cashier')), '١٢');
      await tester.enterText(find.byKey(const ValueKey('cash')), '٢٠٠٫١٢٥');
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(repo.last, (4, 3, 12, 200.125));
      expect(id, isNull);
      expect(find.text('٢٠٠٫١٢٥'), findsOneWidget);
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(id, 42);
      expect(repo.calls, 2);
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.textContaining('لا تخص الجهاز الحالي'), findsOneWidget);
      expect(tester.widget<FilledButton>(submit).onPressed, isNull);
      await tester.tap(find.text('رجوع'));
      await tester.pumpAndSettle();
    });
  }

  testWidgets(
    'No drawer shows the real device and navigates with store and terminal IDs',
    (tester) async {
      final repo = _Repo();
      final bloc = CashierShiftsBloc(
        GetCashierShifts(repo),
        WatchCashierShifts(repo),
        GetCashierShiftById(repo),
        GetOpenShiftForRegister(repo),
        OpenCashierShift(repo),
        CloseCashierShift(repo),
        CancelCashierShift(repo),
        ReadShiftDirectory(_Directory(ready: false)),
        ResolveShiftDesk(),
      );
      addTearDown(bloc.close);
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, state) => BlocProvider.value(
              value: bloc,
              child: Scaffold(
                body: Builder(
                  builder: (context) => TextButton(
                    onPressed: () => showShiftDialog(context),
                    child: const Text('Open'),
                  ),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/register/:storeId/:terminalId',
            name: AppRoutes.cashRegisters,
            builder: (_, s) => Scaffold(body: Text(s.uri.path)),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('جهاز نقطة البيع • POS'), findsOneWidget);
      expect(find.text('المخزن • Store'), findsOneWidget);
      expect(find.byKey(const ValueKey('cashier')), findsNothing);
      await tester.tap(find.text('إعداد الصندوق'));
      await tester.pumpAndSettle();
      expect(find.text('/register/1/3'), findsOneWidget);
      expect(repo.calls, 0);
    },
  );
}
