import 'package:flutter/material.dart';
import '../../domain/entities/permissions.dart';
import '../../../../core/staff/access.dart';

class StaffPermissionsPanel extends StatefulWidget {
  final List<StaffPermissionsItem> items;
  final ValueChanged<StaffPermissionsRequest> send;
  const StaffPermissionsPanel(this.items, this.send, {super.key});
  @override
  State<StaffPermissionsPanel> createState() => _Panel();
}

class _Panel extends State<StaffPermissionsPanel> {
  List<StaffPermissionsItem> get items => widget.items;
  void send(StaffPermissionsRequest r) => widget.send(r);
  @override
  Widget build(BuildContext context) => Column(
    children: [
      const Text(
        'كل تغيير يُحفظ مباشرة. الصفحة الرئيسية متاحة لجميع الموظفين.',
      ),
      for (final r in items)
        ExpansionTile(
          key: ValueKey(r.id),
          title: Text(r.name),
          children: [
            for (final e in sections.entries)
              SwitchListTile(
                title: Text(e.value),
                value: r.id == 1 || r.codes.split(',').contains(e.key),
                onChanged: r.id == 1
                    ? null
                    : (v) => send(
                        StaffPermissionsRequest(
                          'grant',
                          id: r.id,
                          name: e.key,
                          active: v,
                        ),
                      ),
              ),
          ],
        ),
    ],
  );
}
