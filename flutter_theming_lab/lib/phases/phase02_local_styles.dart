import 'package:flutter/material.dart';

import '../widgets/lesson_intro_card.dart';

/// Phase 02 — 局部样式（TextStyle、IconTheme、列表单元）。
///
/// 适合快速迭代；硬编码灰/主色在暗色下易出问题，阶段三起应迁到 [ColorScheme] / [TextTheme]。
///
/// 完整讲义：[docs/LEARNING.md#phase02](../../docs/LEARNING.md#phase02)。
class Phase02LocalStylesScreen extends StatelessWidget {
  const Phase02LocalStylesScreen({super.key});

  static const TextStyle _title = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: 1.2,
  );

  static const TextStyle _body = TextStyle(fontSize: 15, height: 1.45);

  static const TextStyle _caption = TextStyle(
    fontSize: 12,
    height: 1.3,
    color: Color(0xFF6B7280),
  );

  static const Color _kAccent = Color(0xFF0D9488);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('阶段二 · 局部样式')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          LessonIntroCard(
            anchor: 'phase02',
            points: const <String>[
              'TextStyle 的 height（行高）决定多行可读性。',
              'IconTheme 可局部覆盖图标色与尺寸。',
              '本页 _kAccent 与灰色 caption 为刻意保留的「局部常量」，便于对比阶段三。',
            ],
            exercise:
                '到阶段三把图标/箭头主色改为 colorScheme.primary，caption 改为 onSurfaceVariant。',
          ),
          const SizedBox(height: 20),
          const Text('标题样式', style: _title),
          const SizedBox(height: 8),
          const Text(
            '正文：行高 height 影响多行可读性；letterSpacing 微调标题密度。',
            style: _body,
          ),
          const SizedBox(height: 6),
          const Text('辅助说明（硬编码灰色 —暗色下可能刺眼）', style: _caption),
          const SizedBox(height: 24),
          IconTheme(
            data: const IconThemeData(color: _kAccent, size: 22),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                const Icon(Icons.tune),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Row + crossAxisAlignment.center 让图标与文字垂直居中。',
                    style: _body.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text('设置行（练习模板）', style: _title),
          const SizedBox(height: 12),
          _SettingsTile(
            icon: Icons.notifications_outlined,
            title: '通知',
            subtitle: '局部常量色',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.lock_outline,
            title: '隐私',
            subtitle: '下一阶段改为 colorScheme',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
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
    const Color accent = Phase02LocalStylesScreen._kAccent;
    return ListTile(
      leading: Icon(icon, color: accent),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right, color: accent),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
