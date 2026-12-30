import 'package:flutter/material.dart';
import '../../domain/entities/auth.dart';
import 'package:go_router/go_router.dart';

class StaffAuthPanel extends StatefulWidget {
  final List<StaffAuthItem> items;
  final ValueChanged<StaffAuthRequest> send;
  const StaffAuthPanel(this.items, this.send, {super.key});
  @override
  State<StaffAuthPanel> createState() => _Panel();
}

class _Panel extends State<StaffAuthPanel> {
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

  List<StaffAuthItem> get items => widget.items;
  void send(StaffAuthRequest r) => widget.send(r);
  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    final me = items.first;
    if (me.name.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            me.first ? 'إنشاء مدير المتجر لأول مرة' : 'تسجيل الدخول',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          TextField(
            controller: name,
            maxLength: 64,
            decoration: const InputDecoration(labelText: 'اسم الدخول'),
          ),
          TextField(
            controller: password,
            obscureText: true,
            maxLength: 128,
            decoration: InputDecoration(
              labelText: me.first
                  ? 'كلمة المرور • 12 حرفًا على الأقل'
                  : 'كلمة المرور',
            ),
          ),
          if (me.first)
            TextField(
              controller: next,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'تأكيد كلمة المرور'),
            ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              if (me.first && password.text != next.text) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('كلمتا المرور غير متطابقتين')),
                );
                return;
              }
              send(
                StaffAuthRequest(
                  me.first ? 'setup' : 'login',
                  name: name.text,
                  password: password.text,
                ),
              );
              password.clear();
              next.clear();
            },
            child: Text(me.first ? 'إنشاء المدير والدخول' : 'دخول'),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'مرحبًا، ${me.name}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        ListTile(
          title: const Text('الرئيسية'),
          onTap: () => context.go('/home'),
        ),
        if (me.admin)
          for (final link in const {
            'roles': 'الأدوار',
            'permissions': 'صلاحيات الأقسام',
            'users': 'المستخدمون',
            'logs': 'سجل النشاط',
          }.entries)
            ListTile(
              title: Text(link.value),
              trailing: const Icon(Icons.chevron_left),
              onTap: () => context.go('/staff/${link.key}'),
            ),
        ExpansionTile(
          title: const Text('تغيير كلمة المرور'),
          children: [
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'الحالية'),
            ),
            TextField(
              controller: next,
              obscureText: true,
              maxLength: 128,
              decoration: const InputDecoration(
                labelText: 'الجديدة • 12 حرفًا على الأقل',
              ),
            ),
            TextButton(
              onPressed: () {
                send(
                  StaffAuthRequest(
                    'password',
                    password: password.text,
                    next: next.text,
                  ),
                );
                password.clear();
                next.clear();
              },
              child: const Text('حفظ وتسجيل الخروج'),
            ),
          ],
        ),
        FilledButton(
          onPressed: () => send(const StaffAuthRequest('logout')),
          child: const Text('تسجيل الخروج'),
        ),
      ],
    );
  }
}
