import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/di/injection.dart';
import '../../domain/entities/activity_logs.dart';
import '../bloc/activity_logs_bloc.dart';
import '../widgets/activity_logs_panel.dart';

class StaffActivityLogsPage extends StatelessWidget {
  const StaffActivityLogsPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<StaffActivityLogsBloc>()
      ..add(const StaffActivityLogsEvent.run(StaffActivityLogsRequest('load'))),
    child: Scaffold(
      appBar: AppBar(
        title: const Text('سجل النشاط'),
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () => context.go('/staff'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 740),
            child: BlocConsumer<StaffActivityLogsBloc, StaffActivityLogsState>(
              listener: (context, state) {
                if (state.error != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.error!)));
                }
              },
              builder: (context, state) => Column(
                children: [
                  if (state.busy) const LinearProgressIndicator(),
                  if (state.error != null && state.items.isEmpty)
                    TextButton(
                      onPressed: () =>
                          context.read<StaffActivityLogsBloc>().add(
                            const StaffActivityLogsEvent.run(
                              StaffActivityLogsRequest('load'),
                            ),
                          ),
                      child: const Text('إعادة المحاولة'),
                    ),
                  Expanded(
                    child: AbsorbPointer(
                      absorbing: state.busy,
                      child: ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          StaffActivityLogsPanel(
                            state.items,
                            (r) => context.read<StaffActivityLogsBloc>().add(
                              StaffActivityLogsEvent.run(r),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
