import 'package:flutter/material.dart';

class ThemeController extends ChangeNotifier {
  ThemeMode mode = ThemeMode.light;
  String skinName = '浅色商务风';

  void useDarkSkin() {
    mode = ThemeMode.dark;
    skinName = '深色科技风';
    notifyListeners();
  }
}
