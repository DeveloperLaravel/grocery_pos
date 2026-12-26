import 'dart:convert';
import 'dart:io';

import 'package:injectable/injectable.dart';

import '../../models/activation_response_model.dart';
import 'license_remote_datasource.dart';

@LazySingleton(as: LicenseRemoteDataSource)
class LicenseRemoteDataSourceImpl implements LicenseRemoteDataSource {
  static const origin = String.fromEnvironment('LICENSE_API_URL');

  Future<String> _post(String action, String key, String fingerprint) async {
    final base = Uri.parse(origin);
    if (base.scheme != 'https' ||
        base.host.isEmpty ||
        base.userInfo.isNotEmpty) {
      throw StateError('Missing HTTPS endpoint');
    }
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      Future<String> request() async {
        final req = await client.postUrl(base.replace(
          pathSegments: [
            ...base.pathSegments.where((s) => s.isNotEmpty),
            action
          ],
        ));
        req.followRedirects = false;
        req.headers.contentType = ContentType.json;
        req.add(utf8.encode(
            jsonEncode({'licenseKey': key, 'fingerprint': fingerprint})));
        final response = await req.close();
        if (response.statusCode ~/ 100 != 2) {
          throw HttpException('Request rejected');
        }
        final bytes = <int>[];
        await for (final chunk in response) {
          if (bytes.length + chunk.length > 262144) {
            throw const FormatException();
          }
          bytes.addAll(chunk);
        }
        return utf8.decode(bytes);
      }

      return await request().timeout(const Duration(seconds: 20));
    } finally {
      client.close(force: true);
    }
  }

  Future<ActivationResponseModel> _signed(
      String action, String key, String id) async {
    final data =
        jsonDecode(await _post(action, key, id)) as Map<String, dynamic>;
    if (data['licenseKey'] != key) throw const FormatException();
    return ActivationResponseModel(
      licenseKey: key,
      payload: data['payload'] as String,
      signature: data['signature'] as String,
    );
  }

  @override
  Future<ActivationResponseModel> activate(String key, String fingerprint) =>
      _signed('activate', key, fingerprint);

  @override
  Future<ActivationResponseModel> renew(String key, String fingerprint) =>
      _signed('renew', key, fingerprint);

  @override
  Future<void> deactivate(String key, String fingerprint) async {
    await _post('deactivate', key, fingerprint);
  }
}
