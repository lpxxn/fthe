// Flutter 主题实验室入口：DynamicColorBuilder → AppThemes → MaterialApp。
// 分阶段讲义：docs/LEARNING.md；运行说明：README.md。
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';

import 'phase_hub.dart';
import 'theme/app_themes.dart';
import 'theme/theme_mode_notifier.dart';

void main() {
  runApp(const ThemingLabApp());
}

class ThemingLabApp extends StatelessWidget {
  const ThemingLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
        return ValueListenableBuilder<ThemeMode>(
          valueListenable: appThemeMode,
          builder: (BuildContext context, ThemeMode mode, Widget? child) {
            return MaterialApp(
              title: 'Flutter 主题实验室',
              theme: AppThemes.light(lightDynamic),
              darkTheme: AppThemes.dark(darkDynamic),
              themeMode: mode,
              home: child,
            );
          },
          child: const PhaseHub(),
        );
      },
    );
  }
}
