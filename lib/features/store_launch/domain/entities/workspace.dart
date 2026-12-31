enum LaunchIssue { access, invalidShop, invalidCash, missingDevice, busy, changed, storage }
enum LaunchScreen { home, sale, terminals, registers }
typedef Terminal = ({int id, int store, String name, String site, String code});
typedef Desk = ({int id, String name, int? shift, bool occupied});
typedef Setup = ({String name, String phone, String address, String terminal, bool english});
class Workspace {
  final bool admin, empty, canSell, hasProducts, hasStock, hasSales;
  final int staff;
  final List<Terminal> terminals;
  final List<Desk> desks;
  const Workspace({required this.admin, required this.staff, required this.empty,
    required this.canSell, required this.hasProducts, required this.hasStock,
    required this.hasSales, required this.terminals, required this.desks});
}

typedef ResetReport = ({int products, int stores, int staff, int shifts,
    int pending, int? lastReset, bool protection, bool versionOk, bool relations});
enum ResetKind { activity, training, owner }
class ResetFailure implements Exception {
  final String message;
  const ResetFailure(this.message);
}
