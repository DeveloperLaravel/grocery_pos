import 'package:injectable/injectable.dart';
import '../entities/workspace.dart';
import '../repositories/workspace_repository.dart';

@injectable
class StoreActions {
  final WorkspaceRepository repository;
  StoreActions(this.repository);
  bool get isManager => repository.isManager;
  static const setupPath = '/store-setup';

  Future<String?> setupRedirect(String path) async {
    final empty = await repository.isEmpty();
    if (!empty) return path == setupPath ? '/home' : null;
    if (!isManager) return path == '/staff' ? null : '/staff';
    return path == setupPath ? null : setupPath;
  }

  static bool validShop(String name) =>
      name.trim().runes.length >= 2 && name.length <= 150;
  static String defaultTerminal(bool english) =>
      english ? 'Checkout 1' : 'كاشير 1';

  static Setup prepare(Setup draft) {
    final terminal = draft.terminal.trim();
    return (
      name: draft.name.trim(),
      phone: draft.phone.trim(),
      address: draft.address.trim(),
      terminal: terminal.isEmpty ? defaultTerminal(draft.english) : terminal,
      english: draft.english,
    );
  }

  Future<Workspace> load(LaunchScreen screen) async {
    final w = await repository.inspect();
    if (screen == LaunchScreen.sale && !w.canSell) throw LaunchIssue.access;
    if (screen != LaunchScreen.home && screen != LaunchScreen.sale && !w.admin) {
      throw LaunchIssue.access;
    }
    return w;
  }

  bool needsSetup(Workspace w) => w.admin && w.empty;
  Desk? resume(Workspace w) {
    if (!w.canSell) return null;
    final active = w.desks.where((d) => d.shift != null);
    return active.length == 1 ? active.single : null;
  }

  Future<void> create(Setup s, Workspace w) async {
    if (!w.admin) throw LaunchIssue.access;
    if (!w.empty) throw LaunchIssue.changed;
    final setup = prepare(s);
    if (!validShop(setup.name) || setup.terminal.length > 100 ||
        setup.phone.length > 30 || setup.address.length > 250) {
      throw LaunchIssue.invalidShop;
    }
    await repository.create(setup, w.staff);
  }

  static int parseCash(String input) {
    var text = input.trim().replaceAll('٫','.').replaceAll(',','.');
    for (var i=0; i<10; i++) {
      text = text.replaceAll('٠١٢٣٤٥٦٧٨٩'[i], '$i').replaceAll('۰۱۲۳۴۵۶۷۸۹'[i], '$i');
    }
    if (!RegExp(r'^[0-9]{1,10}(\.[0-9]{1,3})?$').hasMatch(text)) {
      throw LaunchIssue.invalidCash;
    }
    final parts = text.split('.');
    return int.parse(parts.first)*1000 +
        (parts.length == 1 ? 0 : int.parse(parts.last.padRight(3,'0')));
  }

  Future<int> enter(Workspace w, Desk d, String amount) async {
    if (!w.canSell || !w.desks.contains(d)) throw LaunchIssue.access;
    if (d.occupied) throw LaunchIssue.busy;
    return repository.enter(w.staff, d.id, d.shift,
        d.shift == null ? parseCash(amount) : null);
  }
}

@injectable
class ResetBusiness {
  final ResetRepository repository;
  ResetBusiness(this.repository);
  Future<ResetReport> inspectReset() => repository.inspectReset();
  Future<String> call(String password, ResetKind mode, String folder, bool english) =>
      repository.reset(password,mode,folder,english);
}
