import 'package:flutter/material.dart';

import '../widgets/lesson_intro_card.dart';

/// Phase 01 — 布局与绘制顺序（约束、装饰、裁剪）。
///
/// 先理解「画在哪一层、是否裁剪、点击区域」，再系统改配色，避免圆角/阴影/涟漪行为不符合预期。
///
/// 完整讲义：[docs/LEARNING.md#phase01](../../docs/LEARNING.md#phase01)。
class Phase01LayoutScreen extends StatelessWidget {
  const Phase01LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('阶段一 · 布局与装饰')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          LessonIntroCard(
            anchor: 'phase01',
            points: const <String>[
              'BoxDecoration 同时管圆角、阴影、边框；与 Container.color 互斥。',
              '需要 Material 水波纹时用 Material + InkWell，并处理好 clip。',
              'ClipOval / ClipRRect 不改变命中区域，可在外层扩大可点范围。',
            ],
            exercise: '将 _FlatPracticeButton 改为圆角 + 轻微阴影的「卡片按钮」，只改装饰，不改 onTap。',
          ),
          const SizedBox(height: 20),
          Text('卡片：圆角 + 阴影', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              'Container.decoration 画在子组件后面；需要涟漪时请改用 Material + InkWell。',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 28),
          Text('头像：圆形裁剪', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              ClipOval(
                child: Container(
                  width: 56,
                  height: 56,
                  color: Theme.of(context).colorScheme.primaryContainer,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.person,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'ClipOval / ClipRRect 只影响绘制，不改变点击区域；可在外层包 Material 扩大命中。',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text('练习：卡片式「按钮」', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          _FlatPracticeButton(label: '点我（先观察扁平样式，再自行加圆角与阴影）', onTap: () {}),
        ],
      ),
    );
  }
}

class _FlatPracticeButton extends StatelessWidget {
  const _FlatPracticeButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.15),
        child: Text(label, style: Theme.of(context).textTheme.bodyLarge),
      ),
    );
  }
}
