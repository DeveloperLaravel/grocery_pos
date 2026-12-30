import 'package:flutter/material.dart';
import '../../domain/entities/roles.dart';

class StaffRolesPanel extends StatefulWidget {
  final List<StaffRolesItem> items;
  final ValueChanged<StaffRolesRequest> send;
  const StaffRolesPanel(this.items, this.send, {super.key});
  @override
  State<StaffRolesPanel> createState() => _Panel();
}

class _Panel extends State<StaffRolesPanel> {
  final name = TextEditingController();
  @override
  void dispose() {
    name.dispose();

    super.dispose();
  }

  List<StaffRolesItem> get items => widget.items;
  void send(StaffRolesRequest r) => widget.send(r);
  int id = 0;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Text(
        'الدور الجديد يبدأ دون صلاحيات أقسام. افتح صلاحيات الأقسام بعد الحفظ.',
      ),
      TextField(
        controller: name,
        maxLength: 64,
        decoration: const InputDecoration(labelText: 'اسم الدور مثل كاشير'),
      ),
      FilledButton(
        onPressed: () {
          send(
            StaffRolesRequest(
              id == 0 ? 'add' : 'edit',
              id: id,
              name: name.text,
            ),
          );
          setState(() {
            id = 0;
            name.clear();
          });
        },
        child: Text(id == 0 ? 'إضافة دور' : 'حفظ الاسم'),
      ),
      if (id != 0)
        TextButton(
          onPressed: () => setState(() {
            id = 0;
            name.clear();
          }),
          child: const Text('إلغاء'),
        ),
      for (final r in items)
        ListTile(
          title: Text(r.name),
          subtitle: Text('عدد المستخدمين ${r.total}'),
          trailing: r.id == 1
              ? const Icon(Icons.lock)
              : IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => setState(() {
                    id = r.id;
                    name.text = r.name;
                  }),
                ),
        ),
    ],
  );
}
