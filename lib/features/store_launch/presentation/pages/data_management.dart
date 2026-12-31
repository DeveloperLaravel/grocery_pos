import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/di/injection.dart';
import '../../domain/entities/workspace.dart';
import '../../domain/usecases/store_actions.dart';

const _developer = bool.fromEnvironment('DEVELOPER_BUILD');
const _name = _developer ? 'grocery_pos_developer_test' : 'grocery_pos';
String _t(BuildContext context,String ar,String en) =>
  Localizations.localeOf(context).languageCode=='ar'? ar:en;
String _error(BuildContext context,String text) {
  if (Localizations.localeOf(context).languageCode=='ar') return text;
  return const <String,String>{
    'التصفير متاح لمدير النظام فقط.':'Manager access is required.',
    'يلزم تفعيل المطوّر بصلاحية قاعدة البيانات.':'Developer activation with database permission is required.',
    'تحقق من تفعيل نسخة العميل قبل التصفير.':'Check client activation.',
    'تحقق من كلمة مرور المدير أو حاول لاحقًا.':'Check the manager password or try again later.',
    'رفض محاولة تصفير البيانات':'Reset denied',
    'تعذّر فحص الصور المشتركة. أغلق النسخة الأخرى وأعد المحاولة.':'Close the other edition to check shared images.',
    'لم تجتز النسخة الاحتياطية فحص السلامة. أُلغي التصفير.':'The backup did not pass verification. Reset stopped.',
    'مسح بيانات التجربة متاح في قاعدة المطوّر فقط.':'Training reset is only available in the developer database.',
    'توقفت العملية. قاعدة البيانات أو إصدارها غير مطابق.':'Unexpected database or schema version.',
    'تعذّر التحقق من بنية القاعدة وحماية العلاقات.':'Could not verify the database constraints.',
    'أغلق الوردية المفتوحة أولًا.':'Close the active shift first.',
    'توجد عمليات لم تتم مزامنتها. أوقفنا التصفير لحمايتها.':'Pending synchronization. Reset stopped.',
    'تعذّر التحقق من سلامة قاعدة البيانات.':'The database integrity check failed.',
    'افصل حساب Google Drive من النسخ الاحتياطي أولًا.':'Disconnect Google Drive first.',
    'تغيّرت جلسة المدير. أعد تسجيل الدخول.':'The manager session changed. Sign in again.',
    'تغيّرت البيانات أثناء النسخ. أوقف العمليات الأخرى وأعد المحاولة.':'Data changed during backup. Stop other operations and retry.',
    'تغيّرت حماية القيود. لم نبدأ الحذف.':'Journal protection has changed. Deletion stopped.',
    'تعذرت إعادة الحماية.':'Could not restore journal protection.',
    'لم يكتمل التصفير. تم إلغاء التغييرات.':'Reset incomplete. Changes were rolled back.',
    'فشل التحقق من العلاقات. تم التراجع عن التصفير.':'Relationship check failed. Reset rolled back.',
  }[text] ?? 'Unexpected database structure. Reset stopped.';
}

Future<void> showDataManagement(BuildContext context) async {
  if (!getIt<StoreActions>().isManager) return;
  final mode = await showDialog<ResetKind>(
    context: context,
    builder: (ctx) => Directionality(
      textDirection: Directionality.of(context),
      child: SimpleDialog(
        title: Text(_t(context,'إدارة البيانات','Data management')),
        children: [
          ListTile(
            leading: const Icon(Icons.backup_outlined),
            title: Text(_t(context,'النسخ الاحتياطي والاستعادة','Backup and restore')),
            onTap: () {
              Navigator.pop(ctx);
              context.push('/backup');
            },
          ),
          if (_developer)
            ListTile(
              leading: const Icon(Icons.fact_check_outlined),
              title: Text(_t(ctx,'فحص التهيئة بدون مسح','Check reset status without deleting')),
              onTap: () => _inspectReset(ctx),
            ),
          const Divider(),
          ListTile(
            leading: Icon(Icons.restart_alt, color: Theme.of(ctx).colorScheme.tertiary),
            title: Text(_t(context,'تصفير النشاط وحذف المنتجات','Reset activity and products')),
            subtitle: Text(_t(context,'حذف المنتجات والتصنيفات والماركات والحركات. تبقى بيانات العملاء والموردين بأرصدة صفرية.','Remove products, categories, brands and activity. Keep customers and suppliers with zero balances.')),
            onTap: () => Navigator.pop(ctx, ResetKind.activity),
          ),
          if (_developer)
            ListTile(
              leading: Icon(Icons.delete_sweep_outlined, color: Theme.of(ctx).colorScheme.error),
              title: Text(_t(context,'مسح بيانات التجربة','Clear training data')),
              subtitle: Text(_t(context,'حذف المنتجات والتصنيفات والماركات والعملاء والموردين وكل الحركات. يبقى المدير والتفعيل.','Remove products, categories, brands, customers, suppliers and activity. Keep staff and activation.')),
              onTap: () => Navigator.pop(ctx, ResetKind.training),
            ),
          ListTile(
            leading: Icon(Icons.person_add_alt, color: Theme.of(ctx).colorScheme.error),
            title: Text(_t(context,'تهيئة النظام لمالك جديد','Prepare for a new owner')),
            subtitle: Text(_t(context,'مسح بيانات المحل وحسابات المستخدمين وإعداد مدير جديد.','Remove store data and staff accounts. Set up a new manager.')),
            onTap: () => Navigator.pop(ctx, ResetKind.owner),
          ),
        ],
      ),
    ),
  );
  if (mode == null || !context.mounted) return;
  final done = await showDialog<bool>(
    context: context, barrierDismissible: false,
    builder: (_) => _ResetDialog(mode),
  );
  if (done == true && context.mounted) context.go(mode == ResetKind.owner ? '/staff-login' : '/home');
}

Future<void> _inspectReset(BuildContext context) async {
  final check = Future<ResetReport>.sync(() => getIt<ResetBusiness>().inspectReset());
  await showDialog<void>(context:context,builder:(ctx){
    String t(String ar,String en)=>_t(ctx,ar,en);
    return AlertDialog(scrollable:true,
      title:Text(t('فحص قاعدة المطوّر فقط','Developer database check')),
      content:FutureBuilder<ResetReport>(future:check,builder:(_,snapshot){
        if(snapshot.hasError) return Text('${t('تعذّر الفحص. راجع تسجيل المدير وقاعدة المطوّر.','Check manager access and the developer database.')} [${snapshot.error.runtimeType}]');
        final r=snapshot.data;
        if(r==null) return const LinearProgressIndicator();
        final last=r.lastReset;
        String status(bool ok)=>ok?t('سليم','OK'):t('راجع','Check');
        return SelectableText([
          _name,
          '${t('المنتجات','Products')}  ${r.products}',
          '${t('المخازن','Stores')}  ${r.stores}',
          '${t('حسابات الموظفين','Staff accounts')}  ${r.staff}',
          '${t('الورديات المفتوحة','Open shifts')}  ${r.shifts}',
          '${t('عمليات لم تتم مزامنتها','Unsynced records')}  ${r.pending}',
          '${t('إصدار 14','Version 14')}  ${status(r.versionOk)}',
          '${t('حماية العلاقات','Foreign keys')}  ${status(r.relations)}',
          '${t('وجود حماية القيود','Journal trigger present')}  ${status(r.protection)}',
          t('آخر تهيئة لمالك جديد مسجلة','Last recorded ownership reset'),
          last==null?t('لا يوجد سجل','No record'):DateTime.fromMillisecondsSinceEpoch(last*1000).toString(),
        ].join('\n'));
      }),
      actions:[TextButton(onPressed:()=>Navigator.pop(ctx),child:Text(t('إغلاق','Close')))]);
  });
}

class _ResetDialog extends StatefulWidget {
  const _ResetDialog(this.mode);
  final ResetKind mode;
  bool get owner => mode == ResetKind.owner;
  bool get training => mode == ResetKind.training;
  @override
  State<_ResetDialog> createState() => _ResetDialogState();
}

class _ResetDialogState extends State<_ResetDialog> {
  final password = TextEditingController();
  final phrase = TextEditingController();
  bool busy = false;
  String? error;
  String? copy;
  String? destination;
  String get confirmation => widget.owner ? _t(context,'تهيئة لمالك جديد','New owner') :
      widget.training ? _t(context,'مسح التجربة','Clear training') : _t(context,'حذف المنتجات والنشاط','Clear products and activity');
  bool get ready => destination != null && password.text.isNotEmpty &&
      phrase.text.trim() == confirmation;

  @override
  void dispose() {
    password.dispose();
    phrase.dispose();
    super.dispose();
  }

  Future<void> choose() async {
    try {
      final path = await FilePicker.getDirectoryPath(dialogTitle: _t(context,'اختر مجلدًا خاصًا بالمالك الحالي','Select a private folder for the current owner'));
      if (mounted && path != null) setState(() { destination = path; error = null; });
    } catch (_) {
      if (mounted) setState(() => error = _t(context,'تعذّر فتح اختيار المجلد.','Could not open the folder picker.'));
    }
  }

  Future<void> run() async {
    if (busy || !ready || copy != null) return;
    setState(() { busy = true; error = null; });
    try {
      copy = await getIt<ResetBusiness>()(password.text, widget.mode, destination!,
          Localizations.localeOf(context).languageCode == 'en');
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
    } catch (e) {
      if (!mounted) return;
      error = e is ResetFailure ? _error(context,e.message) :
          _t(context,'تعذّر إتمام العملية. راجع مجلد النسخ والمساحة المتاحة والترخيص وسجل الأخطاء.','Operation failed. Check storage, permissions and activation.');
      if (_developer && e is! ResetFailure) error = '$error [${e.runtimeType}]';
      debugPrint('Store reset failed: ${e.runtimeType}');
    } finally {
      if (mounted) {
        password.clear();
        phrase.clear();
        setState(() => busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return PopScope(
      canPop: !busy && copy == null,
      child: Directionality(
        textDirection: Directionality.of(context),
        child: AlertDialog(
          scrollable: true,
          icon: Icon(copy == null ? Icons.warning_amber : Icons.lock_outline,
              color: copy == null ? colors.error : colors.primary),
          title: Text(copy != null ? _t(context,'تم المسح وإعادة قفل القيود','Reset complete. Journal protection restored.') :
              widget.owner ? _t(context,'تهيئة النظام لمالك جديد','Prepare for a new owner') :
              widget.training ? _t(context,'مسح بيانات التجربة','Clear training data') : _t(context,'تصفير النشاط وحذف المنتجات','Reset activity and products')),
          content: SizedBox(
            width: 460,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (copy != null) ...[
                  Text(widget.owner
                      ? _t(context,'أُغلقت جلسة المدير السابق. افصل وسيط النسخ، وأعد تشغيل التطبيق قبل إعداد المدير الجديد.','Previous manager signed out. Remove backup media and restart before registering the new manager.')
                      : _t(context,'أعد تشغيل التطبيق قبل إدخال الحركات الجديدة.','Restart before recording new transactions.')),
                  if (!widget.owner)
                    Text(widget.training
                        ? _t(context,'تم التحقق من خلو جداول المنتجات والتصنيفات والماركات والعملاء والموردين.','Products, categories, brands, customers and suppliers were cleared.')
                        : _t(context,'تم التحقق من خلو جداول المنتجات والتصنيفات والماركات والمخزون. بقيت بيانات العملاء والموردين بأرصدة صفرية.','Products, categories, brands and stock were cleared. Customer and supplier balances are zero.')),
                  Text(_t(context,'النسخة الاحتياطية','Backup')),
                  SelectableText(copy!, textDirection: TextDirection.ltr),
                ] else if (busy) ...[
                  const LinearProgressIndicator(),
                  Text(_t(context,'جارٍ حفظ النسخة والتحقق منها وتنفيذ العملية…','Saving, verifying the backup and applying changes…')),
                ] else ...[
                  Text(_developer ? _t(context,'قاعدة المطوّر','Developer database') : _t(context,'قاعدة العميل الفعلية','Live client database'),
                      style: TextStyle(color: colors.error,fontWeight: FontWeight.bold)),
                  Text(_name, textDirection: TextDirection.ltr),
                  const SizedBox(height: 10),
                  Text(_t(context,'ستُحذف المبيعات والمشتريات والديون والمخزون والمصروفات والورديات والمرتجعات والقيود المعتمدة. أغلق الورديات وأوقف العمل على الأجهزة الأخرى.','Sales, purchases, debt, stock, expenses, shifts, returns and posted entries will be deleted. Close shifts and stop other devices first.')),
                  const SizedBox(height: 8),
                  Text(widget.owner
                    ? _t(context,'ستُحذف أيضًا المنتجات والصور المرتبطة بها والعملاء والموردون والمخازن والموظفون وسجل النشاط القديم. تبقى بيانات التفعيل على الجهاز. افصل حساب النسخ السحابي وراجع النسخ القديمة قبل تسليم الجهاز.','Also removes products, linked images, customers, suppliers, stores, staff and old audit history. Activation remains on the device. Disconnect cloud backup and review existing copies.')
                    : widget.training
                    ? _t(context,'ستحذف أيضًا كل المنتجات والتصنيفات والماركات والأسعار والخصومات والعملاء والموردين وصورهم المرتبطة بالتجربة. تبقى حسابات المستخدمين والتفعيل والمخازن والإعدادات وسجل التدقيق.','Also removes products, categories, brands, prices, discounts, customers, suppliers and linked images. Keeps staff, activation, stores, preferences and audit history.')
                    : _t(context,'ستُحذف المنتجات والتصنيفات والماركات والوحدات والباركود والصور المرتبطة بالمنتجات والأسعار والخصومات والكوبونات وروابط الضرائب والموردين. تبقى بيانات العملاء والموردين بأرصدة ونقاط صفرية، والإعدادات والموظفون وسجل التدقيق.','Removes products, categories, brands, units, barcodes, managed images, prices, discounts, coupons and tax and supplier links. Keeps customers and suppliers with zero balances and points, staff, settings and audit history.')),
                  const SizedBox(height: 10),
                  Text(_t(context,'احفظ النسخة على وسيط خاص بالمالك الحالي. الملف يحتوي على بيانات حساسة وغير مشفّر.','Choose private media for the current owner. The backup contains sensitive data and is not encrypted.')),
                  OutlinedButton.icon(
                    onPressed: choose, icon: const Icon(Icons.folder_open),
                    label: Text(_t(context,'اختيار مجلد النسخة الاحتياطية','Choose backup folder')),
                  ),
                  if (destination != null) Text(destination!, textDirection: TextDirection.ltr),
                  const SizedBox(height: 14),
                  TextField(
                    controller: password, obscureText: true,
                    enableSuggestions: false, autocorrect: false,
                    decoration: InputDecoration(border: OutlineInputBorder(),
                        labelText: _t(context,'كلمة مرور المدير الحالي','Current manager password')),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: phrase,
                    decoration: InputDecoration(border: const OutlineInputBorder(),
                        labelText: _t(context,'اكتب «$confirmation» للتأكيد','Type “$confirmation” to confirm')),
                    onChanged: (_) => setState(() {}),
                  ),
                  if (phrase.text.isNotEmpty && phrase.text.trim() != confirmation)
                    Text(_t(context,'عبارة التأكيد مختلفة. اكتب «$confirmation»','Type “$confirmation” exactly'), style: TextStyle(color: colors.error)),

                ],
              ],
            ),
          ),
          actions: [
            if (!busy && copy==null && error!=null)
              ConstrainedBox(constraints:const BoxConstraints(maxWidth:420,maxHeight:100),child:SingleChildScrollView(child:SelectableText(error!,style:TextStyle(color:colors.error)))),
            if (!busy && copy == null)
              TextButton(onPressed: () => Navigator.pop(context), child: Text(_t(context,'إلغاء','Cancel'))),
            if (copy != null)
              FilledButton(onPressed: () => Navigator.pop(context, true),
                  child: Text(widget.owner ? _t(context,'إعداد المدير الجديد','Set up new manager') : _t(context,'الرئيسية','Home')))
            else
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: colors.error,
                    foregroundColor: colors.onError),
                onPressed: ready && !busy ? run : null,
                child: Text(widget.training ? _t(context,'نسخ ثم مسح التجربة والمنتجات','Back up and clear training data') : widget.owner ? _t(context,'نسخ احتياطي ثم مسح','Back up and reset') : _t(context,'نسخ ثم حذف النشاط والمنتجات','Back up and clear activity and products')),
              ),
          ],
        ),
      ),
    );
  }
}
