import '../../../../core/l10n/store_strings.dart';
import 'package:flutter/material.dart';

import '../bloc/auth_bloc.dart';

import 'package:go_router/go_router.dart';
import '../../domain/entities/auth_user.dart';
import 'change_password_form.dart';

class AccountMenu extends StatelessWidget {
  final AuthUser me;
  final ValueChanged<StaffAuthEvent> send;
  const AccountMenu(this.me, this.send, {super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.storeEnglish ? 'Welcome, ${me.name}' : 'مرحبًا، ${me.name}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        ListTile(
          title: Text(context.ui('الرئيسية')),
          onTap: () => context.go('/home'),
        ),
        if (me.admin)
          for (final link in {
            'roles': context.ui('الأدوار'),
            'permissions': context.ui('صلاحيات الأقسام'),
            'users': context.ui('المستخدمون'),
            'logs': context.ui('سجل النشاط'),
          }.entries)
            ListTile(
              title: Text(link.value),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => context.go('/staff/${link.key}'),
            ),
        ChangePasswordForm(send),
        FilledButton(
          onPressed: () => send(const StaffAuthEvent.logout()),
          child: Text(context.ui('تسجيل الخروج')),
        ),
      ],
    );
  }
}
