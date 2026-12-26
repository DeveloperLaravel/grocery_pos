import 'package:flutter/material.dart';

ThemeData managerTheme() => ThemeData(
  useMaterial3: true,
  fontFamily: 'Cairo',
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xff087f5b),
    primary: const Color(0xff087f5b),
    secondary: const Color(0xff2b8c83),
  ),
  scaffoldBackgroundColor: const Color(0xfff5f8f6),
  inputDecorationTheme: const InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
      borderSide: BorderSide(color: Color(0xffd3dfda)),
    ),
  ),
  filledButtonTheme: const FilledButtonThemeData(
    style: ButtonStyle(minimumSize: WidgetStatePropertyAll(Size(120, 48))),
  ),
);
