import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../../../app/di/injection.dart';
import '../../data/models/license_model.dart';
import '../../domain/usecases/activate_offline_license.dart';

class OfflineActivationPage extends StatefulWidget {
  const OfflineActivationPage({super.key});

  @override
  State<OfflineActivationPage> createState() => _OfflineActivationPageState();
}

class _OfflineActivationPageState extends State<OfflineActivationPage> {
  bool _busy = false;
  String? _message;

  Future<void> _pickLicense() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['license', 'json'],
      withData: true,
    );
    if (result == null || result.files.single.bytes == null) return;

    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      final map = jsonDecode(utf8.decode(result.files.single.bytes!));
      if (map is! Map<String, dynamic> ||
          map['licenseKey'] is! String ||
          map['payload'] is! String ||
          map['signature'] is! String) {
        throw const FormatException('صيغة ملف الترخيص غير صحيحة');
      }
      await getIt<ActivateOfflineLicense>()(LicenseModel(
        licenseKey: map['licenseKey'] as String,
        payload: map['payload'] as String,
        signature: map['signature'] as String,
        status: 'pending',
        issuedAt: DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
        expiresAt: DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
        maxDevices: 1,
        isOffline: true,
      ));
      if (mounted) setState(() => _message = 'تم تفعيل الترخيص بنجاح');
    } catch (error) {
      if (mounted) setState(() => _message = 'تعذر تفعيل الترخيص: $error');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('التفعيل دون اتصال')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.verified_user_outlined, size: 56),
                    const SizedBox(height: 16),
                    const Text('اختر ملف الترخيص الموقع من الجهة المصدرة.'),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _busy ? null : _pickLicense,
                      icon: _busy
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.upload_file),
                      label: const Text('اختيار ملف الترخيص'),
                    ),
                    if (_message != null) ...[
                      const SizedBox(height: 16),
                      Text(_message!, textAlign: TextAlign.center),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
