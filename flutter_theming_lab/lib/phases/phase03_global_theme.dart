import 'package:flutter/material.dart';

import '../widgets/lesson_intro_card.dart';

/// Phase 03 — 全局主题入门（Theme.of、语义化 [ColorScheme]）。
///
/// 皮肤核心：在 [MaterialApp] 注入 [ThemeData]，子树统一用 `Theme.of(context)` 取色与排版。
///
/// 完整讲义：[docs/LEARNING.md#phase03](../../docs/LEARNING.md#phase03)。
class Phase03GlobalThemeScreen extends StatelessWidget {
  const Phase03GlobalThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('阶段三 · 全局主题')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          LessonIntroCard(
            anchor: 'phase03',
            points: const <String>[
              '优先用 primary/onPrimary、surface/onSurface、error 等语义色，少写十六进制。',
              '本仓库主题在 main.dart → AppThemes；动态色为空时回退 Flex 生成的 scheme。',
              '对照阶段二：同样「设置行」，此处颜色全部来自 Theme。',
            ],
            exercise: '在自己的页面找一处硬编码颜色，改为 colorScheme 对应语义字段。',
          ),
          const SizedBox(height: 20),
          Text('语义色', style: tt.titleLarge),
          const SizedBox(height: 8),
          Text(
            'primary / onPrimary · surface / onSurface · error',
            style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              _Swatch(label: 'primary', color: cs.primary),
              _Swatch(label: 'secondary', color: cs.secondary),
              _Swatch(label: 'tertiary', color: cs.tertiary),
              _Swatch(label: 'error', color: cs.error),
            ],
          ),
          const SizedBox(height: 28),
          Text('对照阶段二：设置行（已用主题色）', style: tt.titleMedium),
          const SizedBox(height: 12),
          _ThemedSettingsTile(
            icon: Icons.notifications_outlined,
            title: '通知',
            subtitle: '图标与箭头使用 colorScheme.primary',
            onTap: () {},
          ),
          _ThemedSettingsTile(
            icon: Icons.lock_outline,
            title: '隐私',
            subtitle: '副标题使用 onSurfaceVariant',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: CircleAvatar(
        backgroundColor: color,
        child: const SizedBox.shrink(),
      ),
      label: Text(label),
      side: BorderSide(color: color.withValues(alpha: 0.4)),
      labelStyle: TextStyle(color: Theme.of(context).colorScheme.onSurface),
    );
  }
}

class _ThemedSettingsTile extends StatelessWidget {
  const _ThemedSettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(icon, color: cs.primary),
      title: Text(title, style: TextStyle(color: cs.onSurface)),
      subtitle: Text(subtitle, style: TextStyle(color: cs.onSurfaceVariant)),
      trailing: Icon(Icons.chevron_right, color: cs.primary),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
