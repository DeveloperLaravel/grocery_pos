import 'package:flutter/material.dart';
import '../../domain/entities/workspace.dart';
import '../../../../core/l10n/launch_text.dart';

class ShiftForm extends StatefulWidget {
  final List<Desk> desks;
  final void Function(Desk,String) enter;
  const ShiftForm(this.desks,this.enter,{super.key});
  @override
  State<ShiftForm> createState()=>_ShiftFormState();
}

class _ShiftFormState extends State<ShiftForm> {
  final amount=TextEditingController();
  @override
  void dispose(){amount.dispose();super.dispose();}
  @override
  Widget build(BuildContext context) {
    final t=context.tr;
    return Center(child:SingleChildScrollView(padding:const EdgeInsets.all(16),
      child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:490),
        child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
          if(widget.desks.any((d)=>!d.occupied && d.shift==null))
            TextField(controller:amount,keyboardType:const TextInputType.numberWithOptions(decimal:true),
              decoration:InputDecoration(labelText:t('نقدية الافتتاح بالدينار','Opening cash in LYD'),
                helperText:t('اكتب 0 إذا كان الدرج فارغًا','Enter 0 for an empty drawer'))),
          const SizedBox(height:14),
          for(final d in widget.desks)
            Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(
              crossAxisAlignment:CrossAxisAlignment.stretch,children:[
                Text(d.name,style:Theme.of(context).textTheme.titleMedium),
                const SizedBox(height:10),
                FilledButton(onPressed:d.occupied?null:()=>widget.enter(d,amount.text),
                  child:Text(d.occupied?t('مستخدم في وردية أخرى','In use by another cashier'):
                    d.shift!=null?t('متابعة البيع','Resume sale'):t('فتح الوردية وبدء البيع','Open shift and sell'))),
              ]))),
        ]))));
  }
}
