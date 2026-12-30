import 'package:flutter/widgets.dart';

extension LaunchText on BuildContext {
  String tr(String ar,String en) => Localizations.localeOf(this).languageCode=='ar'?ar:en;
}

