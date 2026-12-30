import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:url_launcher/url_launcher.dart';

class DriveLinkFailure implements Exception {
  final String message;
  const DriveLinkFailure(this.message);
}

@lazySingleton
class GoogleAuthDataSource {
  static const driveScope = 'https://www.googleapis.com/auth/drive.appdata';

  static const windowsClientId =
      '1089929722395-p8v9ts8pqje4jqd3ihv0af2fpl6qqehi.apps.googleusercontent.com';

  static const scopes = <String>[driveScope];

  final GoogleSignIn _signIn = GoogleSignIn.instance;
  static const _storage = FlutterSecureStorage();

  static const _refreshKey = 'grocery_pos_drive_refresh_token';
  static final _authEndpoint = Uri.parse(
    'https://accounts.google.com/o/oauth2/v2/auth',
  );
  static final _tokenEndpoint = Uri.parse(
    'https://oauth2.googleapis.com/token',
  );

  bool _androidInitialized = false;
  GoogleSignInAccount? _androidAccount;

  String? _windowsAccessToken;
  DateTime? _windowsExpiresAt;

  Future<void> connect({
    void Function(void Function()? cancel)? onWaiting,
  }) async {
    if (Platform.isAndroid) return _connectAndroid();
    if (Platform.isWindows) return _connectWindows(onWaiting);
    throw UnsupportedError('Backup supports Android and Windows only.');
  }

  Future<void> disconnect() async {
    if (Platform.isAndroid) {
      await _initAndroid();
      _androidAccount = null;
      await _signIn.disconnect();
      return;
    }
    if (Platform.isWindows) {
      _windowsAccessToken = null;
      _windowsExpiresAt = null;
      await _storage.delete(key: _refreshKey);
      return;
    }
    throw UnsupportedError('Backup supports Android and Windows only.');
  }

  Future<bool> isConnected() async {
    if (Platform.isWindows) {
      final token = await _storage.read(key: _refreshKey);
      return token != null && token.isNotEmpty;
    }

    if (Platform.isAndroid) {
      await _initAndroid();
      if (_androidAccount != null) return true;

      final future = _signIn.attemptLightweightAuthentication();
      if (future == null) return false;

      try {
        _androidAccount = await future;
        if (_androidAccount == null) return false;

        final auth = await _androidAccount!.authorizationClient
            .authorizationForScopes(scopes);
        return auth != null;
      } catch (_) {
        _androidAccount = null;
        return false;
      }
    }

    return false;
  }

  Future<Map<String, String>> authorizationHeaders() async {
    if (Platform.isAndroid) return _androidHeaders();

    if (Platform.isWindows) {
      final token = await _validWindowsToken();
      return {'Authorization': 'Bearer $token'};
    }

    throw UnsupportedError('Backup supports Android and Windows only.');
  }

  Future<void> _initAndroid() async {
    if (_androidInitialized) return;
    await _signIn.initialize();
    _androidInitialized = true;
  }

  Future<void> _connectAndroid() async {
    await _initAndroid();

    if (!_signIn.supportsAuthenticate()) {
      throw StateError(
        'Google Sign-In is not supported on this Android device.',
      );
    }

    final account = await _signIn.authenticate(scopeHint: scopes);

    var auth = await account.authorizationClient.authorizationForScopes(scopes);
    auth ??= await account.authorizationClient.authorizeScopes(scopes);

    _androidAccount = account;
  }

  Future<GoogleSignInAccount> _androidUser() async {
    await _initAndroid();
    if (_androidAccount != null) return _androidAccount!;

    final future = _signIn.attemptLightweightAuthentication();
    if (future != null) {
      final account = await future;
      if (account != null) {
        _androidAccount = account;
        return account;
      }
    }

    throw StateError('Google Drive غير متصل. اضغط ربط Google Drive أولاً.');
  }

  Future<Map<String, String>> _androidHeaders() async {
    final account = await _androidUser();
    final headers = await account.authorizationClient.authorizationHeaders(
      scopes,
    );

    if (headers == null) {
      throw StateError('صلاحية Google Drive انتهت. أعد ربط الحساب.');
    }
    return headers;
  }

  Future<void> _connectWindows(
    void Function(void Function()? cancel)? onWaiting,
  ) async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    try {
      final redirect = Uri.parse('http://127.0.0.1:${server.port}');

      final verifier = _random(64);
      final challenge = base64Url
          .encode(sha256.convert(ascii.encode(verifier)).bytes)
          .replaceAll('=', '');
      final state = _random(32);

      final url = _authEndpoint.replace(
        queryParameters: {
          'client_id': windowsClientId,
          'redirect_uri': redirect.toString(),
          'response_type': 'code',
          'scope': scopes.join(' '),
          'code_challenge': challenge,
          'code_challenge_method': 'S256',
          'state': state,
          'access_type': 'offline',
          'prompt': 'consent',
        },
      );

      final result = Completer<String?>();
      // Ignore unrelated requests such as browser probes and stale callbacks.
      server.listen(
        (request) async {
          final q = request.uri.queryParameters;
          if (result.isCompleted ||
              request.method != 'GET' ||
              request.uri.path != '/' ||
              q['state'] != state ||
              (!q.containsKey('error') && !q.containsKey('code'))) {
            request.response.statusCode = HttpStatus.notFound;
            try {
              await request.response.close();
            } catch (_) {}
            return;
          }
          final code = q['code'];
          final accepted =
              !q.containsKey('error') && code != null && code.isNotEmpty;
          result.complete(accepted ? code : '');
          try {
            await _browserReply(
              request,
              accepted,
              accepted
                  ? 'تم استلام رد Google. ارجع إلى تطبيق المبيعات للتأكد من اكتمال الربط.'
                  : 'لم يكتمل التفويض. ارجع إلى التطبيق وأعد المحاولة.',
            );
          } catch (_) {
            // Closing the browser must not invalidate a received authorization.
          }
        },
        onError: (Object error) {
          if (!result.isCompleted) result.complete('');
        },
      );
      final opened = await launchUrl(url, mode: LaunchMode.externalApplication);
      if (!opened) throw const DriveLinkFailure('تعذر فتح المتصفح.');
      onWaiting?.call(() {
        if (!result.isCompleted) result.complete(null);
      });
      final String? code;
      try {
        code = await result.future.timeout(const Duration(minutes: 5));
      } on TimeoutException {
        if (!result.isCompleted) result.complete(null);
        throw const DriveLinkFailure(
          'انتهت مهلة الربط. أغلق تبويبات تسجيل الدخول القديمة وابدأ الربط من التطبيق من جديد.',
        );
      } finally {
        onWaiting?.call(null);
      }
      if (code == null) {
        throw const DriveLinkFailure(
          'أُلغي الانتظار. أغلق تبويب الربط القديم.',
        );
      }
      if (code.isEmpty) {
        throw const DriveLinkFailure(
          'لم يكتمل تفويض Google. أعد الربط من التطبيق.',
        );
      }
      try {
        await _exchangeWindowsCode(code, redirect, verifier);
      } on TimeoutException {
        throw const DriveLinkFailure(
          'وصل رد المتصفح لكن انتهت مهلة الاتصال بخدمة Google. أعد الربط.',
        );
      }
    } finally {
      await server.close(force: false);
    }
  }

  static const _desktopSecret = String.fromEnvironment(
    'GOOGLE_DESKTOP_CLIENT_SECRET',
  );

  Future<void> _exchangeWindowsCode(
    String code,
    Uri redirect,
    String verifier,
  ) async {
    final response = await http
        .post(
          _tokenEndpoint,
          headers: {'Content-Type': 'application/x-www-form-urlencoded'},
          body: {
            'client_id': windowsClientId,
            if (_desktopSecret.isNotEmpty) 'client_secret': _desktopSecret,
            'code': code,
            'code_verifier': verifier,
            'grant_type': 'authorization_code',
            'redirect_uri': redirect.toString(),
          },
        )
        .timeout(const Duration(seconds: 30));

    final json = _tokenJson(response);
    final access = json['access_token'] as String?;
    final refresh = json['refresh_token'] as String?;
    final expires = int.tryParse('${json['expires_in'] ?? 3600}') ?? 3600;

    if (access == null || access.isEmpty) {
      throw StateError('Google returned no access token.');
    }

    _windowsAccessToken = access;
    _windowsExpiresAt = DateTime.now().add(Duration(seconds: expires));

    if (refresh != null && refresh.isNotEmpty) {
      await _storage.write(key: _refreshKey, value: refresh);
    }

    final stored = await _storage.read(key: _refreshKey);
    if (stored == null || stored.isEmpty) {
      throw StateError('Google returned no refresh token.');
    }
  }

  Future<String> _validWindowsToken() async {
    if (_windowsAccessToken != null &&
        _windowsExpiresAt != null &&
        DateTime.now().isBefore(
          _windowsExpiresAt!.subtract(const Duration(minutes: 1)),
        )) {
      return _windowsAccessToken!;
    }

    final refresh = await _storage.read(key: _refreshKey);
    if (refresh == null || refresh.isEmpty) {
      throw StateError('Google Drive غير متصل.');
    }

    final response = await http
        .post(
          _tokenEndpoint,
          headers: {'Content-Type': 'application/x-www-form-urlencoded'},
          body: {
            'client_id': windowsClientId,
            if (_desktopSecret.isNotEmpty) 'client_secret': _desktopSecret,
            'refresh_token': refresh,
            'grant_type': 'refresh_token',
          },
        )
        .timeout(const Duration(seconds: 30));

    final json = _tokenJson(response);
    final access = json['access_token'] as String?;
    final expires = int.tryParse('${json['expires_in'] ?? 3600}') ?? 3600;

    if (access == null || access.isEmpty) {
      throw StateError('Could not refresh Google access token.');
    }

    _windowsAccessToken = access;
    _windowsExpiresAt = DateTime.now().add(Duration(seconds: expires));
    return access;
  }

  Map<String, dynamic> _tokenJson(http.Response response) {
    final decoded = jsonDecode(response.body);
    final data = decoded is Map<String, dynamic>
        ? decoded
        : <String, dynamic>{};

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final error = data['error'];
      if (_desktopSecret.isEmpty &&
          (data['error_description'] ?? '').toString().contains(
            'client_secret',
          )) {
        throw const DriveLinkFailure(
          'طلبت Google إعداد GOOGLE_DESKTOP_CLIENT_SECRET لعميل Windows. راجع إعدادات عميل سطح المكتب.',
        );
      }
      const known = {
        'invalid_client',
        'invalid_grant',
        'invalid_request',
        'unauthorized_client',
        'access_denied',
      };
      final reason = known.contains(error) ? error : response.statusCode;
      throw DriveLinkFailure(
        'تعذر إكمال تفويض Google ($reason). أعد الربط من التطبيق.',
      );
    }
    return data;
  }

  Future<void> _browserReply(
    HttpRequest request,
    bool success,
    String message,
  ) async {
    request.response.headers.contentType = ContentType.html;
    request.response.persistentConnection = false;
    request.response.headers.set('Cache-Control', 'no-store');
    request.response.headers.set('Referrer-Policy', 'no-referrer');
    request.response.write(
      '<!doctype html><html lang="ar" dir="rtl"><head><link rel="icon" href="data:,"><meta charset="utf-8">'
      '<title>Grocery POS</title></head><body style="font-family:Segoe UI;padding:40px">'
      '<h2>${success ? 'تم استلام الرد' : 'تعذّر التفويض'}</h2><p>$message</p>'
      '<p>يمكنك إغلاق هذا التبويب.</p></body></html>',
    );
    await request.response.close();
  }

  String _random(int length) {
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~';
    final rnd = Random.secure();
    return List.generate(
      length,
      (_) => chars[rnd.nextInt(chars.length)],
    ).join();
  }
}
