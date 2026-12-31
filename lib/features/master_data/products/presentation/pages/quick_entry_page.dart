import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import '../../domain/entities/purchase_input.dart';
import '../bloc/entry_cubit.dart';
import '../bloc/entry_factory.dart';
import '../bloc/products_bloc.dart';
import '../bloc/products_event.dart';
import '../bloc/products_state.dart';
import '../widgets/draft_photos.dart';
import '../widgets/entry_summary.dart';
import '../widgets/unit_text.dart';

class QuickEntryPage extends StatelessWidget {
  const QuickEntryPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => createEditorCubit(getIt)..start(englishUnits(context)),
    child:const _EntryForm(),
  );
}

class _EntryForm extends StatefulWidget {
  const _EntryForm();
  @override
  State<_EntryForm> createState()=>_EntryFormState();
}

class _EntryFormState extends State<_EntryForm> {
  bool another=false;
  bool pending=false;
  int revision=0;
  final scroll=ScrollController();
  @override
  void dispose(){scroll.dispose();super.dispose();}

  @override
  Widget build(BuildContext context) {
    final draft=context.read<EntryCubit>();
    final state=context.watch<EntryCubit>().state;
    final data=state.input;
    final products=context.read<ProductsBloc>();
    final theme=Theme.of(context);
    String t(String ar,String en)=>trUnit(context,ar,en);
    String unit(BuyUnit v)=>switch(v){
      BuyUnit.piece=>t('حبة','Piece'),BuyUnit.pack=>t('استيكة','Pack'),
      BuyUnit.carton=>t('كرتونة','Carton'),BuyUnit.kg=>t('كيلو','Kilogram'),
      BuyUnit.litre=>t('لتر','Litre'),
    };
    final box=data.unit==BuyUnit.carton;
    final pack=data.unit==BuyUnit.pack || box && data.nested;
    final purchase=unit(data.unit);
    final base=box||pack?unit(BuyUnit.piece):purchase;
    final error=switch(state.issue){
      EntryIssue.name=>t('أدخل اسم المنتج','Enter a product name'),
      EntryIssue.count=>t('أدخل عددًا صحيحًا من 2 إلى مليون.','Enter a whole count from 2 to 1,000,000.'),
      EntryIssue.price=>t('راجع تكلفة الشراء وأسعار البيع الموجبة. استخدم حتى 3 منازل عشرية.','Check purchase cost and positive sale prices. Use up to three decimals.'),
      EntryIssue.quantity=>t('راجع الكمية. الكسور للكيلو واللتر فقط.','Check quantity. Fractions are for kg and litres only.'),
      EntryIssue.barcode=>t('استخدم باركودًا مختلفًا لكل وحدة.','Use a different barcode for each unit.'),
      EntryIssue.store=>t('أضف مخزنًا نشطًا لتسجيل الرصيد.','Add an active store to enter stock.'),
      EntryIssue.account=>t('راجع تسجيل الدخول وصلاحية المنتجات.','Check login and product permissions.'),
      EntryIssue.limit=>t('راجع حد تنبيه المخزون.','Check the low stock threshold.'),
      null=>null,
    };
    Widget field(EntryField id,String label,{bool numeric=false,bool code=false,String? hint}) =>
      Padding(key:ValueKey((revision,data.unit,data.nested,id)),padding:const EdgeInsets.only(bottom:12),
        child:TextFormField(
          initialValue:data.fields[id]??'',
          autofocus:id==EntryField.name,
          onChanged:(value)=>draft.edit(id,value),
          textInputAction:TextInputAction.next,
          textDirection:code||numeric?TextDirection.ltr:null,
          keyboardType:numeric?const TextInputType.numberWithOptions(decimal:true):TextInputType.text,
          maxLength:code?100:id==EntryField.name?150:null,
          decoration:InputDecoration(isDense:true,border:const OutlineInputBorder(),labelText:label,
            prefixIcon:code?const Icon(Icons.barcode_reader):null,
            hintText:hint,counterText:''),
        ));
    Widget barcode(EntryField id,String n)=>field(id,t('باركود $n (اختياري)','$n barcode (optional)'),code:true);
    Widget picker(String title,Map<int,String> values,int? value,ValueChanged<int?> change,{bool optional=false}) =>
      Padding(padding:const EdgeInsets.only(bottom:12),
        child:DropdownButtonFormField<int>(isExpanded:true,initialValue:value,
          decoration:InputDecoration(isDense:true,labelText:title,border:const OutlineInputBorder()),
          items:[
            if(optional) DropdownMenuItem<int>(value:null,child:Text(t('بدون','None'))),
            for(final item in values.entries)
              DropdownMenuItem(value:item.key,child:Text(item.value,overflow:TextOverflow.ellipsis)),
          ],onChanged:change));
    void save(bool repeat){
      if(pending||products.state.isSubmitting||products.state.importing)return;
      final event=draft.submit(products.state.draftPhotos);
      if(event==null)return;
      another=repeat;
      pending=true;
      products.add(event);
    }
    return BlocConsumer<ProductsBloc,ProductsState>(
      listenWhen:(old,next)=>old.isSubmitting && !next.isSubmitting,
      listener:(context,next){
        if(!pending)return;
        pending=false;
        if(next.errorMessage!=null || next.lastInsertedId==null)return;
        if(!another){Navigator.of(context).pop();return;}
        for(final path in next.draftPhotos){products.add(ProductsEvent.removePhoto(path));}
        draft.clear();
        setState(()=>revision++);
        if(scroll.hasClients)scroll.jumpTo(0);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content:Text(t('تم الحفظ. أدخل المنتج التالي.','Saved. Enter the next product.'))));
      },
      builder:(context,productState){
        final busy=productState.isSubmitting || productState.importing;
        final first=Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
          field(EntryField.name,t('اسم المنتج','Product name')),
          Padding(padding:const EdgeInsets.only(bottom:12),
            child:DropdownButtonFormField<BuyUnit>(
              initialValue:data.unit,isExpanded:true,
              decoration:InputDecoration(labelText:t('وحدة الشراء','Purchase unit'),
                isDense:true,border:const OutlineInputBorder()),
              items:[for(final u in BuyUnit.values)
                DropdownMenuItem(value:u,child:Text(unit(u)))],
              onChanged:(u){if(u!=null)draft.choose(u);},
            )),
          if(box) SwitchListTile.adaptive(dense:true,contentPadding:EdgeInsets.zero,
            title:Text(t('داخلها استيكات','Contains packs')),
            value:data.nested,onChanged:draft.nested),
          if(box && pack)field(EntryField.packs,t('استيكات بالكرتونة','Packs per carton'),numeric:true),
          if(pack||box)field(EntryField.pieces,pack?t('حبات بالاستيكة','Pieces per pack'):t('حبات بالكرتونة','Pieces per carton'),numeric:true),
          if(box)barcode(EntryField.cartonCode,purchase),
          if(pack)barcode(EntryField.packCode,unit(BuyUnit.pack)),
          barcode(EntryField.pieceCode,base),
        ]);
        final prices=Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
          field(EntryField.cost,t('تكلفة الشراء ($purchase)','Cost per $purchase'),numeric:true),
          field(EntryField.sale,t('سعر البيع ($base)','Sale per $base'),numeric:true),
          field(EntryField.quantity,t('الكمية الافتتاحية ($purchase)','Opening quantity ($purchase)'),numeric:true,hint:'0'),
          if(state.stores.length>1)picker(t('المخزن','Store'),state.stores,data.store,draft.store),
          Text(t('لو بتسجّل فاتورة شراء، اترك الكمية فارغة.',
            'Leave quantity blank if entering a purchase invoice.'),
            style:theme.textTheme.bodySmall),
        ]);
        final more=ExpansionTile(
          title:Text(t('خيارات إضافية','More options')),maintainState:true,
          tilePadding:EdgeInsets.zero,children:[
            if(pack)field(EntryField.packSale,t('سعر بيع الاستيكة (تلقائي عند تركه فارغًا)','Pack sale price (blank for automatic)'),numeric:true),
            if(box)field(EntryField.cartonSale,t('سعر بيع الكرتونة (تلقائي عند تركه فارغًا)','Carton sale price (blank for automatic)'),numeric:true),
            if(state.categories.isNotEmpty)picker(t('التصنيف','Category'),state.categories,data.category,draft.category,optional:true),
            if(state.brands.isNotEmpty)picker(t('الماركة','Brand'),state.brands,data.brand,draft.brand,optional:true),
            field(EntryField.minimum,t('حد التنبيه ($base)','Low stock threshold ($base)'),numeric:true),
            field(EntryField.description,t('الوصف','Description')),
            DraftPhotos(photos:productState.draftPhotos,importing:productState.importing,
              addPhotos:(paths) async {products.add(ProductsEvent.importPhotos(paths));},
              primary:(path)=>products.add(ProductsEvent.primaryPhoto(path)),
              remove:(path)=>products.add(ProductsEvent.removePhoto(path))),
          ]);
        return PopScope(canPop:!busy, child:Scaffold(
          appBar:AppBar(
            automaticallyImplyLeading:false,
            title:Text(t('إضافة سريعة','Quick add')),
            actions:[IconButton(tooltip:t('إغلاق','Close'),icon:const Icon(Icons.close),
              onPressed:busy?null:()=>Navigator.of(context).maybePop())],
          ),
          body:state.loading?const Center(child:CircularProgressIndicator()):
            state.failed?Center(child:TextButton(onPressed:()=>draft.start(englishUnits(context)),
              child:Text(t('تعذّر تحميل البيانات، أعد المحاولة','Could not load. Retry')))):
            AbsorbPointer(absorbing:busy,child:SingleChildScrollView(
              controller:scroll,padding:const EdgeInsets.fromLTRB(16,12,16,16),
              child:LayoutBuilder(builder:(context,size)=>Column(
                key:ValueKey(revision),crossAxisAlignment:CrossAxisAlignment.stretch,children:[
                  if(size.maxWidth>=640 && MediaQuery.textScalerOf(context).scale(16)<=21)
                    Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
                      Expanded(child:first),const SizedBox(width:16),Expanded(child:prices),
                    ])
                  else ...[first,prices],
                  if(state.plan!=null)Padding(padding:const EdgeInsets.only(top:8),
                    child:EntrySummary(state.plan!)),
                  more,
                ])))),
          bottomNavigationBar:state.failed||state.loading?null:SafeArea(
            child:Padding(padding:const EdgeInsets.all(12),child:Column(mainAxisSize:MainAxisSize.min,children:[
              if(error!=null || productState.errorMessage!=null)
                Text(error??(englishUnits(context)?'Check for existing barcodes, stock and permissions.':productState.errorMessage!),
                  maxLines:3,overflow:TextOverflow.ellipsis,style:TextStyle(color:theme.colorScheme.error)),
              OverflowBar(spacing:10,children:[
                OutlinedButton(onPressed:busy?null:()=>save(true),child:Text(t('حفظ وإضافة آخر','Save & add next'))),
                FilledButton.icon(onPressed:busy?null:()=>save(false),icon:const Icon(Icons.check),
                  label:Text(busy?t('جارٍ الحفظ…','Saving…'):t('حفظ','Save'))),
              ]),
            ]))),
        ));
      });
  }
}
