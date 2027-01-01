import '../../../../core/l10n/store_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/di/injection.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/login_form.dart';
import '../widgets/account_menu.dart';

class StaffAuthPage extends StatelessWidget {
  const StaffAuthPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<StaffAuthBloc>()..add(const StaffAuthEvent.status()),
    child: Scaffold(
      appBar: AppBar(
        title: Text(context.ui('حسابي')),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 740),
            child: BlocConsumer<StaffAuthBloc, StaffAuthState>(
              listener: (context, state) {
                if (state.error != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(context.ui(state.error!))),
                  );
                }
                if (state.destination != null) context.go(state.destination!);
              },
              builder: (context, state) => Column(
                children: [
                  if (state.busy) const LinearProgressIndicator(),
                  if (state.error != null && state.status == null)
                    TextButton(
                      onPressed: () => context.read<StaffAuthBloc>().add(
                        const StaffAuthEvent.status(),
                      ),
                      child: Text(context.ui('إعادة المحاولة')),
                    ),
                  Expanded(
                    child: AbsorbPointer(
                      absorbing: state.busy,
                      child: ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          if (state.status case final status?)
                            if (status.user case final user?)
                              AccountMenu(
                                user,
                                context.read<StaffAuthBloc>().add,
                                key: ValueKey(user.name),
                              )
                            else
                              LoginForm(
                                setup: status.first,
                                send: context.read<StaffAuthBloc>().add,
                                key: ValueKey(status.first),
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
