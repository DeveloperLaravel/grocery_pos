import '../entities/checkout.dart';
import '../entities/counter_visual.dart';

extension CatalogSelection on Checkout {
  int? barcodeId(String input) {
    final key = codes[input.trim()];
    return key != null && products.containsKey(key) ? key : null;
  }

  ({
    List<String> groups,
    Map<int, List<int>> choices,
    List<CounterItem> items,
    int? code,
  })
  selectCatalog(
    CounterVisuals visuals,
    Map<int, int> chosen,
    String query,
    String? category,
  ) {
    final d = this;
    final q = query.trim().toLowerCase();
    final code = barcodeId(query);
    final groups =
        visuals.values
            .map((m) => m.category)
            .whereType<String>()
            .toSet()
            .toList()
          ..sort();
    final choices = <int, List<int>>{};
    for (final id in d.products.keys) {
      (choices[d.productOf(id)] ??= []).add(id);
    }
    final items = d.products.values.where((p) {
      if (code != null) return p.id == code;
      final product = d.productOf(p.id);
      final selection = chosen[product];
      if (p.id !=
          (selection != null && d.products.containsKey(selection)
              ? selection
              : product)) {
        return false;
      }
      return (category == null || visuals[product]?.category == category) &&
          p.name.toLowerCase().contains(q);
    }).toList();

    return (groups: groups, choices: choices, items: items, code: code);
  }
}
