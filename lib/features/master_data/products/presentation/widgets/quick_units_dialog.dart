import 'package:flutter/material.dart';
import '../../domain/entities/catalog.dart';
import '../../domain/usecases/quick_units.dart';
import 'unit_text.dart';

class QuickUnitsDialog extends StatefulWidget {
  const QuickUnitsDialog({super.key, required this.units, required this.carton,
    required this.barcode, required this.names, required this.cost, required this.sale});
  final List<PackDraft> units;
  final List<String> names;
  final bool carton;
  final String barcode, cost, sale;

  @override
  State<QuickUnitsDialog> createState() => _QuickUnitsDialogState();
}

class _QuickUnitsDialogState extends State<QuickUnitsDialog> {
  final fields = List.generate(7, (_) => TextEditingController());
  bool nested = false;
  bool attempted = false;
  @override
  void initState() {
    super.initState();
    final pack = widget.units.where((u)=>u.name==widget.names[2]).firstOrNull;
    final box = widget.units.where((u)=>u.name==widget.names[3]).firstOrNull;
    nested = widget.carton && pack != null &&
        (box == null || box.factor > pack.factor && box.factor % pack.factor == 0);
    fields[0].text = widget.barcode;
    fields[1].text = pack?.code ?? '';
    fields[2].text = box?.code ?? '';
    final first = widget.carton && !nested ? box : pack;
    if (first != null) fields[3].text = quantityText(first.factor);
    if (nested && box != null && pack != null) {
      fields[4].text = quantityText(box.factor / pack.factor);
    }
    fields[5].text = widget.cost;
    fields[6].text = widget.sale == '0' ? '' : widget.sale;
  }

  @override
  void dispose() {
    for (final c in fields) { c.dispose(); }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String t(String ar, String en) => trUnit(context, ar, en);
    final box = widget.carton;
    final names = widget.names;
    String v(int i) => fields[i].text;
    UnitPlan? plan;
    String? error;
    try {
      plan = QuickUnits.build(current:widget.units,piece:names[0],pack:names[2],
        carton:names[3],isCarton:box,nested:nested,pieces:v(3),packsPerCarton:v(4),
        pieceCode:v(0),packCode:v(1),cartonCode:v(2),cost:v(5),sale:v(6));
    } on UnitProblem catch (e) {
      error = switch(e) {
        UnitProblem.count => t('أدخل عددًا صحيحًا من 2 إلى مليون لكل عبوة، بما فيها الكرتونة كاملة.','Enter 2–1,000,000 whole units, including the full carton total.'),
        UnitProblem.price => t('راجع التكلفة وسعر بيع الحبة. أدخل سعر بيع موجبًا حتى 3 منازل عشرية.','Check cost and enter a positive piece price with up to 3 decimals.'),
        UnitProblem.duplicate => t('الباركود مكرر. امسح رمزًا مختلفًا لكل وحدة.','Use a different barcode for each unit.'),
        UnitProblem.conflict => t('راجع الوحدة المضافة سابقًا. غيّر معاملها أو رمزها من تعديل الوحدة.','Edit the existing unit to change its factor or code.'),
        UnitProblem.base => t('اختر الحبة كوحدة أساسية وافتراضية أولًا.','Select Piece as the base and default unit first.'),
      };
    }
    Widget field(int i, String label) => Padding(
      padding: const EdgeInsets.only(bottom:12),
      child: TextField(
        key: ObjectKey(fields[i]), controller: fields[i],
        autofocus: i == (box ? 2 : 1),
        textDirection: TextDirection.ltr, textInputAction: TextInputAction.next,
        keyboardType: i < 3 ? TextInputType.text : TextInputType.numberWithOptions(decimal:i>=5),
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(labelText:label, border:const OutlineInputBorder(),
          prefixIcon:i<3 ? const Icon(Icons.barcode_reader) : null),
      ),
    );
    Widget scan(int i,String name) => field(i,t('امسح باركود $name (اختياري)','Scan $name barcode (optional)'));
    final ready = plan;
    String? equivalent;
    if (error != null && !attempted) {
      try {
        final n = QuickUnits.count(v(3));
        final factor = nested ? n * QuickUnits.count(v(4)) : n;
        if (factor <= 1000000) {
          equivalent = '1 ${names[box ? 3 : 2]} = $factor ${names[0]}';
        }
      } on UnitProblem {
        // Wait until both counts are complete.
      }
    }
    return AlertDialog(
      scrollable:true,
      title:Text(t('تجهيز ${names[box?3:2]}','Set up ${names[box?3:2]}')),
      content:SizedBox(width:460,child:Column(
        crossAxisAlignment:CrossAxisAlignment.stretch,children:[
          const SizedBox(height:6),
          if(box) scan(2,names[3]),
          if(box) SwitchListTile(contentPadding:EdgeInsets.zero,
            title:Text(t('الكرتونة فيها استيكات','Carton contains packs')),
            value:nested,onChanged:(value)=>setState((){
              nested=value;
              fields[3].clear();
              fields[4].clear();
              attempted=false;
            })),
          if(nested) field(4,t('كم استيكة في الكرتونة؟','Packs per carton')),
          if(!box || nested) scan(1,names[2]),
          field(3,box && !nested ? t('كم حبة في الكرتونة؟','Pieces per carton')
            : t('كم حبة في الاستيكة؟','Pieces per pack')),
          if (equivalent != null)
            Padding(padding:const EdgeInsets.only(bottom:12),child:Text(equivalent)),
          scan(0,names[0]),
          field(5,t('تكلفة الحبة','Cost per piece')),
          field(6,t('سعر بيع الحبة','Selling price per piece')),
          if(ready!=null) ...[
            for(final u in ready.units.where((u)=>!u.base))
              Text('${u.equivalent(names[0])}  •  ${t("البيع","Sale")} ${amountText(u.sale)}'),
            Text(t('تُحسب أسعار الوحدات الجديدة عند التطبيق. يمكنك تعديلها قبل حفظ المنتج.',
              'New unit prices are calculated on Apply. Edit them before saving the product.')),
          ],
          if(error!=null && attempted) Text(error,style:TextStyle(color:Theme.of(context).colorScheme.error)),
        ])),
      actions:[
        TextButton(onPressed:()=>Navigator.pop(context),child:Text(t('إلغاء','Cancel'))),
        FilledButton(onPressed:(){
          if(ready==null){setState(()=>attempted=true);return;}
          Navigator.pop(context,ready);
        },child:Text(t('تطبيق الوحدات','Apply units'))),
      ],
    );
  }
}
