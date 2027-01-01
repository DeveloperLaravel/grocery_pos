import '../../../../core/l10n/store_strings.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/users.dart';

class StaffUsersPanel extends StatefulWidget {
  final List<StaffUsersItem> items;
  final ValueChanged<StaffUsersRequest> send;
  const StaffUsersPanel(this.items, this.send, {super.key});
  @override
  State<StaffUsersPanel> createState() => _Panel();
}

class _Panel extends State<StaffUsersPanel> {
  final name = TextEditingController(), password = TextEditingController();
  @override
  void dispose() {
    name.dispose();
    password.dispose();

    super.dispose();
  }

  List<StaffUsersItem> get items => widget.items;
  void send(StaffUsersRequest r) => widget.send(r);
  int id = 0;
  int? role;
  bool active = true;
  @override
  Widget build(BuildContext context) {
    final roles = {for (final r in items.where((v) => v.choice)) r.id: r.name};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          id == 0 ? context.ui('إضافة مستخدم') : context.ui('تعديل مستخدم'),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        TextField(
          controller: name,
          maxLength: 64,
          decoration: InputDecoration(labelText: context.ui('اسم الدخول')),
        ),
        if (id == 0)
          TextField(
            controller: password,
            obscureText: true,
            maxLength: 128,
            decoration: InputDecoration(
              labelText: context.ui('كلمة المرور • 12 حرفًا على الأقل'),
            ),
          ),
        DropdownButton<int>(
          value: role,
          hint: Text(context.ui('اختر الدور')),
          isExpanded: true,
          items: [
            for (final r in roles.entries)
              DropdownMenuItem(value: r.key, child: Text(r.value)),
          ],
          onChanged: (v) => setState(() => role = v),
        ),
        if (role == 1)
          Text(context.ui('تنبيه • مدير النظام له جميع الصلاحيات')),
        if (id != 0)
          SwitchListTile(
            title: Text(context.ui('نشط')),
            value: active,
            onChanged: (v) => setState(() => active = v),
          ),
        FilledButton(
          onPressed: role == null
              ? null
              : () {
                  send(
                    StaffUsersRequest(
                      id == 0 ? StaffUsersAction.add : StaffUsersAction.edit,
                      id: id,
                      name: name.text,
                      role: role!,
                      active: active,
                      password: password.text,
                    ),
                  );
                  reset();
                },
          child: Text(context.ui('حفظ المستخدم')),
        ),
        if (id != 0)
          TextButton(onPressed: reset, child: Text(context.ui('إلغاء'))),
        for (final u in items.where((v) => !v.choice))
          ListTile(
            title: Text(u.name),
            subtitle: Text(
              '${roles[u.role]} • ${u.active ? context.ui('نشط') : context.ui('متوقف')}',
            ),
            trailing: const Icon(Icons.edit),
            onTap: () => setState(() {
              id = u.id;
              role = u.role;
              active = u.active;
              name.text = u.name;
              password.clear();
            }),
          ),
      ],
    );
  }

  void reset() => setState(() {
    name.clear();
    password.clear();
    id = 0;
    role = null;
    active = true;
  });
}
