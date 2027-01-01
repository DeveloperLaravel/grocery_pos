import '../../../../core/l10n/store_strings.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/permissions.dart';
import '../../../../core/staff/access.dart';

class StaffPermissionsPanel extends StatelessWidget {
  final List<StaffPermissionsItem> items;
  final ValueChanged<StaffPermissionsRequest> send;
  const StaffPermissionsPanel(this.items, this.send, {super.key});
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        context.ui(
          'كل تغيير يُحفظ مباشرة. الصفحة الرئيسية متاحة لجميع الموظفين.',
        ),
      ),
      for (final r in items)
        ExpansionTile(
          key: ValueKey(r.id),
          title: Text(r.name),
          children: [
            for (final e in sections.entries)
              SwitchListTile(
                title: Text(context.ui(e.value)),
                value: r.allows(e.key),
                onChanged: r.protected
                    ? null
                    : (v) => send(
                        StaffPermissionsRequest(
                          StaffPermissionsAction.grant,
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
