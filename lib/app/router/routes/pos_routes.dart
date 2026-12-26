part of '../app_route.dart';

StatefulShellBranch _branchPos() => StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/pos',
          name: AppRoutes.pos,
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<PosTerminalsBloc>(),
            child: const PosTerminalsPage(),
          ),
          routes: [
            GoRoute(
              path: 'cash-movements',
              name: AppRoutes.cashMovements,
              builder: (context, state) {
                final extra = state.extra;
                final shiftId = extra is Map && extra['shiftId'] is int
                    ? extra['shiftId'] as int
                    : null;
                final registerId = extra is Map && extra['registerId'] is int
                    ? extra['registerId'] as int
                    : null;
                final filter = shiftId != null &&
                        shiftId > 0 &&
                        registerId != null &&
                        registerId > 0
                    ? CashMovementFilter(
                        shiftId: shiftId,
                        registerId: registerId,
                      )
                    : const CashMovementFilter();

                return BlocProvider(
                  create: (_) => getIt<CashMovementsBloc>()
                    ..add(CashMovementsEvent.watch(filter: filter)),
                  child: CashMovementsPage(
                    shiftId: filter.shiftId,
                    registerId: filter.registerId,
                  ),
                );
              },
              routes: [
                GoRoute(
                  path: 'add',
                  name: AppRoutes.addCashMovement,
                  builder: (context, state) {
                    final extra = state.extra;
                    if (extra is! Map ||
                        extra['shiftId'] is! int ||
                        extra['registerId'] is! int ||
                        (extra['shiftId'] as int) <= 0 ||
                        (extra['registerId'] as int) <= 0) {
                      return const Scaffold(
                        body: Center(
                          child: Text(
                            'بيانات الوردية والصندوق غير متوفرة',
                          ),
                        ),
                      );
                    }

                    return BlocProvider(
                      create: (_) => getIt<CashMovementsBloc>(),
                      child: AddCashMovementPage(
                        shiftId: extra['shiftId'] as int,
                        registerId: extra['registerId'] as int,
                      ),
                    );
                  },
                ),
                GoRoute(
                  path: ':id',
                  name: AppRoutes.cashMovementDetails,
                  builder: (context, state) {
                    final id = _tryParsePositiveInt(
                      state.pathParameters['id'],
                    );
                    if (id == null) {
                      return const _InvalidRouteParameterPage();
                    }

                    return BlocProvider(
                      create: (_) => getIt<CashMovementsBloc>()
                        ..add(CashMovementsEvent.getById(id: id)),
                      child: CashMovementDetailsPage(movementId: id),
                    );
                  },
                ),
              ],
            ),
            GoRoute(
              path: 'cashier-shifts',
              name: AppRoutes.cashierShifts,
              builder: (context, state) => BlocProvider(
                create: (_) => getIt<CashierShiftsBloc>()
                  ..add(const CashierShiftsEvent.watch()),
                child: const CashierShiftsPage(),
              ),
            ),
            GoRoute(
              path: 'terminals/:id',
              name: AppRoutes.posTerminalDetails,
              builder: (context, state) {
                final id = _tryParsePositiveInt(
                  state.pathParameters['id'],
                );
                final terminal = state.extra;
                if (id == null ||
                    terminal is! PosTerminal ||
                    terminal.id != id) {
                  return const _InvalidRouteParameterPage();
                }

                return PosTerminalDetailsPage(
                  terminal: terminal,
                  onEdit: () => context.pop(true),
                );
              },
            ),
            GoRoute(
              path: 'held-sales/:terminalId/:registerId/:cashierId',
              name: AppRoutes.posHeldSales,
              builder: (context, state) {
                final terminalId = _tryParsePositiveInt(
                  state.pathParameters['terminalId'],
                );
                final registerId = _tryParsePositiveInt(
                  state.pathParameters['registerId'],
                );
                final cashierId = _tryParsePositiveInt(
                  state.pathParameters['cashierId'],
                );
                if (terminalId == null ||
                    registerId == null ||
                    cashierId == null) {
                  return const _InvalidRouteParameterPage();
                }

                return BlocProvider(
                  create: (_) => getIt<PosHeldSalesBloc>(),
                  child: PosHeldSalesPage(
                    terminalId: terminalId,
                    registerId: registerId,
                    cashierId: cashierId,
                  ),
                );
              },
            ),
            GoRoute(
              path: 'held-sales/:terminalId/:registerId/:cashierId/:heldSaleId',
              name: AppRoutes.posHeldSaleDetails,
              builder: (context, state) {
                final terminalId = _tryParsePositiveInt(
                  state.pathParameters['terminalId'],
                );
                final registerId = _tryParsePositiveInt(
                  state.pathParameters['registerId'],
                );
                final cashierId = _tryParsePositiveInt(
                  state.pathParameters['cashierId'],
                );
                final heldSaleId = _tryParsePositiveInt(
                  state.pathParameters['heldSaleId'],
                );
                if (terminalId == null ||
                    registerId == null ||
                    cashierId == null ||
                    heldSaleId == null) {
                  return const _InvalidRouteParameterPage();
                }

                return BlocProvider(
                  create: (_) => getIt<PosHeldSalesBloc>(),
                  child: PosHeldSaleDetailsPage(
                    heldSaleId: heldSaleId,
                  ),
                );
              },
            ),
            GoRoute(
              path: 'settings/:terminalId/:storeId',
              name: AppRoutes.posSettings,
              builder: (context, state) {
                final terminalId = _tryParsePositiveInt(
                  state.pathParameters['terminalId'],
                );
                final storeId = _tryParsePositiveInt(
                  state.pathParameters['storeId'],
                );
                if (terminalId == null || storeId == null) {
                  return const _InvalidRouteParameterPage();
                }

                return PosSettingsPage(
                  terminalId: terminalId,
                  storeId: storeId,
                );
              },
            ),
            GoRoute(
              path: 'stores/:storeId/terminals/:terminalId/cash-registers',
              name: AppRoutes.cashRegisters,
              builder: (context, state) {
                final storeId = _tryParsePositiveInt(
                  state.pathParameters['storeId'],
                );
                final terminalId = _tryParsePositiveInt(
                  state.pathParameters['terminalId'],
                );
                if (storeId == null || terminalId == null) {
                  return const _InvalidRouteParameterPage();
                }

                return BlocProvider(
                  create: (_) => getIt<CashRegistersBloc>(),
                  child: CashRegistersPage(
                    storeId: storeId,
                    terminalId: terminalId,
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
