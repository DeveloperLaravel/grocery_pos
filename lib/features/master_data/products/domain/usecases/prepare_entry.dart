import 'package:injectable/injectable.dart';
import '../entities/catalog.dart';
import '../entities/product/product.dart';
import '../entities/purchase_input.dart';
import 'quick_units.dart';

@lazySingleton
class PrepareEntry {
  const PrepareEntry();

  EntryPlan call(EntryInput input, {required int? actor, required DateTime now, List<String> photos = const []}) {
    String read(EntryField field) => input.fields[field]?.trim() ?? '';
    final name = read(EntryField.name);
    if (name.isEmpty || name.length > 150) throw EntryIssue.name;
    final box = input.unit == BuyUnit.carton;
    final pack = input.unit == BuyUnit.pack || box && input.nested;
    final decimal = input.unit == BuyUnit.kg || input.unit == BuyUnit.litre;
    int count(EntryField f) {
      try { return QuickUnits.count(read(f)); }
      on UnitProblem { throw EntryIssue.count; }
    }
    int money(EntryField f) {
      try { return QuickUnits.mills(read(f)); }
      on UnitProblem { throw EntryIssue.price; }
    }
    final pieces = pack || box ? count(EntryField.pieces) : 1;
    final factor = box && pack ? pieces * count(EntryField.packs) : pieces;
    if (factor > 1000000) throw EntryIssue.count;
    final purchase = money(EntryField.cost);
    final sell = money(EntryField.sale);
    if (sell <= 0 || sell * factor > 9000000000000) throw EntryIssue.price;
    final baseMills = (purchase + factor ~/ 2) ~/ factor;
    if (purchase > 0 && baseMills == 0) throw EntryIssue.price;
    double amount(EntryField f, EntryIssue issue) {
      final raw = QuickUnits.digits(read(f)).replaceAll('٫','.').replaceAll(',','.');
      if (raw.isEmpty) return 0;
      if (!(decimal ? RegExp(r'^\d{1,9}(\.\d{1,3})?$') : RegExp(r'^\d{1,9}$')).hasMatch(raw)) {
        throw issue;
      }
      return double.parse(raw);
    }
    final qty = amount(EntryField.quantity, EntryIssue.quantity);
    final limit = read(EntryField.minimum).isEmpty ? null : amount(EntryField.minimum, EntryIssue.limit);
    if ((qty > 0 || limit != null) && input.store == null) throw EntryIssue.store;
    if (qty > 0 && (actor == null || actor <= 0)) throw EntryIssue.account;
    if (qty * factor > 1000000000 || qty * purchase > 9000000000000) {
      throw EntryIssue.quantity;
    }
    String label(String ar, String en) => input.english ? en : ar;
    final base = switch (input.unit) {
      BuyUnit.kg => label('كيلو','Kilogram'),
      BuyUnit.litre => label('لتر','Litre'),
      _ => label('حبة','Piece'),
    };
    final seen = <String>{};
    String code(EntryField field) {
      final value = read(field);
      if (value.length > 100 || value.isNotEmpty && !seen.add(value)) {
        throw EntryIssue.barcode;
      }
      return value;
    }
    PackDraft additional(String unit, int mult, EntryField barcode, EntryField overridePrice, int order) {
      final price = read(overridePrice).isEmpty ? sell * mult : money(overridePrice);
      if (price <= 0) throw EntryIssue.price;
      return PackDraft(name:unit, factor:mult.toDouble(), order:order,
        code:code(barcode), cost:((purchase * mult + factor ~/ 2) ~/ factor) / 1000,
        sale:price / 1000);
    }
    final units = [
      PackDraft(name:base,base:true,preferred:true,cost:baseMills/1000,
        sale:sell/1000,code:code(EntryField.pieceCode)),
      if (pack) additional(label('استيكة','Pack'),pieces,EntryField.packCode,EntryField.packSale,1),
      if (box) additional(label('كرتونة','Carton'),factor,EntryField.cartonCode,EntryField.cartonSale,2),
    ];
    PackDraft.validate(units, decimal);
    final opening = qty == 0 ? null : StockEntry(store:input.store!, actor:actor!,
      unit:units.last.name, quantity:qty, cost:purchase/1000, factor:factor.toDouble(),
      date:now, token:now.microsecondsSinceEpoch.toString());
    final product = ProductDraft(name:name, createdAt:now, updatedAt:now,
      categoryId:input.category, brandId:input.brand,
      description:read(EntryField.description).isEmpty ? null : read(EntryField.description),
      productType:input.unit==BuyUnit.kg ? 'weight' : input.unit==BuyUnit.litre ? 'volume' : 'piece',
      baseUnit:base, allowDecimalQuantity:decimal, costPrice:units.first.cost,
      salePrice:units.first.sale, minStock:limit ?? 5.0);
    return (product:product,
      changes:CatalogChanges(photos:List<String>.unmodifiable(photos),units:List<PackDraft>.unmodifiable(units),
        opening:opening,store:input.store,minimum:limit),
      stock:qty*factor, value:qty*purchase/1000, profit:(sell-purchase/factor)/1000,
      rounded:purchase % factor != 0);
  }
}
