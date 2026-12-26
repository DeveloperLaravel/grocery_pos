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
          appBar: AppBar(title: const Text('دليل الحسابات')),
          body: BlocBuilder<AccountsBloc, AccountsState>(
            builder: (context, state) {
              if (state is AccountsError) {
                return const Center(child: Text('تعذر عرض الحسابات'));
              }
              if (state is! AccountsLoaded) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.accounts.isEmpty) {
                return const Center(child: Text('لا توجد حسابات'));
              }
              return ListView.builder(
                  itemCount: state.accounts.length,
                  itemBuilder: (_, i) {
                    final account = state.accounts[i];
                    return ListTile(
                      leading: Icon(account.isGroup
                          ? Icons.folder_outlined
                          : Icons.account_balance_wallet_outlined),
                      title: Text('${account.code} • ${account.name}'),
                      subtitle: Text(account.isActive
                          ? (account.allowPosting ? 'متاح للترحيل' : 'تجميعي')
                          : 'غير نشط'),
                    );
                  });
            },
          ),
        ),
      );
}
