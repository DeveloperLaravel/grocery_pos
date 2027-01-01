import '../../../../core/l10n/store_strings.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/activity_logs.dart';

class StaffActivityLogsPanel extends StatefulWidget {
  final List<StaffActivityLogsItem> items;
  final ValueChanged<StaffActivityLogsRequest> send;
  const StaffActivityLogsPanel(this.items, this.send, {super.key});
  @override
  State<StaffActivityLogsPanel> createState() => _Panel();
}

class _Panel extends State<StaffActivityLogsPanel> {
  final name = TextEditingController();
  @override
  void dispose() {
    name.dispose();

    super.dispose();
  }

  List<StaffActivityLogsItem> get items => widget.items;
  void send(StaffActivityLogsRequest r) => widget.send(r);
  @override
  Widget build(BuildContext context) => Column(
    children: [
      TextField(
        controller: name,
        decoration: InputDecoration(
          labelText: context.ui('آخر 200 حركة • بحث بالاسم أو الوصف'),
          suffixIcon: IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => send(
              StaffActivityLogsRequest(
                StaffActivityLogsAction.load,
                name: name.text.trim(),
              ),
            ),
          ),
        ),
        onSubmitted: (v) => send(
          StaffActivityLogsRequest(
            StaffActivityLogsAction.load,
            name: v.trim(),
          ),
        ),
      ),
      if (items.isEmpty) Text(context.ui('لا توجد حركات مطابقة')),
      for (final v in items)
        ListTile(
          title: Text('${v.name} • ${v.info}'),
          subtitle: Text(
            DateTime.fromMillisecondsSinceEpoch(
              v.stamp * 1000,
            ).toString().split('.').first,
          ),
        ),
    ],
  );
}
