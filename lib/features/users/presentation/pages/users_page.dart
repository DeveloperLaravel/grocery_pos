import '../../../../core/l10n/store_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/di/injection.dart';
import '../../domain/entities/users.dart';
import '../bloc/users_bloc.dart';
import '../widgets/users_panel.dart';

class StaffUsersPage extends StatelessWidget {
  const StaffUsersPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<StaffUsersBloc>()
      ..add(
        const StaffUsersEvent.run(StaffUsersRequest(StaffUsersAction.load)),
      ),
    child: Scaffold(
      appBar: AppBar(
        title: Text(context.ui('المستخدمون')),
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
            child: BlocConsumer<StaffUsersBloc, StaffUsersState>(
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
                      onPressed: () => context.read<StaffUsersBloc>().add(
                        const StaffUsersEvent.run(
                          StaffUsersRequest(StaffUsersAction.load),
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
                          StaffUsersPanel(
                            state.items,
                            (r) => context.read<StaffUsersBloc>().add(
                              StaffUsersEvent.run(r),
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
