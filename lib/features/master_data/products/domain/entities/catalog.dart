class CatalogIndex {
  final Map<int, List<PackDraft>> units;
  final Map<int, List<String>> codes;
  final Map<int, String> photos;
  final Map<int, String> categories;
  final Map<int, String> brands;
  CatalogIndex({
    this.units = const {},
    Map<int, List<String>> codes = const {},
    Map<int, String> photos = const {},
    Map<int, String> categories = const {},
    Map<int, String> brands = const {},
  }) : codes = Map.unmodifiable(
         codes.map(
           (id, values) => MapEntry(id, List<String>.unmodifiable(values)),
         ),
       ),
       photos = Map.unmodifiable(photos),
       categories = Map.unmodifiable(categories),
       brands = Map.unmodifiable(brands);
}

class CatalogChanges {
  final String barcode;
  final int? store;
  final double? minimum;
  final List<String> photos;
  final List<PackDraft>? units;
  final StockEntry? opening;
  const CatalogChanges({
    this.barcode = '',
    this.store,
    this.minimum,
    this.photos = const [],
    this.units,
    this.opening,
  });
}

typedef ProductOptions = ({
  List<PackDraft> units,
  Map<int, double> balances,
  bool untouched,
  bool decimal,
  String type,
  List<String> history,

  String barcode,
  Map<int, String> stores,
  Map<int, double> limits,
  int? mainStore,
});

const packSuggestions = {
  'piece': ['حبة', 'علبة', 'استيكة', 'كرتونة', 'باكو'],
  'weight': ['جرام', 'كيلو', 'طن'],
  'volume': ['مل', 'لتر'],
};
String amountText(double n) => n.toStringAsFixed(3);
String quantityText(double n) =>
    n.toStringAsFixed(6).replaceFirst(RegExp(r'\.?0+$'), '');
String profitText(double cost, double sale) {
  final profit = sale - cost;
  final margin = sale > 0
      ? '${(100 * profit / sale).toStringAsFixed(1)}%'
      : '—';
  return 'الربح ${amountText(profit)} د.ل  •  هامش الربح $margin${profit < 0 ? '\nتنبيه • سعر البيع أقل من التكلفة' : ''}';
}

class PackDraft {
  final int id, order;
  final String name, code;
  final double factor, cost, sale;
  final bool base, preferred, active;
  const PackDraft({
    this.id = 0,
    required this.name,
    this.code = '',
    this.order = 0,
    this.factor = 1,
    this.cost = 0,
    this.sale = 0,
    this.base = false,
    this.preferred = false,
    this.active = true,
  });
  PackDraft asBase(bool value) => PackDraft(
    id: id,
    name: name,
    code: code,
    order: order,
    factor: factor,
    cost: cost,
    sale: sale,
    base: value,
    preferred: preferred,
    active: active,
  );
  PackDraft select(bool value) => PackDraft(
    id: id,
    name: name,
    code: code,
    order: order,
    factor: factor,
    cost: cost,
    sale: sale,
    base: base,
    preferred: value,
    active: active,
  );
  double available(double stock, bool decimal) =>
      decimal ? stock / factor : (stock / factor).floorToDouble();
  String equivalent(String baseName) =>
      '1 $name = ${quantityText(factor)} $baseName';
  static void validate(List<PackDraft> packs, bool decimal) {
    if (packs.where((u) => u.base).length != 1 ||
        packs.where((u) => u.preferred).length != 1) {
      throw StateError('حدد وحدة أساسية ووحدة بيع افتراضية واحدة');
    }
    final names = <String>{}, codes = <String>{};
    for (final u in packs) {
      if (u.name.trim().isEmpty || !names.add(u.name.trim().toLowerCase())) {
        throw StateError('اسم الوحدة فارغ أو مكرر');
      }
      if (u.code.isNotEmpty && !codes.add(u.code.trim())) {
        throw StateError('باركود مكرر');
      }
      if (!u.factor.isFinite ||
          u.factor <= 0 ||
          u.base && u.factor != 1 ||
          !decimal && u.factor != u.factor.truncate()) {
        throw StateError('راجع معامل التحويل والكسور');
      }
      if (!u.active && (u.base || u.preferred)) {
        throw StateError('الوحدة الأساسية والافتراضية يجب أن تكونا نشطتين');
      }
      if ([u.cost, u.sale].any(
        (v) => v.isFinite && ((v * 1000) - (v * 1000).round()).abs() > 0.000001,
      )) {
        throw StateError('الأسعار تقبل حتى ثلاث خانات عشرية');
      }
      if (u.order < 0 || [u.cost, u.sale].any((v) => !v.isFinite || v < 0)) {
        throw StateError('راجع أسعار وترتيب الوحدات');
      }
    }
  }
}

enum StockAction { opening, add, count, transfer }

class StockEntry {
  final int store, actor;
  final int? target;
  final String unit, note, token;
  final double quantity, cost, factor;
  final DateTime date;
  final StockAction action;
  const StockEntry({
    required this.store,
    required this.actor,
    this.target,
    required this.unit,
    required this.quantity,
    required this.cost,
    required this.factor,
    required this.date,
    required this.token,
    this.note = '',
    this.action = StockAction.opening,
  });
  double get baseQuantity => quantity * factor;
  double get total => quantity * cost;
}

typedef CatalogEdit = ({
  int product,
  List<PackDraft>? units,
  StockEntry? stock,
  bool? active,
});
