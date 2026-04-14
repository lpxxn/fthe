import 'package:flutter/material.dart';

import '../theme/theme_mode_notifier.dart';
import '../widgets/lesson_intro_card.dart';

/// Phase 05 — 亮/暗主题与对比度（theme、darkTheme、themeMode）。
///
/// 修改全局模式见 `theme_mode_notifier.dart` 中的 `appThemeMode`；反例演示硬编码白底白字的危害。
///
/// 完整讲义：[docs/LEARNING.md#phase05](../../docs/LEARNING.md#phase05)。
class Phase05DarkModeScreen extends StatelessWidget {
  const Phase05DarkModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;
    final ColorScheme cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('阶段五 · 亮暗模式')),
      body: ValueListenableBuilder<ThemeMode>(
        valueListenable: appThemeMode,
        builder: (BuildContext context, ThemeMode mode, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: <Widget>[
              LessonIntroCard(
                anchor: 'phase05',
                points: const <String>[
                  'MaterialApp 需要成对的 theme 与 darkTheme，再配合 ThemeMode。',
                  '容器背景用 surface*，文字用 onSurface*，避免 Colors.white 写死。',
                  '动态色在部分设备上可能为 null，AppThemes 会回退 Flex 生成的 ColorScheme。',
                ],
                exercise: '切到深色，检查你项目里是否还有「浅色字 + 浅色底」组合。',
              ),
              const SizedBox(height: 20),
              Text('当前 themeMode: ${mode.name}', style: tt.titleMedium),
              const SizedBox(height: 8),
              Text(
                '界面 brightness: ${Theme.of(context).brightness.name}',
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
              const SizedBox(height: 12),
              SegmentedButton<ThemeMode>(
                segments: const <ButtonSegment<ThemeMode>>[
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.light,
                    label: Text('浅色'),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.dark,
                    label: Text('深色'),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.system,
                    label: Text('系统'),
                  ),
                ],
                selected: <ThemeMode>{mode},
                onSelectionChanged: (Set<ThemeMode> next) {
                  appThemeMode.value = next.first;
                },
              ),
              const SizedBox(height: 24),
              Text('反例：硬编码白底白字在暗色下会「消失」', style: tt.titleSmall),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.white,
                child: const Text(
                  '这段文字若仍是浅灰/白色，在浅色主题下可能看不清——应用 theme 后应消失此类组合。',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 24),
              Text('推荐：容器跟 surface，文字跟 onSurface', style: tt.titleSmall),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '在亮/暗之间切换，这段应始终保持可读。',
                  style: tt.bodyMedium?.copyWith(color: cs.onSurface),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
