import '../../../../core/l10n/store_strings.dart';
import 'package:flutter/material.dart';

import '../bloc/auth_bloc.dart';

class LoginForm extends StatefulWidget {
  final bool setup;
  final ValueChanged<StaffAuthEvent> send;
  const LoginForm({super.key, required this.setup, required this.send});
  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final name = TextEditingController(),
      password = TextEditingController(),
      next = TextEditingController();
  @override
  void dispose() {
    name.dispose();
    password.dispose();
    next.dispose();
    super.dispose();
  }

  void send(StaffAuthEvent r) => widget.send(r);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          widget.setup
              ? context.ui('إنشاء مدير المتجر لأول مرة')
              : context.ui('تسجيل الدخول'),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        TextField(
          controller: name,
          maxLength: 64,
          decoration: InputDecoration(labelText: context.ui('اسم الدخول')),
        ),
        TextField(
          controller: password,
          obscureText: true,
          maxLength: 128,
          decoration: InputDecoration(
            labelText: widget.setup
                ? context.ui('كلمة المرور • 12 حرفًا على الأقل')
                : context.ui('كلمة المرور'),
          ),
        ),
        if (widget.setup)
          TextField(
            controller: next,
            obscureText: true,
            decoration: InputDecoration(
              labelText: context.ui('تأكيد كلمة المرور'),
            ),
          ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () {
            send(
              widget.setup
                  ? StaffAuthEvent.createManager(
                      name.text,
                      password.text,
                      next.text,
                    )
                  : StaffAuthEvent.login(name.text, password.text),
            );
            password.clear();
            next.clear();
          },
          child: Text(
            widget.setup
                ? context.ui('إنشاء المدير والدخول')
                : context.ui('دخول'),
          ),
        ),
      ],
    );
  }
}
