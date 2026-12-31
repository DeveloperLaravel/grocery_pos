import '../entities/catalog.dart';

enum UnitProblem { count, price, duplicate, conflict, base }

typedef UnitPlan = ({List<PackDraft> units, String productCode});

class QuickUnits {
  static String digits(String raw) {
    var value = raw.trim();
    for (var i = 0; i < 10; i++) {
      value = value.replaceAll('٠١٢٣٤٥٦٧٨٩'[i], '$i')
          .replaceAll('۰۱۲۳۴۵۶۷۸۹'[i], '$i');
    }
    return value;
  }

  static int count(String raw) {
    final n = int.tryParse(digits(raw), radix: 10);
    if (n == null || n < 2 || n > 1000000) throw UnitProblem.count;
    return n;
  }

  static int mills(String raw) {
    final s = digits(raw).replaceAll('٫', '.').replaceAll(',', '.');
    if (!RegExp(r'^\d{1,9}(\.\d{1,3})?$').hasMatch(s)) throw UnitProblem.price;
    final parts = s.split('.');
    return int.parse(parts.first) * 1000 +
        (parts.length == 1 ? 0 : int.parse(parts.last.padRight(3, '0')));
  }

  static UnitPlan build({
    required List<PackDraft> current,
    required String piece,
    required String pack,
    required String carton,
    required bool isCarton,
    required bool nested,
    required String pieces,
    required String packsPerCarton,
    required String pieceCode,
    required String packCode,
    required String cartonCode,
    required String cost,
    required String sale,
  }) {
    final base = current.singleWhere((u) => u.base);
    if (base.name != piece || !base.preferred) throw UnitProblem.base;
    final n = count(pieces);
    final total = isCarton && nested ? n * count(packsPerCarton) : n;
    if (total > 1000000) throw UnitProblem.count;
    final buy = mills(cost), sell = mills(sale);
    if (sell == 0 || sell * total > 9000000000000 ||
        buy * total > 9000000000000) {
      throw UnitProblem.price;
    }
    final result = [
      PackDraft(name: piece, base: true, preferred: true,
          cost: buy / 1000, sale: sell / 1000),
      ...current.where((u) => !u.base),
    ];
    void add(String name, int factor, String code) {
      final index = result.indexWhere((u) => u.name.toLowerCase()==name.toLowerCase());
      final old = index < 0 ? null : result[index];
      if (old != null && (old.factor != factor || !old.active ||
          old.code.isNotEmpty && old.code != code.trim())) {
        throw UnitProblem.conflict;
      }
      final unit = PackDraft(
        name: name, order: old?.order ?? result.length,
        factor: factor.toDouble(), code: code.trim(),
        cost: old?.cost ?? buy * factor / 1000,
        sale: old?.sale ?? sell * factor / 1000,
      );
      if (index < 0) {
        result.add(unit);
      } else {
        result[index] = unit;
      }
    }
    if (!isCarton || nested) add(pack, n, packCode);
    if (isCarton) add(carton, total, cartonCode);
    final codes = <String>{};
    for (final code in [pieceCode, ...result.map((u) => u.code)]) {
      if (code.trim().isNotEmpty && !codes.add(code.trim())) {
        throw UnitProblem.duplicate;
      }
    }
    try {
      PackDraft.validate(result, false);
    } on StateError {
      throw UnitProblem.conflict;
    }
    return (units: List<PackDraft>.unmodifiable(result), productCode: pieceCode.trim());
  }
}
