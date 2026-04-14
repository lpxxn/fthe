import 'package:flutter/material.dart';

enum AppSkin {
  businessLight,
  techDark,
}

class ThemeController extends ChangeNotifier {
  AppSkin _skin = AppSkin.businessLight;

  AppSkin get skin => _skin;

  bool get isDark => _skin == AppSkin.techDark;

  String get skinName =>
      _skin == AppSkin.businessLight ? '浅色商务风' : '深色科技风';

  ThemeMode get themeMode => isDark ? ThemeMode.dark : ThemeMode.light;

  void toggleSkin() {
    _skin = isDark ? AppSkin.businessLight : AppSkin.techDark;
    notifyListeners();
  }
}
