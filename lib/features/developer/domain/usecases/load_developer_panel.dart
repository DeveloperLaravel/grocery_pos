import 'package:injectable/injectable.dart';
import '../entities/developer_license.dart';
import 'developer_guard.dart';

typedef PanelSnapshot = ({
  PanelInfo info,
  List<Permission> sections,
  Permission? selected,
  String? result,
  bool compact,
});

@injectable
class LoadDeveloperPanel {
  final DeveloperGuard guard;
  LoadDeveloperPanel(this.guard);
  Future<PanelSnapshot?> call(Permission? requested, bool compact) async {
    final info = await guard.panel();
    if (info == null) return null;
    final rights = info.license.permissions;
    final selected =
        rights.contains(requested) &&
            requested != Permission.dashboard &&
            requested != Permission.saleOverride
        ? requested
        : null;
    String? result;
    if (selected != null && selected != Permission.settings) {
      try {
        result = await guard.inspect(selected);
      } catch (_) {
        result = 'تعذر تحميل البيانات. أعد التحقق من الصلاحيات.';
      }
    }
    return (
      info: info,
      sections: [
        for (final p in Permission.values)
          if (p != Permission.dashboard &&
              p != Permission.saleOverride &&
              rights.contains(p))
            p,
      ],
      selected: selected,
      result: result,
      compact: compact && rights.contains(Permission.settings),
    );
  }

  Future<bool> mayOpen(DeveloperDestination destination) async {
    final rights = await guard.access();
    return rights.contains(Permission.dashboard) &&
        rights.contains(
          destination == DeveloperDestination.sales
              ? Permission.saleOverride
              : Permission.licenses,
        );
  }
}
