import '../../../../core/l10n/store_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/di/injection.dart';
import '../../domain/entities/permissions.dart';
import '../bloc/permissions_bloc.dart';
import '../widgets/permissions_panel.dart';

class StaffPermissionsPage extends StatelessWidget {
  const StaffPermissionsPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<StaffPermissionsBloc>()
      ..add(
        const StaffPermissionsEvent.run(
          StaffPermissionsRequest(StaffPermissionsAction.load),
        ),
      ),
    child: Scaffold(
      appBar: AppBar(
        title: Text(context.ui('صلاحيات الأقسام')),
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
            child: BlocConsumer<StaffPermissionsBloc, StaffPermissionsState>(
              listener: (context, state) {
                if (state.error != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(context.ui(state.error!))),
                  );
                }
              },
              builder: (context, state) => Column(
                children: [
                  if (state.busy) const LinearProgressIndicator(),
                  if (state.error != null && state.items.isEmpty)
                    TextButton(
                      onPressed: () => context.read<StaffPermissionsBloc>().add(
                        const StaffPermissionsEvent.run(
                          StaffPermissionsRequest(StaffPermissionsAction.load),
                        ),
                      ),
                      child: Text(context.ui('إعادة المحاولة')),
                    ),
                  Expanded(
                    child: AbsorbPointer(
                      absorbing: state.busy,
                      child: ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          StaffPermissionsPanel(
                            state.items,
                            (r) => context.read<StaffPermissionsBloc>().add(
                              StaffPermissionsEvent.run(r),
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
