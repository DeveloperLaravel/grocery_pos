import 'dart:convert';

const plans = {
  'trial': 'تجريبي ٧ أيام',
  'monthly': 'شهري',
  'quarterly': 'ثلاثة أشهر',
  'sixMonths': 'ستة أشهر',
  'yearly': 'سنوي',
  'lifetime': 'مدى الحياة',
  'custom': 'مدة مخصصة',
};
DateTime expiry(DateTime start, String plan, {DateTime? custom}) {
  if (plan == 'custom') {
    if (custom == null || !custom.isAfter(start)) throw const FormatException();
    return custom;
  }
  if (plan == 'lifetime') return DateTime.utc(9999, 12, 31);
  if (plan == 'trial') return start.add(const Duration(days: 7));
  final month =
      start.month +
      const {'monthly': 1, 'quarterly': 3, 'sixMonths': 6, 'yearly': 12}[plan]!;
  final last = DateTime(start.year, month + 1, 0).day;
  return DateTime(
    start.year,
    month,
    start.day.clamp(1, last),
    start.hour,
    start.minute,
    start.second,
    start.millisecond,
    start.microsecond,
  );
}

Map<String, dynamic> claims(String doc) =>
    jsonDecode(jsonDecode(doc)['payload']) as Map<String, dynamic>;
String date(DateTime d) => d.toLocal().toIso8601String().split('T').first;
String status(Map<String, dynamic> c) {
  final now = DateTime.now();
  if (DateTime.parse(c['issuedAt']).isAfter(now)) return 'مجدول';
  return DateTime.parse(c['expiresAt']).isAfter(now) ? 'ساري' : 'منتهي';
}
