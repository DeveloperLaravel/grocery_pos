import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/settings_factories.dart';
import '../../../terminals/domain/entities/pos_terminal.dart';
import '../bloc/print_target_bloc.dart';
import '../widgets/print_target_dialog.dart';
import 'pos_settings_pages.dart';

class PrintingPage extends StatefulWidget {
  const PrintingPage({super.key});
  @override
  State<PrintingPage> createState() => _PrintingPageState();
}

class _PrintingPageState extends State<PrintingPage> {
  PosTerminal? selected;
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => createPrintTargetBloc()..add(PrintRequest.load),
    child: BlocBuilder<PrintTargetBloc, PrintTargetState>(
      builder: (context, state) {
        final terminal =
            selected ?? (state is TargetsReady ? state.targets.current : null);
        if (terminal != null) {
          return PosSettingsPage(
            key: ValueKey(terminal.id),
            terminalId: terminal.id,
            storeId: terminal.storeId,
            openReceipt: true,
          );
        }
        return Scaffold(
          body: SafeArea(
            child: Center(
              child: PrintTargetDialog(
                state: state,
                onSelect: (row) => setState(() => selected = row),
              ),
            ),
          ),
        );
      },
    ),
  );
}
