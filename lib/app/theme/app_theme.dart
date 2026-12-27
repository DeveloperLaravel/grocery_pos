import 'package:flutter/material.dart';

import 'light_theme.dart';
import 'dark_theme.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData tinted(Color ink, Brightness brightness) =>
      brightness == Brightness.dark
      ? DarkTheme.build(ink)
      : LightTheme.build(ink);

  static ThemeData get light => LightTheme.theme;

  static ThemeData get dark => DarkTheme.theme;
}
