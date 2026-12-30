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
          id == 0 ? 'إضافة مستخدم' : 'تعديل مستخدم',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        TextField(
          controller: name,
          maxLength: 64,
          decoration: const InputDecoration(labelText: 'اسم الدخول'),
        ),
        if (id == 0)
          TextField(
            controller: password,
            obscureText: true,
            maxLength: 128,
            decoration: const InputDecoration(
              labelText: 'كلمة المرور • 12 حرفًا على الأقل',
            ),
          ),
        DropdownButton<int>(
          value: role,
          hint: const Text('اختر الدور'),
          isExpanded: true,
          items: [
            for (final r in roles.entries)
              DropdownMenuItem(value: r.key, child: Text(r.value)),
          ],
          onChanged: (v) => setState(() => role = v),
        ),
        if (role == 1) const Text('تنبيه • مدير النظام له جميع الصلاحيات'),
        if (id != 0)
          SwitchListTile(
            title: const Text('نشط'),
            value: active,
            onChanged: (v) => setState(() => active = v),
          ),
        FilledButton(
          onPressed: role == null
              ? null
              : () {
                  send(
                    StaffUsersRequest(
                      id == 0 ? 'add' : 'edit',
                      id: id,
                      name: name.text,
                      role: role!,
                      active: active,
                      password: password.text,
                    ),
                  );
                  reset();
                },
          child: const Text('حفظ المستخدم'),
        ),
        if (id != 0) TextButton(onPressed: reset, child: const Text('إلغاء')),
        for (final u in items.where((v) => !v.choice))
          ListTile(
            title: Text(u.name),
            subtitle: Text('${roles[u.role]} • ${u.active ? "نشط" : "متوقف"}'),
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
