import '../widgets/ledger_feedback.dart';
import 'package:grocery_pos/core/l10n/store_strings.dart';
import '../widgets/ledger_tiles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injection.dart';
import '../bloc/accounts_bloc.dart';
import '../bloc/accounts_event.dart';
import '../bloc/accounts_state.dart';

class AccountsPage extends StatelessWidget {
  const AccountsPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<AccountsBloc>()..add(AccountsEvent.watch()),
    child: Scaffold(
      appBar: AppBar(title: Text(context.ui('دليل الحسابات'))),
      body: BlocBuilder<AccountsBloc, AccountsState>(
        builder: (context, state) {
          if (state is AccountsError) {
            return LedgerFeedback(
              'تعذر عرض الحسابات',
              retry: () =>
                  context.read<AccountsBloc>().add(AccountsEvent.watch()),
            );
          }
          if (state is! AccountsLoaded) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.accounts.isEmpty) {
            return const LedgerFeedback('لا توجد حسابات');
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: state.accounts.length,
            itemBuilder: (_, i) => AccountTile(state.accounts[i]),
          );
        },
      ),
    ),
  );
}
