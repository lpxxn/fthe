import 'package:flutter/material.dart';

class ThemeController extends ChangeNotifier {
  ThemeMode mode = ThemeMode.light;
  String skinName = '浅色商务风';

  bool get isDark => mode == ThemeMode.dark;

  void toggleSkin() {
    if (isDark) {
      mode = ThemeMode.light;
      skinName = '浅色商务风';
    } else {
      mode = ThemeMode.dark;
      skinName = '深色科技风';
    }
    notifyListeners();
  }
}
