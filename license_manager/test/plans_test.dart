import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:license_manager/features/licenses/plans.dart';
import 'package:license_manager/issuer.dart';

void main() {
  test('calendar periods and signed single-device plans', () async {
    final issuer = Issuer();
    final pair = await issuer.algorithm.newKeyPair();
    final config = await issuer.config(pair);
    final start = DateTime(2028, 1, 31);
    expect(expiry(start, 'monthly'), DateTime(2028, 2, 29));
    expect(expiry(start, 'quarterly'), DateTime(2028, 4, 30));
    expect(expiry(start, 'yearly'), DateTime(2029, 1, 31));
    for (final plan in plans.keys.where((p) => p != 'custom')) {
      final doc = await issuer.issue(
        pair,
        'Customer',
        'Shop',
        ['device'],
        1,
        start,
        expiry(start, plan),
        plan: plan,
        number: 'L1',
        phone: '123',
      );
      expect(await issuer.trustedDocument(doc, [config]), isTrue);
      expect(claims(doc)['term'] ?? claims(doc)['licenseType'], plan);
      expect(claims(doc)['licenseId'], 'L1');
      final altered = jsonDecode(doc);
      altered['payload'] = jsonEncode({...claims(doc), 'phone': '456'});
      expect(
        await issuer.trustedDocument(jsonEncode(altered), [config]),
        isFalse,
      );
    }
  });
}
