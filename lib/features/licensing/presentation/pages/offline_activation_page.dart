import '../../../../core/licensing/claims/license_claims.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/licensing/crypto/license_public_key.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/di/injection.dart';
import '../../../../core/licensing/device/device_fingerprint_service.dart';
import '../bloc/license_bloc.dart';
import '../bloc/license_event.dart';
import '../bloc/license_state.dart';

class OfflineActivationPage extends StatefulWidget {
  final bool expired;
  const OfflineActivationPage({super.key, this.expired = false});

  @override
  State<OfflineActivationPage> createState() => _OfflineActivationPageState();
}

class _OfflineActivationPageState extends State<OfflineActivationPage> {
  List<int>? selected;
  bool submitted = false;
  late final device = getIt<DeviceFingerprintService>().getFingerprint();
  bool picking = false;

  Future<void> pick() async {
    if (picking) return;
    setState(() {
      selected = null;
      picking = true;
    });
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['license', 'json'],
      );
      if (file == null || !mounted) return;
      if (await file.length() > 262144) throw const FormatException();
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      if (bytes.isEmpty || bytes.length > 262144) {
        throw const FormatException();
      }
      setState(() => selected = bytes);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر فتح ملف الترخيص')),
        );
      }
    } finally {
      if (mounted) setState(() => picking = false);
    }
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => getIt<LicenseBloc>()..add(const LicenseEvent.load()),
        child: Scaffold(
          appBar: AppBar(title: const Text('تفعيل الترخيص وتجديده')),
          body: BlocConsumer<LicenseBloc, LicenseState>(
            listener: (context, state) {
              if (state.status == LicenseStatus.loading || !submitted) return;
              submitted = false;
              if (state.status == LicenseStatus.active) {
                context.go('/splash');
              }
            },
            builder: (context, state) {
              final bloc = context.read<LicenseBloc>();
              final busy = picking || state.status == LicenseStatus.loading;
              return Center(
                  child: SizedBox(
                      width: 540,
                      child: ListView(
                        shrinkWrap: true,
                        padding: const EdgeInsets.all(24),
                        children: [
                          const Icon(Icons.point_of_sale_rounded,
                              size: 64, color: Color(0xff087f5b)),
                          Text('Grocery POS',
                              textAlign: TextAlign.center,
                              style:
                                  Theme.of(context).textTheme.headlineMedium),
                          const SizedBox(height: 18),
                          if (widget.expired)
                            const Text(
                                'انتهت صلاحية الترخيص. استورد ملف التجديد.'),
                          if (state.status == LicenseStatus.active &&
                              state.license != null)
                            Text(
                                'الترخيص فعال • ${LicenseClaims.fromPayload(state.license!.payload).summary}'),
                          if (state.status == LicenseStatus.inactive)
                            const Text('لا يوجد ترخيص مفعل'),
                          const Text(String.fromEnvironment('LICENSE_CONTACT',
                              defaultValue:
                                  'للتفعيل والدعم تواصل مع مورّد البرنامج')),
                          const SizedBox(height: 18),
                          const Text(
                              'أرسل معرّف الجهاز للجهة المصدرة للحصول على ملف موقّع.'),
                          const SizedBox(height: 12),
                          FutureBuilder<String>(
                            future: device,
                            builder: (context, result) {
                              final id = result.data;
                              if (id == null) {
                                return Text(result.hasError
                                    ? 'تعذر قراءة معرّف الجهاز'
                                    : 'جارٍ قراءة المعرّف…');
                              }
                              return Column(children: [
                                SelectableText(id),
                                TextButton.icon(
                                  icon: const Icon(Icons.copy),
                                  label: const Text('نسخ بصمة الجهاز'),
                                  onPressed: () async {
                                    final messenger =
                                        ScaffoldMessenger.of(context);
                                    try {
                                      await Clipboard.setData(
                                          ClipboardData(text: id));
                                      if (context.mounted) {
                                        messenger.showSnackBar(const SnackBar(
                                            content: Text('تم نسخ المعرّف')));
                                      }
                                    } on PlatformException {
                                      if (context.mounted) {
                                        messenger.showSnackBar(const SnackBar(
                                            content: Text(
                                                'تعذر النسخ. حدّد المعرّف وانسخه يدوياً.')));
                                      }
                                    }
                                  },
                                ),
                              ]);
                            },
                          ),
                          if (!LicensePublicKey.configured)
                            const Text(
                                'المفتاح العام غير صالح في هذه النسخة. اطلب من المورّد إعادة البناء بملف license_config.json الصحيح.'),
                          const SizedBox(height: 20),
                          FilledButton.icon(
                            onPressed: busy ? null : pick,
                            icon: const Icon(Icons.upload_file),
                            label: const Text('اختيار customer.license'),
                          ),
                          if (selected != null)
                            const Text('تم اختيار الملف. اضغط لتأكيد التفعيل.'),
                          FilledButton(
                              onPressed: busy || selected == null
                                  ? null
                                  : () {
                                      submitted = true;
                                      bloc.add(LicenseEvent.file(selected!));
                                    },
                              child: const Text('تفعيل البرنامج')),
                          OutlinedButton(
                              onPressed: busy
                                  ? null
                                  : () {
                                      submitted = true;
                                      bloc.add(const LicenseEvent.validate());
                                    },
                              child: const Text('إعادة التحقق')),
                          if (busy) const LinearProgressIndicator(),
                          if (state.message != null) Text(state.message!),
                          TextButton(
                              onPressed: busy
                                  ? null
                                  : () => context.go('/license/status'),
                              child: const Text('حالة الترخيص')),
                        ],
                      )));
            },
          ),
        ),
      );
}
