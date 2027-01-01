import '../../../../core/l10n/store_strings.dart';
import 'package:flutter/material.dart';

import '../bloc/auth_bloc.dart';

class ChangePasswordForm extends StatefulWidget {
  final ValueChanged<StaffAuthEvent> send;
  const ChangePasswordForm(this.send, {super.key});
  @override
  State<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<ChangePasswordForm> {
  final password = TextEditingController(), next = TextEditingController();
  @override
  void dispose() {
    password.dispose();
    next.dispose();
    super.dispose();
  }

  void send(StaffAuthEvent r) => widget.send(r);
  @override
  Widget build(BuildContext context) => ExpansionTile(
    title: Text(context.ui('تغيير كلمة المرور')),
    children: [
      TextField(
        controller: password,
        obscureText: true,
        decoration: InputDecoration(labelText: context.ui('الحالية')),
      ),
      TextField(
        controller: next,
        obscureText: true,
        maxLength: 128,
        decoration: InputDecoration(
          labelText: context.ui('الجديدة • 12 حرفًا على الأقل'),
        ),
      ),
      TextButton(
        onPressed: () {
          send(StaffAuthEvent.changePassword(password.text, next.text));
          password.clear();
          next.clear();
        },
        child: Text(context.ui('حفظ وتسجيل الخروج')),
      ),
    ],
  );
}
