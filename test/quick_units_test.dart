import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/catalog.dart';
import 'package:grocery_pos/features/master_data/products/domain/usecases/quick_units.dart';

UnitPlan make({bool carton = true, bool nested = true, String n = '٦',
    String code = '003', List<PackDraft>? current}) => QuickUnits.build(
  current: current ?? const [PackDraft(name:'حبة',base:true,preferred:true)],
  piece:'حبة', pack:'استيكة', carton:'كرتونة', isCarton:carton, nested:nested,
  pieces:n, packsPerCarton:'٤', pieceCode:'001', packCode:'002',
  cartonCode:code, cost:'٠٫٧٥٠', sale:'1.250',
);

void main() {
  test('Nested units have independent codes and one stock basis', () {
    final p = make();
    expect(p.units.map((e)=>e.factor), [1,6,24]);
    expect(p.productCode, '001');
    expect(p.units.last.code, '003');
    expect(p.units[1].code, '002');
    expect(p.units.last.cost, 18);
    expect(p.units.last.sale, 30);
    expect(p.units.last.available(48,false),2);
    expect(p.units[1].available(48,false),8);
    expect(make(current:p.units).units.length,3);
  });
  test('Direct carton and standalone pack', () {
    expect(make(nested:false,n:'12').units.last.factor,12);
    expect(make(nested:false,n:'12').units.length,2);
    expect(make(carton:false).units.last.factor,6);
  });
  test('Reject invalid factors and repeated barcode', () {
    for (final value in ['', '0','1','2.5','1000001']) {
      expect(()=>make(n:value),throwsA(UnitProblem.count));
    }
    expect(()=>make(code:'002'),throwsA(UnitProblem.duplicate));
    expect(()=>make(code:'001'),throwsA(UnitProblem.duplicate));
    expect(()=>make(current:make().units,n:'8'),throwsA(UnitProblem.conflict));
  });
}
