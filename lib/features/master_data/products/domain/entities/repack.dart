import 'catalog.dart';

class Repack {
  final int id, actor, revision, ratio;
  final String name;
  final double sale;
  final ProductOptions snapshot;
  Repack(
    this.id,
    this.actor,
    this.revision,
    this.snapshot,
    String label,
    this.ratio,
    this.sale,
  ) : name = label.trim() {
    if (actor <= 0 ||
        name.isEmpty ||
        name.length > 40 ||
        ratio < 2 ||
        ratio > 1000000 ||
        !sale.isFinite ||
        sale <= 0 ||
        sale > 1e9 ||
        (sale * 1000 - (sale * 1000).round()).abs() > 1e-6 ||
        snapshot.units.any(
          (u) => u.name.trim().toLowerCase() == name.toLowerCase(),
        ) ||
        snapshot.balances.values.any(
          (v) => !v.isFinite || v < 0 || v * ratio > 9007199254740991,
        ) ||
        snapshot.units
                .where((u) => u.base && u.active && u.factor == 1)
                .length !=
            1) {
      throw const FormatException();
    }
    PackDraft.validate(packs, snapshot.decimal);
  }
  PackDraft get source => snapshot.units.singleWhere((u) => u.base);
  double get cost => double.parse(amountText(source.cost / ratio));
  List<PackDraft> get packs => [
    PackDraft(name: name, base: true, preferred: true, cost: cost, sale: sale),
    for (final u in snapshot.units)
      PackDraft(
        name: u.name,
        order: u.order + 1,
        factor: u.factor * ratio,
        cost: u.cost,
        sale: u.sale,
        active: u.active,
      ),
  ];
  Map<int, double> get after =>
      snapshot.balances.map((k, v) => MapEntry(k, v * ratio));
  bool matches(ProductOptions o) {
    if (snapshot.type != o.type ||
        snapshot.decimal != o.decimal ||
        snapshot.barcode != o.barcode ||
        o.units.length != snapshot.units.length ||
        o.balances.length != snapshot.balances.length ||
        o.balances.entries.any((e) => snapshot.balances[e.key] != e.value)) {
      return false;
    }
    for (final a in o.units) {
      final b = snapshot.units.where((u) => u.id == a.id).firstOrNull;
      if (b == null ||
          (
                a.name,
                a.factor,
                a.cost,
                a.sale,
                a.active,
                a.base,
                a.preferred,
                a.code,
                a.order,
              ) !=
              (
                b.name,
                b.factor,
                b.cost,
                b.sale,
                b.active,
                b.base,
                b.preferred,
                b.code,
                b.order,
              )) {
        return false;
      }
    }
    return true;
  }
}
