import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import '../widgets/lesson_intro_card.dart';

/// Phase 07 — [ThemeExtension] 设计令牌（success/warning、间距、圆角等）。
///
/// 标准语义仍用 [ColorScheme]；Extension 承载产品专有、Material 未覆盖的令牌。
///
/// 完整讲义：[docs/LEARNING.md#phase07](../../docs/LEARNING.md#phase07)。
class Phase07ThemeExtensionScreen extends StatelessWidget {
  const Phase07ThemeExtensionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppSpacing spacing = context.appSpacing;
    final TextTheme tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('阶段七 · ThemeExtension')),
      body: ListView(
        padding: spacing.pagePadding,
        children: <Widget>[
          LessonIntroCard(
            anchor: 'phase07',
            points: const <String>[
              'AppSpacing 挂在 ThemeData.extensions，读取用 context.appSpacing。',
              'copyWith / lerp 写好可在主题切换动画时更顺滑。',
              'success/warning 等不适合硬塞进 ColorScheme 时放 Extension。',
            ],
            exercise: '把阶段二设置行的圆角或外边距改为 spacing.radiusLg / pagePadding。',
          ),
          const SizedBox(height: 20),
          Text('AppSpacing', style: tt.titleLarge),
          const SizedBox(height: 8),
          Text(
            'radiusLg = ${spacing.radiusLg.toStringAsFixed(0)} · success / warning 语义色',
            style: tt.bodyMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                child: _TokenCard(label: 'success', color: spacing.success),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _TokenCard(label: 'warning', color: spacing.warning),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('与 ColorScheme 并存：扩展放「设计系统专有」令牌', style: tt.titleSmall),
        ],
      ),
    );
  }
}

class _TokenCard extends StatelessWidget {
  const _TokenCard({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(color: color),
      ),
    );
  }
}
