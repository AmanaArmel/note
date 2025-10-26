import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  Color _primarySeedColor = Colors.orange;

  ThemeMode get themeMode => _themeMode;
  Color get primarySeedColor => _primarySeedColor;

  static const List<Color> availablePrimaryColors = <Color>[
    Colors.orange,
    Colors.teal,
    Colors.purple,
    Colors.blue,
    Colors.green,
    Colors.pink,
    Colors.indigo,
  ];

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setPrimaryColor(Color color) {
    if (_primarySeedColor == color) return;
    _primarySeedColor = color;
    notifyListeners();
  }
}

