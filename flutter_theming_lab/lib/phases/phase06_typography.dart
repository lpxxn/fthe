import 'package:flutter/material.dart';

import '../widgets/lesson_intro_card.dart';

/// Phase 06 — 字体与排版（M3 TextTheme + Google Fonts）。
///
/// 工程内通过 `GoogleFonts.sourceSans3TextTheme` 应用字体；也可改用 pubspec 本地 fonts（见讲义）。
///
/// 完整讲义：[docs/LEARNING.md#phase06](../../docs/LEARNING.md#phase06)。
class Phase06TypographyScreen extends StatelessWidget {
  const Phase06TypographyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('阶段六 · 字体与排版')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          LessonIntroCard(
            anchor: 'phase06',
            points: const <String>[
              'display/headline/title/body/label 形成字号阶梯，少用手写 fontSize。',
              'google_fonts 首次可能联网；离线项目可改用 assets 字体。',
              'app_themes 里已对 textTheme.apply(bodyColor: scheme.onSurface)。',
            ],
            exercise: '新建一页长文，仅使用 textTheme 等级，禁止 TextStyle(fontSize: …)。',
          ),
          const SizedBox(height: 20),
          Text('阅读示例', style: tt.headlineSmall),
          const SizedBox(height: 16),
          Text('使用 Material 3 类型体系', style: tt.titleLarge),
          const SizedBox(height: 8),
          Text(
            '正文 bodyLarge：行宽与行高决定长文舒适度。全局字体在 lib/theme/app_themes.dart 通过 '
            'GoogleFonts.sourceSans3TextTheme 应用。',
            style: tt.bodyLarge,
          ),
          const SizedBox(height: 12),
          Text(
            '标签 labelLarge · ALL CAPS 场景已少见，更多用于按钮与表单',
            style: tt.labelLarge,
          ),
          const SizedBox(height: 8),
          Text(
            '辅助 bodySmall',
            style: tt.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
