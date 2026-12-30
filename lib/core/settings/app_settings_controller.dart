import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'appearance.dart';

@singleton
class AppSettingsController extends ChangeNotifier implements AppearanceStore {
  AppSettingsController(this._prefs) {
    _load();
  }
  final SharedPreferences _prefs;
  static const _key = 'appearance_v1';
  static const _compact = 'compact_mode';
  static const _photos = 'counter_product_photos';
  late Appearance _current;
  bool _busy = false;
  bool get isSaving => _busy;
  @override
  Appearance get appearance => _current;
  ThemeMode get themeMode => _current.mode;
  bool get counterMotion => _current.motion;
  bool get counterPhotos => _prefs.getBool(_photos) ?? true;
  bool get compactMode => _prefs.getBool(_compact) ?? false;

  static const _scale = 'display_text_percent_v1';
  static const _bold = 'display_bold_v1';
  int get textPercent => (_prefs.getInt(_scale) ?? 100).clamp(90, 120).toInt();
  bool get boldText => _prefs.getBool(_bold) ?? false;

  Future<void> setTextPercent(int value) =>
      _write(() => _prefs.setInt(_scale, value.clamp(90, 120).toInt()));
  Future<void> setBoldText(bool value) =>
      _write(() => _prefs.setBool(_bold, value));

  ThemeData applyDensity(ThemeData theme) => compactMode
      ? theme.copyWith(visualDensity: VisualDensity.compact)
      : theme;

  void _load() {
    Map<String, dynamic> saved = {};
    try {
      final data = jsonDecode(_prefs.getString(_key) ?? '{}');
      if (data is Map<String, dynamic>) saved = data;
    } on FormatException {
      /* Read the original preferences below. */
    }
    final mode = saved['mode'] ?? _prefs.getString('app_theme_mode');
    _current = (
      mode: ThemeMode.values.firstWhere(
        (v) => v.name == mode,
        orElse: () => ThemeMode.system,
      ),
      accent: Accent.values.firstWhere(
        (v) => v.name == saved['accent'],
        orElse: () => Accent.green,
      ),
      language: saved['language'] == 'en' ? 'en' : 'ar',
      motion: saved['motion'] is bool
          ? saved['motion'] as bool
          : _prefs.getBool('counter_cart_motion') ?? true,
    );
  }

  Future<void> _write(Future<bool> Function() action) async {
    if (_busy) throw StateError('Settings save in progress');
    _busy = true;
    notifyListeners();
    try {
      if (!await action()) throw StateError('Preferences write failed');
      _load();
    } catch (_) {
      await _prefs.reload();
      rethrow;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<bool> _store(Appearance a) => _prefs.setString(
    _key,
    jsonEncode({
      'mode': a.mode.name,
      'motion': a.motion,
      'accent': a.accent.name,
      'language': a.language,
    }),
  );
  @override
  Future<void> saveAppearance(Appearance value) => _write(() => _store(value));
  Future<void> setThemeMode(ThemeMode value) => saveAppearance((
    mode: value,
    accent: _current.accent,
    motion: counterMotion,
    language: _current.language,
  ));
  Future<void> setCounterMotion(bool value) => saveAppearance((
    mode: themeMode,
    accent: _current.accent,
    motion: value,
    language: _current.language,
  ));
  Future<void> setCounterPhotos(bool value) =>
      _write(() => _prefs.setBool(_photos, value));
  Future<void> setCompactMode(bool value) =>
      _write(() => _prefs.setBool(_compact, value));
  Future<void> resetDefaults() => _write(
    () async =>
        await _prefs.setInt(_scale, 100) &&
        await _prefs.setBool(_bold, false) &&
        await _prefs.setBool(_compact, false) &&
        await _prefs.setBool(_photos, true) &&
        await _store(defaultAppearance),
  );
}
