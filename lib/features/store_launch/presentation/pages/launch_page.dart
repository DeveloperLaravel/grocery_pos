import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/di/injection.dart';
import '../../../sales/presentation/pages/counter_sale.dart';
import '../../domain/entities/workspace.dart';
import '../bloc/launch_bloc.dart';
import '../widgets/setup_form.dart';
import '../../domain/usecases/store_actions.dart';
import '../../../../core/l10n/launch_text.dart';
import '../widgets/shift_form.dart';

class LaunchPage extends StatelessWidget {
  final LaunchScreen screen;
  final Widget? dashboard;
  final bool setupOnly;
  const LaunchPage(this.screen,{this.dashboard,this.setupOnly=false,super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create:(_)=>getIt<LaunchBloc>()..add(LaunchEvent.load(screen)),
    child:BlocConsumer<LaunchBloc,LaunchState>(
      listenWhen:(before,after)=>!after.busy && after.error==null &&
          after.workspace != null && (after.shift!=null ||
          (screen==LaunchScreen.home && after.wizard!=setupOnly)),
      listener:(context,state) {
        if(state.shift==null){
          context.go(state.wizard ? StoreActions.setupPath : '/home');
          return;
        }
        Navigator.of(context).push(MaterialPageRoute<void>(
          builder:(_)=>CounterSale(shiftId:state.shift!),
        ));
      },
      builder:(context,state){
      final t=context.tr;
      final bloc=context.read<LaunchBloc>();
      void reload()=>bloc.add(LaunchEvent.load(screen));
      final w=state.workspace;
      if(state.shift!=null) {
        return Scaffold(
        appBar:AppBar(title:Text(t('نقطة البيع','Point of sale'))),
        body:Center(child:Wrap(spacing:12,runSpacing:10,children:[
          FilledButton.icon(icon:const Icon(Icons.point_of_sale),
            onPressed:()=>context.pushReplacement('/pos/start'),
            label:Text(t('بيع جديد','New sale'))),
          OutlinedButton(onPressed:()=>context.go('/pos/cashier-shifts'),
            child:Text(t('الورديات','Shifts'))),
        ])),
      );
      }
      final title=switch(screen){
        LaunchScreen.home=>t('الرئيسية','Home'),
        LaunchScreen.sale=>t('بدء البيع','Start sale'),
        LaunchScreen.terminals=>t('إعدادات نقطة البيع','Terminal settings'),
        LaunchScreen.registers=>t('الصناديق','Cash drawers'),
      };
      final problem=switch(state.error){
        LaunchIssue.invalidShop=>t('راجع بيانات المتجر. اسم المتجر حرفان على الأقل.','Check the store details. Use at least two characters for the store.'),
        LaunchIssue.invalidCash=>t('أدخل مبلغًا موجبًا أو صفرًا حتى ثلاث منازل عشرية.','Enter zero or a positive amount with up to three decimal places.'),
        LaunchIssue.access=>t('راجع صلاحيات الحساب.','Check account permissions.'),
        LaunchIssue.busy=>t('الصندوق في وردية أخرى.','Drawer in use.'),
        LaunchIssue.changed=>t('تغيّرت البيانات. حدّث الصفحة.','Data changed. Refresh this page.'),
        LaunchIssue.missingDevice=>t('راجع ربط الجهاز.','Check the terminal assignment.'),
        LaunchIssue.storage=>t('تعذّر إتمام العملية. حدّث البيانات وتحقق من التفعيل.','Could not complete this operation. Refresh and check activation.'),
        null=>null,
      };
      Widget body(){
        if(w==null) return const SizedBox.shrink();
        if(setupOnly && state.wizard) {
          return SetupForm(
            (data) => bloc.add(LaunchEvent.create(data)),
            busy: state.busy,
          );
        }
        if(setupOnly || state.wizard) return const Center(child:CircularProgressIndicator());
        if(screen==LaunchScreen.home){
          return Column(children:[
            SingleChildScrollView(scrollDirection:Axis.horizontal,
              padding:const EdgeInsets.symmetric(horizontal:12,vertical:6),
              child:Row(children:[
                if(w.canSell && !w.admin) FilledButton.icon(icon:const Icon(Icons.point_of_sale),
                  onPressed:()async{
                    await context.push<void>('/pos/start');
                    if(!bloc.isClosed) reload();
                  },label:Text(t('بدء البيع','Start sale'))),
                if(w.admin)...[
                  for(final item in [
                    (w.desks.isNotEmpty,t('جهاز البيع','Terminal'),'/pos'),
                    (w.hasProducts,t('المنتجات','Products'),'/products'),
                    (w.hasStock,t('رصيد المخزون','Stock'),'/stores'),
                    (w.hasSales,t('المبيعات','Sales'),'/sales'),
                  ])
                    Padding(padding:const EdgeInsetsDirectional.only(start:8),
                      child:ActionChip(avatar:Icon(item.$1?Icons.check_circle_outline:Icons.add_circle_outline),
                        label:Text(item.$2),onPressed:()=>context.go(item.$3))),
                ],
                IconButton(onPressed:reload,tooltip:t('تحديث','Refresh'),icon:const Icon(Icons.refresh)),
              ])),
            Expanded(child:dashboard!),
          ]);
        }
        if(screen==LaunchScreen.sale && w.desks.isNotEmpty) {
          return ShiftForm(w.desks,(desk,value)=>bloc.add(LaunchEvent.enter(desk,value)));
        }
        return ListView(padding:const EdgeInsets.all(18),children:[
          if(screen==LaunchScreen.sale)
            Text(t('لا يوجد صندوق نشط مرتبط بهذا الجهاز.','No active drawer linked to this installation.')),
          if(screen!=LaunchScreen.sale)
            for(final terminal in w.terminals)
              Card(child:ListTile(leading:const Icon(Icons.point_of_sale),
                title:Text(terminal.name),subtitle:Text('${terminal.site} • ${terminal.code}'),
                trailing:const Icon(Icons.arrow_forward_ios),
                onTap:()=>context.push<void>(screen==LaunchScreen.registers
                    ? '/pos/stores/${terminal.store}/terminals/${terminal.id}/cash-registers'
                    : '/pos/settings/${terminal.id}/${terminal.store}'))),
          const SizedBox(height:12),
          if(screen==LaunchScreen.sale && w.canSell)
            OutlinedButton(onPressed:()=>context.go('/pos/cashier-shifts'),
                child:Text(t('الورديات','Shifts'))),
          if(w.admin) OutlinedButton(onPressed:()=>context.go('/pos'),
            child:Text(t('إدارة أجهزة البيع','Manage terminals')))
          else Text(t('اطلب من المدير مراجعة ربط الجهاز.','Ask your manager to check this terminal.')),
        ]);
      }

      return Scaffold(
        appBar:screen==LaunchScreen.home?null:AppBar(title:Text(title),actions:[
          IconButton(icon:const Icon(Icons.refresh),onPressed:state.busy?null:reload),
        ]),
        body:SafeArea(child:Column(children:[
          if(state.busy && !state.wizard) const LinearProgressIndicator(),
          if(problem!=null) MaterialBanner(content:Text(problem),actions:[
            TextButton(onPressed:reload,child:Text(t('تحديث','Refresh'))),
          ]),
          Expanded(child:AbsorbPointer(absorbing:state.busy,child:body())),
        ])),
      );
    }),
  );
}
