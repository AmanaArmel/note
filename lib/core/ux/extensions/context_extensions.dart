import 'package:flutter/material.dart';

extension BuildContextMedia on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  bool get isDark => theme.brightness == Brightness.dark;
}


