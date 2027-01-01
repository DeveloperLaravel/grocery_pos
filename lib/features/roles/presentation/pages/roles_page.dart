import '../../../../core/l10n/store_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/di/injection.dart';
import '../../domain/entities/roles.dart';
import '../bloc/roles_bloc.dart';
import '../widgets/roles_panel.dart';

class StaffRolesPage extends StatelessWidget {
  const StaffRolesPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<StaffRolesBloc>()
      ..add(
        const StaffRolesEvent.run(StaffRolesRequest(StaffRolesAction.load)),
      ),
    child: Scaffold(
      appBar: AppBar(
        title: Text(context.ui('الأدوار')),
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
            child: BlocConsumer<StaffRolesBloc, StaffRolesState>(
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
                      onPressed: () => context.read<StaffRolesBloc>().add(
                        const StaffRolesEvent.run(
                          StaffRolesRequest(StaffRolesAction.load),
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
                          StaffRolesPanel(
                            state.items,
                            (r) => context.read<StaffRolesBloc>().add(
                              StaffRolesEvent.run(r),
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
