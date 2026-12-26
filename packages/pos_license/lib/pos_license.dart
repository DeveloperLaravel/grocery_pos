import 'dart:convert';
import 'dart:io';
import 'package:cryptography/cryptography.dart';
import 'package:uuid/uuid.dart';

class InstallationId {
  static bool valid(String id) => RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$').hasMatch(id);
  static File get _public => File('${Platform.environment['LOCALAPPDATA']!}/GroceryPOS/installation.id');
  // Only POS establishes identity. Never trust the public copy for activation.
  static Future<String> resolve(Future<String?> Function() read, Future<void> Function(String) save) async {
    var id=await read();
    if(id==null || id.isEmpty){
      id=const Uuid().v4();
      await save(id);
    }
    if(Platform.isWindows && !Platform.environment.containsKey('FLUTTER_TEST') && valid(id)){
      try {
        final file=_public;
        if(!await file.exists() || await file.readAsString()!=id){
          await file.parent.create(recursive:true);
          await file.writeAsString(id, flush:true);
        }
      } on IOException { /* Manual copy remains available. */ }
      on FormatException { /* Ignore corrupt public copy. */ }
    }
    return id;
  }
  static Future<String> current() async {
    final id=await _public.readAsString();
    if(!valid(id)) throw const FormatException();
    return id;
  }
}
class LicenseProblem implements Exception {
  const LicenseProblem(this.message);
  final String message;
}
Future<Map<String,dynamic>> checkDeveloper(String document, String key, String customer,
 Future<String> Function() fingerprint, Future<DateTime> Function() now, Set<String> allowed) async {
  if (utf8.encode(document).length > 16384) {
    throw const LicenseProblem('ملف المطور أكبر من الحد المسموح.');
  }
  final bytes = base64Decode(key);
    if (bytes.length != 32 ||
        (customer.isNotEmpty &&
            base64Encode(bytes) ==
                base64Encode(base64Decode(customer)))) {
      throw const LicenseProblem('مفتاح المطور غير صالح أو مستخدم للعميل أيضاً.');
    }
    final envelope = jsonDecode(document) as Map<String, dynamic>;
    if (envelope.length != 2) {
      throw const LicenseProblem('صيغة ملف المطور غير صحيحة.');
    }
    final payload = base64Decode(envelope['payload'] as String);
    final signature = base64Decode(envelope['signature'] as String);
    if (signature.length != 64 ||
        !await Ed25519().verify(
          payload,
          signature: Signature(
            signature,
            publicKey: SimplePublicKey(bytes, type: KeyPairType.ed25519),
          ),
        )) {
      throw const LicenseProblem('توقيع المطور غير صحيح. تحقق من مفتاح البناء وسلامة الملف.');
    }
    final claims = jsonDecode(utf8.decode(payload)) as Map<String, dynamic>;
    if (claims['type'] != 'grocery-pos/developer/v1' ||
        claims['fingerprint'] == '' ||
        claims['fingerprint'] != await fingerprint()) {
      throw const LicenseProblem('نوع الترخيص أو بصمة الجهاز غير مطابقة.');
    }
    final permissions = (claims['permissions'] as List)
        .cast<String>()
        
        .toSet();
    if (!permissions.contains('dashboard') || !allowed.containsAll(permissions)) {
      throw const LicenseProblem('صلاحيات غير صالحة أو تنقصها لوحة المطور.');
    }
    final current = (await now()).millisecondsSinceEpoch;
    if (current < (claims['issued'] as int)) {
      throw const LicenseProblem('لم يبدأ سريان الترخيص بعد.');
    }
    if (
        current >= (claims['expires'] as int)) {
      throw const LicenseProblem('انتهى ترخيص المطور. استورد ملف التجديد.');
    }
return claims;
}
