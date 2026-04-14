import 'package:flutter/material.dart';

/// Listened to by [MaterialApp] in `main.dart` via [ValueListenableBuilder]; Phase 05 updates this for `ThemeMode`.
///
/// See `docs/LEARNING.md#phase05`.
final ValueNotifier<ThemeMode> appThemeMode = ValueNotifier(ThemeMode.system);
