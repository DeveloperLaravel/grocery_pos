import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/di/injection.dart';
import '../../domain/entities/auth.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/auth_panel.dart';

class StaffAuthPage extends StatelessWidget {
  const StaffAuthPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        getIt<StaffAuthBloc>()
          ..add(const StaffAuthEvent.run(StaffAuthRequest('load'))),
    child: Scaffold(
      appBar: AppBar(
        title: const Text('حسابي'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 740),
            child: BlocConsumer<StaffAuthBloc, StaffAuthState>(
              listener: (context, state) {
                if (state.error != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.error!)));
                } else if (state.done == 'login' || state.done == 'setup') {
                  context.go('/home');
                } else if (state.done == 'logout' || state.done == 'password') {
                  context.go('/staff-login');
                }
              },
              builder: (context, state) => Column(
                children: [
                  if (state.busy) const LinearProgressIndicator(),
                  if (state.error != null && state.items.isEmpty)
                    TextButton(
                      onPressed: () => context.read<StaffAuthBloc>().add(
                        const StaffAuthEvent.run(StaffAuthRequest('load')),
                      ),
                      child: const Text('إعادة المحاولة'),
                    ),
                  Expanded(
                    child: AbsorbPointer(
                      absorbing: state.busy,
                      child: ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          StaffAuthPanel(
                            state.items,
                            (r) => context.read<StaffAuthBloc>().add(
                              StaffAuthEvent.run(r),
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
