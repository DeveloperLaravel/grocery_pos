import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/features/master_data/products/data/datasources/catalog_dao.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/purchase_input.dart';
import 'package:grocery_pos/features/master_data/products/domain/usecases/prepare_entry.dart';

EntryPlan plan({BuyUnit unit=BuyUnit.carton, bool nested=true, int? store=1,
    Map<EntryField,String> fields=const {}, int? actor=7}) {
  const prepare=PrepareEntry();
  return prepare((
    english:false,unit:unit,nested:nested,store:store,category:null,brand:null,
    fields:{
      EntryField.name:'مياه',EntryField.pieces:'٦',EntryField.packs:'٤',
      EntryField.quantity:'١٠',EntryField.cost:'١٨',EntryField.sale:'١٫٠٠٠',
      EntryField.pieceCode:'001',EntryField.packCode:'002',EntryField.cartonCode:'003',
      ...fields,
    },
  ),actor:actor,now:DateTime(2026,1,1));
}

void main(){
  test('Purchase cost is for one carton. Stock is counted only once.',(){
    final p=plan();
    expect(p.product.costPrice,0.75);
    expect(p.product.quantity,0);
    expect(p.changes.units!.map((u)=>u.factor),[1,6,24]);
    expect(p.changes.units!.map((u)=>u.sale),[1,6,24]);
    expect(p.changes.units!.map((u)=>u.code),['001','002','003']);
    expect(p.changes.opening!.cost,18);
    expect(p.stock,240);
    expect(p.value,180);
    expect(p.profit,0.25);
  });
  test('Rounding keeps the supplier price and manual sale override',(){
    final p=plan(nested:false,fields:{
      EntryField.pieces:'3',EntryField.cost:'10',EntryField.cartonSale:'12',
    });
    expect(p.product.costPrice,3.333);
    expect(p.rounded,true);
    expect(p.changes.units!.last.cost,10);
    expect(p.changes.units!.last.sale,12);
    expect(p.changes.opening!.total,100);
  });
  test('Zero opening, kilogram quantities and validation',(){
    expect(plan(store:null,fields:{EntryField.quantity:''}).changes.opening,isNull);
    expect(plan(unit:BuyUnit.kg,fields:{EntryField.quantity:'٠٫٥'}).stock,0.5);
    expect(plan(unit:BuyUnit.pack).stock,60);
    expect(plan(unit:BuyUnit.piece).stock,10);
    expect(()=>plan(fields:{EntryField.packCode:'001'}),throwsA(EntryIssue.barcode));
    expect(()=>plan(fields:{EntryField.pieces:'2.5'}),throwsA(EntryIssue.count));
    expect(()=>plan(fields:{EntryField.quantity:'1.1'}),throwsA(EntryIssue.quantity));
    expect(()=>plan(actor:null),throwsA(EntryIssue.account));
    expect(()=>plan(store:null),throwsA(EntryIssue.store));
  });
  test('Drift saves one opening and rolls back a conflicting barcode',()async{
    final db=AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final dao=CatalogDao(db);
    final store=await db.into(db.stores).insert(StoresCompanion.insert(name:'Main'));
    final p=plan(store:store);
    Future<int> save(String name)=>dao.save(()=>db.productsDao.createProductWithBaseUnit(
      product:ProductsCompanion.insert(name:name,baseUnit:Value(p.product.baseUnit),
        costPrice:Value(p.product.costPrice),salePrice:Value(p.product.salePrice)),
      unitName:p.product.baseUnit),p.changes);
    final id=await save('Water');
    expect((await dao.options(id)).balances[store],240);
    expect(await db.select(db.stockMovements).get(),hasLength(1));
    final linked=await db.customSelect('SELECT b.barcode,u.conversion_factor AS factor '
      'FROM product_barcodes b JOIN product_units u ON b.product_unit_id=u.id ORDER BY b.barcode').get();
    expect(linked.map((r)=>r.read<double>('factor')),[1,6,24]);
    await expectLater(save('Conflict'),throwsA(isA<StateError>()));
    expect(await db.select(db.products).get(),hasLength(1));
    expect(await db.select(db.stockMovements).get(),hasLength(1));
  });
}
