import 'package:flutter/material.dart';

enum Accent {
  green(0xff00883d, 'أخضر', 'Green'),
  teal(0xff08b8a6, 'فيروزي', 'Teal'),
  blue(0xff1486ec, 'أزرق', 'Blue'),
  violet(0xff9149de, 'بنفسجي', 'Violet'),
  coral(0xfff96269, 'مرجاني', 'Coral'),
  amber(0xfff6a320, 'برتقالي', 'Amber');

  const Accent(this.argb, this.ar, this.en);
  final int argb;
  final String ar, en;
  Color get color => Color(argb);
  Color get ink {
    final h = HSLColor.fromColor(color);
    var value = h.withLightness(.265);
    while (value.toColor().computeLuminance() > .18 && value.lightness > .15) {
      value = value.withLightness(value.lightness - .01);
    }
    return value.toColor();
  }
}

typedef Appearance = ({
  ThemeMode mode,
  Accent accent,
  bool motion,
  String language,
});
const defaultAppearance = (
  mode: ThemeMode.system,
  accent: Accent.green,
  motion: true,
  language: 'ar',
);

abstract interface class AppearanceStore {
  Appearance get appearance;
  Future<void> saveAppearance(Appearance value);
}
