import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../widgets/lesson_intro_card.dart';

/// Phase 08 — 动效与质感（InkWell、隐式动画、flutter_animate）。
///
/// 讲义还介绍 AnimatedContainer、BackdropFilter 取舍；本页用 AnimatedScale 作按压反馈等价演示。
///
/// 完整讲义：[docs/LEARNING.md#phase08](../../docs/LEARNING.md#phase08)。
class Phase08MotionScreen extends StatefulWidget {
  const Phase08MotionScreen({super.key});

  @override
  State<Phase08MotionScreen> createState() => _Phase08MotionScreenState();
}

class _Phase08MotionScreenState extends State<Phase08MotionScreen> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('阶段八 · 动效')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          LessonIntroCard(
            anchor: 'phase08',
            points: const <String>[
              '涟漪需要 Material，且常用 clipBehavior 与圆角一致。',
              '隐式动画（AnimatedScale 等）适合简单反馈；复杂用显式 Controller。',
              'flutter_animate 链式书写方便，列表内要控制数量避免掉帧。',
            ],
            exercise: '把列表项包一层 Material+InkWell，并加轻微 scale 反馈（可参考本页第二块）。',
          ),
          const SizedBox(height: 20),
          Text(
            'Material + InkWell 涟漪',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Material(
            color: cs.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {},
              child: const SizedBox(
                height: 56,
                child: Center(child: Text('点我看涟漪（需 clip + Material）')),
              ),
            ),
          ),
          const SizedBox(height: 28),
          Text(
            '隐式动画：AnimatedScale',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            child: AnimatedScale(
              scale: _pressed ? 0.97 : 1,
              duration: const Duration(milliseconds: 120),
              curve: Curves.easeOut,
              child: Material(
                color: cs.primaryContainer,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(12),
                  child: const SizedBox(
                    height: 56,
                    child: Center(child: Text('按下略微缩小')),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'flutter_animate 链式',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Text('这段文字依次淡入 + 轻微下滑', style: Theme.of(context).textTheme.bodyLarge)
              .animate()
              .fadeIn(duration: 400.ms)
              .slideY(begin: 0.06, curve: Curves.easeOutCubic),
        ],
      ),
    );
  }
}
