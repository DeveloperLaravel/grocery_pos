import '../../../../core/l10n/launch_text.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/workspace.dart';

class SetupForm extends StatefulWidget {
  final ValueChanged<Setup> submit;
  const SetupForm(this.submit,{super.key});
  @override
  State<SetupForm> createState()=>_SetupFormState();
}

class _SetupFormState extends State<SetupForm> {
  final shop=TextEditingController();
  final phone=TextEditingController();
  final address=TextEditingController();
  final terminal=TextEditingController(text:'POS 1');
  int step=0;
  @override
  void dispose(){
    for(final c in [shop,phone,address,terminal]) {c.dispose();}
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    final t=context.tr;
    final theme=Theme.of(context);
    Widget field(TextEditingController c,String title,int limit)=>Padding(
      padding:const EdgeInsets.only(top:12),
      child:TextField(controller:c,maxLength:limit,textInputAction:TextInputAction.next,
        decoration:InputDecoration(labelText:title,counterText:'')),
    );
    return Center(child:SingleChildScrollView(padding:const EdgeInsets.all(16),
      child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:560),
       child:Card(child:Padding(padding:const EdgeInsets.all(22),child:Column(
        crossAxisAlignment:CrossAxisAlignment.stretch,children:[
          Text(t('تجهيز المتجر','Set up your store'),style:theme.textTheme.headlineSmall),
          const SizedBox(height:12),
          LinearProgressIndicator(value:(step+1)/3),
          const SizedBox(height:16),
          if(step==0)...[
            Text(t('١ من ٣ • اسم المتجر سيُستخدم للمخزن الرئيسي','1 of 3 • The main store uses this name')),
            field(shop,t('اسم المتجر','Store name'),150),
            field(phone,t('الهاتف (اختياري)','Phone (optional)'),30),
            field(address,t('العنوان (اختياري)','Address (optional)'),250),
          ] else if(step==1)...[
            Text(t('٢ من ٣ • ربط جهاز البيع الحالي','2 of 3 • Link this terminal')),
            field(terminal,t('اسم جهاز البيع','Terminal name'),100),
            const SizedBox(height:14),
            Text(t('سيُضاف صندوق رئيسي لهذا الجهاز. يمكنك إضافة أجهزة أخرى من الإعدادات.',
              'A main drawer will be linked to this device. Add other terminals in settings.')),
          ] else ...[
            Text(t('٣ من ٣ • راجع البيانات','3 of 3 • Review')),
            ListTile(leading:const Icon(Icons.storefront),title:Text(shop.text),
              subtitle:Text([phone.text,address.text].where((s)=>s.isNotEmpty).join(' • '))),
            ListTile(leading:const Icon(Icons.point_of_sale),title:Text(terminal.text),
              subtitle:Text(t('الصندوق الرئيسي • دينار ليبي','Main drawer • LYD'))),
            Text(t('سيتم تجهيز طرق الدفع والحسابات الأساسية دون إضافة أرصدة أو تسجيل مبيعات.',
              'Payment methods and trade accounts will be prepared without opening balances or sales.')),
          ],
          const SizedBox(height:22),
          Wrap(alignment:WrapAlignment.spaceBetween,children:[
            if(step>0) TextButton(onPressed:()=>setState(()=>step--),child:Text(t('السابق','Back'))),
            FilledButton(onPressed:(){
              if(step<2){setState(()=>step++);return;}
              widget.submit((name:shop.text,phone:phone.text,address:address.text,
                terminal:terminal.text,english:Localizations.localeOf(context).languageCode=='en'));
            },child:Text(step==2?t('إنشاء المتجر','Create store'):t('التالي','Next'))),
          ]),
        ],
       ))),
      )));
  }
}
