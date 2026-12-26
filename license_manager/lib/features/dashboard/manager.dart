import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../app/router/sections.dart';
import '../../manager_bloc.dart';
import '../developer_licenses/developer_issuer.dart';
import '../licenses/plans.dart';
import '../settings/preferences.dart';
import '../customers/customer.dart';
import '../devices/devices.dart';

class Manager extends StatefulWidget {
  const Manager({super.key, required this.dir});
  final Directory dir;
  @override
  State<Manager> createState() => _ManagerState();
}

class _ManagerState extends State<Manager> {
  Section page = Section.dashboard;
  final fields = List.generate(11, (_) => TextEditingController());
  final search = TextEditingController(),
      fingerprint = TextEditingController(),
      backupPassword = TextEditingController();
  String plan = 'monthly', filter = 'الكل', config = '', seed = '', vault = '';
  final grants = <String>{'dashboard'};
  bool windows = true, working = false;
  DateTime start = DateUtils.dateOnly(DateTime.now()),
      end = DateTime.now().add(const Duration(days: 30)),
      developerEnd = DateTime.now().add(const Duration(days: 7));
  Preferences get preferences => Preferences(widget.dir);
  @override
  void initState() {
    super.initState();
    fields[4].text = '1';
    fields[9].text = const Uuid().v4();
    try {
      final p = preferences.load();
      config = p.config;
      vault = p.vault;
      windows = p.windows;
    } catch (_) {
      config = '';
      vault = '';
      windows = true;
    }
  }

  @override
  void dispose() {
    for (final c in [...fields, search, fingerprint, backupPassword]) {
      c.dispose();
    }
    super.dispose();
  }

  void notify(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  void go(Section s) => setState(() {
    page = s;
    search.clear();
    filter = 'الكل';
    fields[0].clear();
    backupPassword.clear();
    grants
      ..clear()
      ..add('dashboard');
  });
  Future<void> safe(Future<void> Function() task) async {
    if (working) return;
    setState(() => working = true);
    try {
      await task();
    } catch (_) {
      notify(
        'تعذّرت العملية. راجع البيانات والمفاتيح واختر اسماً غير مستخدم للملف.',
      );
    } finally {
      if (mounted) setState(() => working = false);
    }
  }

  Future<String?> pick(String label) async =>
      (await FilePicker.pickFiles(dialogTitle: label))?.files.single.path;
  Future<String?> target(String name) =>
      FilePicker.saveFile(dialogTitle: 'حفظ في ملف جديد', fileName: name);
  Future<void> choose(String label, void Function(String) set) async {
    final path = await pick(label);
    if (path != null && mounted) setState(() => set(path));
  }

  Future<Map<String, dynamic>> keys() async {
    if (config.isEmpty) throw const FormatException();
    final k =
        jsonDecode(await File(config).readAsString()) as Map<String, dynamic>;
    if (base64Decode(k['LICENSE_PUBLIC_KEY']).length != 32) {
      throw const FormatException();
    }
    return k;
  }

  Future<void> job(ActionType type, {String? source, String? name}) async {
    final bloc = context.read<ManagerBloc>();
    final f = fields.map((v) => v.text.trim()).toList();
    f[0] = fields.first.text;
    final trust = <String>[];
    if (type == ActionType.restore ||
        type == ActionType.importDocument ||
        type == ActionType.saveCopy) {
      if (type != ActionType.saveCopy) {
        source = await pick(
          type == ActionType.restore ? 'نسخة السجل' : 'ترخيص موقّع',
        );
        if (source == null) return;
      }
      final paths = await FilePicker.pickFiles(
        dialogTitle: 'اختر ملفات المفاتيح العامة الموثوقة',
        allowMultiple: true,
      );
      if (paths == null) return;
      trust.addAll(paths.paths.whereType<String>());
      if (trust.isEmpty) return;
    }
    if (type == ActionType.generate ||
        type == ActionType.importSeed ||
        type == ActionType.exportConfig) {
      if (type == ActionType.importSeed) {
        source = await pick('بذرة العميل القديمة');
        if (source == null) return;
      }
      if (type == ActionType.exportConfig) {
        source = windows ? null : vault;
        if (windows) f[10] = (await keys())['LICENSE_PUBLIC_KEY'];
      }
    }
    if (type == ActionType.issue) {
      f[10] = (await keys())['LICENSE_PUBLIC_KEY'];
      source = windows ? null : vault;
      f[5] = start.toUtc().toIso8601String();
      f[6] = expiry(start, plan, custom: end).toUtc().toIso8601String();
      f[7] = plan;
      if (f[1].isEmpty ||
          f[2].isEmpty ||
          f[3].isEmpty ||
          f[9].isEmpty ||
          (int.tryParse(f[4]) ?? 0) < 1) {
        throw const FormatException();
      }
    }
    if (type == ActionType.backup || type == ActionType.restore) {
      f[0] = backupPassword.text;
    }
    final out = name == null ? null : await target(name);
    if (name != null && out == null) return;
    if (!mounted) return;
    bloc.add((
      type: type,
      fields: f,
      trustFiles: trust,
      source: source,
      target: out,
    ));
    fields[0].clear();
    backupPassword.clear();
  }

  void renew(Map<String, dynamic> c) {
    go(Section.issue);
    setState(() {
      fields[1].text = c['customer'];
      fields[2].text = c['shop'];
      fields[3].text = c['allowedDeviceFingerprints'].join(', ');
      fields[4].text = c['maxDevices'].toString();
      fields[8].text = c['phone'] ?? '';
      fields[9].text = c['licenseId'];
      final last = DateTime.parse(c['expiresAt']).toLocal();
      start = last.isAfter(DateTime.now()) && last.year < 9999
          ? last
          : DateUtils.dateOnly(DateTime.now());
      plan = 'monthly';
      end = start.add(const Duration(days: 30));
    });
  }

  Future<void> dev(bool generate) async {
    final signer = DeveloperIssuer();
    if (generate) {
      final file = await target('developer.seed');
      if (file == null) return;
      await signer.generate(File(file));
      if (!mounted) return;
      setState(() => seed = file);
      notify('تم إنشاء البذرة. احفظها لدى المالك وصدّر الإعدادات العامة.');
      return;
    }
    final configData = await keys();
    final pair = await signer.read(File(seed));
    final expected = configData['DEVELOPER_PUBLIC_KEY'];
    if (expected == null) throw const FormatException();
    if (!mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تأكيد صلاحيات المطور'),
        content: Text(
          [
            fingerprint.text,
            date(developerEnd),
            ...grants.map((g) => permissions[g]!),
          ].join('\n'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('توقيع الترخيص'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final doc = await signer.issue(
      pair,
      fingerprint.text,
      developerEnd,
      grants,
      customerKey: configData['LICENSE_PUBLIC_KEY'],
      expected: expected,
    );
    final out = await target('developer.json');
    if (out == null) return;
    await File(out).create(exclusive: true);
    await File(out).writeAsString(doc, flush: true);
    if (!mounted) return;
    setState(() {
      grants
        ..clear()
        ..add('dashboard');
    });
    notify('تم إصدار ترخيص المطور');
  }

  Future<void> exportPublic() async {
    final signer = DeveloperIssuer(), cfg = await keys();
    final pub = await signer.publicKey(await signer.read(File(seed)));
    if (pub == base64.normalize(cfg['LICENSE_PUBLIC_KEY']) ||
        (cfg['DEVELOPER_PUBLIC_KEY'] != null &&
            cfg['DEVELOPER_PUBLIC_KEY'] != pub)) {
      throw const FormatException();
    }
    final out = await target('developer_config.json');
    if (out == null) return;
    await File(out).create(exclusive: true);
    await File(out).writeAsString(
      jsonEncode({
        'LICENSE_PUBLIC_KEY': cfg['LICENSE_PUBLIC_KEY'],
        'DEVELOPER_PUBLIC_KEY': pub,
      }),
      flush: true,
    );
    if (!mounted) return;
    setState(() => config = out);
    notify('تم تصدير المفتاحين العامين فقط');
  }

  Widget action(String text, IconData icon, Future<void> Function() fn) =>
      FilledButton.tonalIcon(
        onPressed: () => safe(fn),
        icon: Icon(icon),
        label: Text(text),
      );
  Widget input(
    String label,
    TextEditingController c, {
    bool password = false,
  }) => SizedBox(
    width: 310,
    child: TextField(
      controller: c,
      obscureText: password,
      enableSuggestions: !password,
      autocorrect: false,
      decoration: InputDecoration(labelText: label),
    ),
  );
  Widget group(List<Widget> children) => Wrap(
    spacing: 14,
    runSpacing: 16,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: children,
  );
  Widget panel(String title, List<Widget> children) => Card(
    elevation: 0,
    color: Colors.white,
    child: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    ),
  );
  Widget picker(String title, DateTime value, void Function(DateTime) set) =>
      action('$title  ${date(value)}', Icons.calendar_month_outlined, () async {
        final d = await showDatePicker(
          context: context,
          initialDate: value,
          firstDate: DateTime(1900),
          lastDate: DateTime(9999, 12, 31),
        );
        if (d != null && mounted) setState(() => set(d));
      });
  Widget path(String label, String value, void Function(String) change) =>
      ListTile(
        leading: const Icon(Icons.folder_open),
        title: Text(label),
        subtitle: Text(
          value.isEmpty ? 'اختر ملفاً' : value,
          textDirection: TextDirection.ltr,
        ),
        onTap: () => safe(() => choose(label, change)),
      );
  Widget get configTile =>
      path('ملف الإعدادات العامة', config, (v) => config = v);
  Widget get seedTile => path('بذرة المطور المستقلة', seed, (v) => seed = v);
  List<Widget> access() => [
    configTile,
    SwitchListTile(
      value: windows,
      onChanged: (v) => setState(() => windows = v),
      title: const Text('فتح خزنة حساب Windows بواسطة DPAPI'),
    ),
    if (!windows) ...[
      path('خزنة العميل', vault, (v) => vault = v),
      input('كلمة مرور الخزنة', fields[0], password: true),
    ],
  ];
  Widget editor() {
    final until = plan == 'custom' ? end : expiry(start, plan);
    return panel('بيانات الاشتراك', [
      group([
        input('اسم العميل', fields[1]),
        input('اسم المتجر', fields[2]),
        input('رقم الهاتف', fields[8]),
        input('رقم الترخيص', fields[9]),
        input('البصمات مفصولة بفاصلة', fields[3]),
        input('الحد الأقصى للأجهزة', fields[4]),
        DropdownButton<String>(
          value: plan,
          items: [
            for (final p in plans.entries)
              DropdownMenuItem(value: p.key, child: Text(p.value)),
          ],
          onChanged: (v) => setState(() => plan = v!),
        ),
        picker('البداية', start, (v) => start = v),
        if (plan == 'custom')
          picker('النهاية', end, (v) => end = v)
        else
          Text(plan == 'lifetime' ? 'بلا انتهاء' : 'حتى ${date(until)}'),
      ]),
      const Divider(height: 36),
      ...access(),
      const SizedBox(height: 18),
      group([
        action(
          'توقيع وحفظ الترخيص',
          Icons.verified_outlined,
          () => job(ActionType.issue, name: 'customer.license'),
        ),
        action('طلب جديد', Icons.refresh, () async {
          setState(() {
            for (final c in fields) {
              c.clear();
            }
            fields[4].text = '1';
            fields[9].text = const Uuid().v4();
            start = DateUtils.dateOnly(DateTime.now());
            plan = 'monthly';
          });
        }),
      ]),
    ]);
  }

  Widget browse(List<String> docs) {
    final rows = <Widget>[], seen = <String>{};
    for (final doc in docs) {
      final c = claims(doc), st = status(c);
      final ids = deviceIds(c);
      final key = customerIdentity(c['customer'], c['shop']);
      if ((filter != 'الكل' && filter != st) ||
          !c.values
              .join(' ')
              .toLowerCase()
              .contains(search.text.toLowerCase().trim())) {
        continue;
      }
      if (page == Section.customers && !seen.add(key)) continue;
      final kind = plans[c['term'] ?? c['licenseType']] ?? 'محدد المدة';
      final summary = "${c['customer']}  •  ${c['shop']}";
      final meta =
          "${c['phone'] ?? ''}  $kind  •  $st  •  ${date(DateTime.parse(c['issuedAt']))} — ${date(DateTime.parse(c['expiresAt']))}";
      for (final id in page == Section.devices ? ids : ['']) {
        rows.add(
          Card(
            elevation: 0,
            color: Colors.white,
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Icon(
                page.icon,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: SelectableText(id.isEmpty ? summary : id),
              subtitle: SelectableText(
                "${id.isEmpty ? '' : '$summary\n'}$meta\n${c['licenseId']}   •   ${ids.length}/${c['maxDevices']} أجهزة\n${id.isEmpty ? ids.join('، ') : ''}",
              ),
              trailing: Wrap(
                children: [
                  IconButton(
                    tooltip: 'تجديد وتعديل الأجهزة',
                    onPressed: () => renew(c),
                    icon: const Icon(Icons.autorenew),
                  ),
                  IconButton(
                    tooltip: 'التحقق والتصدير',
                    onPressed: () => safe(
                      () => job(
                        ActionType.saveCopy,
                        source: doc,
                        name: 'customer.license',
                      ),
                    ),
                    icon: const Icon(Icons.file_download_outlined),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        group([
          SizedBox(
            width: 310,
            child: TextField(
              controller: search,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                labelText: 'بحث بالاسم أو الهاتف أو الرقم أو البصمة',
              ),
            ),
          ),
          DropdownButton(
            value: filter,
            items: [
              for (final s in ['الكل', 'ساري', 'مجدول', 'منتهي'])
                DropdownMenuItem(value: s, child: Text(s)),
            ],
            onChanged: (s) => setState(() => filter = s!),
          ),
          if (page == Section.ledger)
            action(
              'استيراد ترخيص سابق',
              Icons.upload_file,
              () => job(ActionType.importDocument),
            ),
          if (page == Section.customers)
            action('عميل جديد', Icons.person_add_alt, () async {
              for (final field in fields) {
                field.clear();
              }
              fields[4].text = '1';
              fields[9].text = const Uuid().v4();
              start = DateUtils.dateOnly(DateTime.now());
              plan = 'monthly';
              go(Section.issue);
            }),
        ]),
        const SizedBox(height: 16),
        if (page == Section.renew)
          const Text(
            'اختر زر التجديد بجوار الترخيص. تبدأ الفترة الجديدة عند انتهاء الفترة الحالية أو من اليوم إذا انتهت.',
          ),
        if (rows.isEmpty)
          const Padding(
            padding: EdgeInsets.all(48),
            child: Center(child: Text('لا توجد سجلات مطابقة')),
          ),
        ...rows,
      ],
    );
  }

  Widget content(List<String> docs) {
    switch (page) {
      case Section.dashboard:
        final records = docs.map(claims).toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: const Color(0xff075b46),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'اشتراكات المتاجر',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 22),
                  group([
                    action(
                      'إصدار ترخيص',
                      Icons.add,
                      () async => go(Section.issue),
                    ),
                    action(
                      'فتح السجل',
                      Icons.history,
                      () async => go(Section.ledger),
                    ),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 18),
            group([
              for (final item in {
                'إجمالي الإصدارات': docs.length,
                'سارية': records.where((c) => status(c) == 'ساري').length,
                'منتهية': records.where((c) => status(c) == 'منتهي').length,
                'الأجهزة': distinctDevices(records),
              }.entries)
                SizedBox(
                  width: 185,
                  child: panel(item.key, [
                    Text(
                      '${item.value}',
                      style: const TextStyle(
                        fontSize: 32,
                        color: Color(0xff087f5b),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ]),
                ),
            ]),
            panel('أحدث الإصدارات', [
              if (docs.isEmpty)
                const Text('ابدأ بإصدار ترخيص أو استيراد ملف موقّع من السجل.'),
              for (final c in records.take(6))
                ListTile(
                  title: Text("${c['customer']} • ${c['shop']}"),
                  subtitle: Text(c['licenseId']),
                  trailing: Text(status(c)),
                ),
            ]),
          ],
        );
      case Section.issue:
        return editor();
      case Section.developer:
        return panel('ترخيص مطور مستقل', [
          configTile,
          seedTile,
          group([
            input('بصمة الجهاز', fingerprint),
            picker('ينتهي', developerEnd, (v) => developerEnd = v),
          ]),
          for (final p in permissions.entries)
            CheckboxListTile(
              title: Text(p.value),
              subtitle: Text(p.key),
              value: grants.contains(p.key),
              onChanged: p.key == 'dashboard'
                  ? null
                  : (v) => setState(() {
                      if (v == true) {
                        grants.add(p.key);
                      } else {
                        grants.remove(p.key);
                      }
                    }),
            ),
          action(
            'مراجعة وإصدار developer.json',
            Icons.verified_user_outlined,
            () => dev(false),
          ),
        ]);
      case Section.keys:
        return Column(
          children: [
            panel('مفتاح العميل', [
              ...access(),
              if (windows)
                input('كلمة مرور خزنة جديدة', fields[0], password: true),
              const SizedBox(height: 14),
              group([
                action(
                  'إنشاء خزنة مستقلة',
                  Icons.lock,
                  () => job(ActionType.generate, name: 'issuer.vault'),
                ),
                action(
                  'استيراد بذرة قديمة',
                  Icons.file_open,
                  () => job(ActionType.importSeed, name: 'issuer.vault'),
                ),
                action(
                  'تصدير المفتاح العام',
                  Icons.save_alt,
                  () =>
                      job(ActionType.exportConfig, name: 'license_config.json'),
                ),
              ]),
            ]),
            panel('مفتاح المطور', [
              const Text(
                'احتفظ بالبذرة خارج المشروع والتوزيع في مجلد محمي لحساب المالك. لا تُرسلها إلى العميل.',
              ),
              seedTile,
              group([
                action('إنشاء بذرة جديدة', Icons.key, () => dev(true)),
                action(
                  'تصدير الإعدادات العامة',
                  Icons.file_download,
                  exportPublic,
                ),
              ]),
            ]),
          ],
        );
      case Section.backup:
        return panel('سجل العملاء والتراخيص', [
          const Text(
            'الاستعادة تدمج المستندات بعد التحقق من التوقيعات. لا تشمل النسخة المفاتيح الخاصة.',
          ),
          const SizedBox(height: 20),
          input('كلمة مرور النسخة المشفرة', backupPassword, password: true),
          const SizedBox(height: 18),
          group([
            action(
              'نسخة مشفرة',
              Icons.backup,
              () => job(ActionType.backup, name: 'issues.history'),
            ),
            action(
              'استعادة ودمج',
              Icons.restore,
              () => job(ActionType.restore),
            ),
          ]),
        ]);
      case Section.settings:
        return panel('تفضيلات حساب Windows', [
          ...access(),
          const Text('تُحفظ مسارات الملفات وطريقة فتح الخزنة فقط.'),
          SelectableText(widget.dir.path),
          const SizedBox(height: 20),
          action('حفظ التفضيلات', Icons.save, () async {
            await preferences.save(config, vault, windows);
            notify('حُفظت التفضيلات');
          }),
        ]);
      default:
        return browse(docs);
    }
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<ManagerBloc, ManagerState>(
    listener: (_, state) {
      if (state.message.isNotEmpty) notify(state.message);
    },
    builder: (context, state) => Scaffold(
      body: AbsorbPointer(
        absorbing: working || state.busy,
        child: Row(
          children: [
            Container(
              width: MediaQuery.sizeOf(context).width < 760 ? 76 : 222,
              color: Colors.white,
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  vertical: 22,
                  horizontal: 8,
                ),
                children: [
                  const Icon(
                    Icons.shield_outlined,
                    size: 38,
                    color: Color(0xff087f5b),
                  ),
                  if (MediaQuery.sizeOf(context).width >= 760)
                    const Center(
                      child: Text(
                        'مدير التراخيص',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  const Divider(height: 32),
                  for (final s in Section.values)
                    Material(
                      color: s == page
                          ? const Color(0xffe1f4ed)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      child: Tooltip(
                        message: s.title,
                        child: ListTile(
                          selected: s == page,
                          leading: Icon(s.icon),
                          title: MediaQuery.sizeOf(context).width < 760
                              ? null
                              : Text(s.title),
                          onTap: () => go(s),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  if (state.busy || working) const LinearProgressIndicator(),
                  Expanded(
                    child: ListView(
                      key: ValueKey(page),
                      padding: const EdgeInsets.all(24),
                      children: [
                        Text(
                          page.title,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 18),
                        content(state.docs),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
