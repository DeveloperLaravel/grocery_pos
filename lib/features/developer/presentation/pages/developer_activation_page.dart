import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:pos_license/pos_license.dart';
import '../../../../app/di/injection.dart';
import '../../../../core/licensing/device/device_fingerprint_service.dart';
import '../../domain/repositories/developer.dart';

class DeveloperActivationPage extends StatefulWidget {
  const DeveloperActivationPage({super.key});
  @override
  State<DeveloperActivationPage> createState() =>
      _DeveloperActivationPageState();
}

class _DeveloperActivationPageState extends State<DeveloperActivationPage> {
  String? id, error;
  bool busy = false;
  @override
  void initState() {
    super.initState();
    check(false);
  }

  Future<void> check(bool pick) async {
    setState(() => busy = true);
    try {
      id = await getIt<DeviceFingerprintService>().getFingerprint();
      String? document;
      if (pick) {
        final result = await FilePicker.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['json'],
        );
        if (result == null) return;
        final file = File(result.files.single.path!);
        if (await file.length() > 16384) {
          throw const LicenseProblem('ملف المطور أكبر من 16 كيلوبايت.');
        }
        document = await file.readAsString();
      }
      final license = await getIt<DeveloperGuard>().activate(document);
      if (mounted && license != null) context.go('/developer');
    } on LicenseProblem catch (e) {
      error = e.message;
    } on StateError {
      error = 'تعذر التحقق من سجل الوقت الآمن. تحقق من ساعة الجهاز.';
    } on FileSystemException {
      error = 'تعذر قراءة الملف. تحقق من المسار وإذن القراءة.';
    } on PlatformException {
      error = 'تعذر فتح منتقي الملفات أو التخزين الآمن لحساب Windows.';
    } catch (_) {
      error = 'ملف developer.json غير صالح. تحقق من التنسيق والحقول.';
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: SizedBox(
        width: 520,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(24),
          children: [
            const Icon(
              Icons.verified_user_outlined,
              size: 64,
              color: Color(0xff087f5b),
            ),
            Text(
              'تفعيل ترخيص المطور وتجديده',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            const Text(
              'أرسل هذه البصمة إلى مدير التراخيص ثم استورد الملف الموقّع لهذا الجهاز.',
            ),
            if (id != null) ...[
              SelectableText(id!, textDirection: TextDirection.ltr),
              TextButton.icon(
                onPressed: () => Clipboard.setData(ClipboardData(text: id!)),
                icon: const Icon(Icons.copy),
                label: const Text('نسخ البصمة'),
              ),
            ],
            if (error != null)
              Text(
                error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            if (busy)
              const LinearProgressIndicator()
            else
              FilledButton.icon(
                onPressed: () => check(true),
                icon: const Icon(Icons.upload_file),
                label: const Text('استيراد developer.json'),
              ),
          ],
        ),
      ),
    ),
  );
}
