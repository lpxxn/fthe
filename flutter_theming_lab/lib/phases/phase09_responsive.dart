import 'package:flutter/material.dart';

import '../widgets/lesson_intro_card.dart';

/// Phase 09 — 响应式断点与可访问性相关基础（LayoutBuilder、textScaler）。
///
/// 窄屏 [NavigationBar]，宽屏 [NavigationRail]；断点仅为示例，可按设计调整。
///
/// 完整讲义：[docs/LEARNING.md#phase09](../../docs/LEARNING.md#phase09)。
class Phase09ResponsiveScreen extends StatefulWidget {
  const Phase09ResponsiveScreen({super.key});

  @override
  State<Phase09ResponsiveScreen> createState() =>
      _Phase09ResponsiveScreenState();
}

class _Phase09ResponsiveScreenState extends State<Phase09ResponsiveScreen> {
  int _index = 0;

  static const double _railBreakpoint = 600;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints c) {
        final bool wide = c.maxWidth >= _railBreakpoint;
        final Widget body = _PageBody(index: _index);

        if (wide) {
          return Scaffold(
            appBar: AppBar(title: const Text('阶段九 · 响应式')),
            body: Row(
              children: <Widget>[
                NavigationRail(
                  selectedIndex: _index,
                  onDestinationSelected: (int i) => setState(() => _index = i),
                  labelType: NavigationRailLabelType.all,
                  destinations: const <NavigationRailDestination>[
                    NavigationRailDestination(
                      icon: Icon(Icons.palette_outlined),
                      selectedIcon: Icon(Icons.palette),
                      label: Text('主题'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.widgets_outlined),
                      selectedIcon: Icon(Icons.widgets),
                      label: Text('组件'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.info_outline),
                      selectedIcon: Icon(Icons.info),
                      label: Text('关于'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text('阶段九 · 响应式')),
          body: body,
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (int i) => setState(() => _index = i),
            destinations: const <NavigationDestination>[
              NavigationDestination(
                icon: Icon(Icons.palette_outlined),
                selectedIcon: Icon(Icons.palette),
                label: '主题',
              ),
              NavigationDestination(
                icon: Icon(Icons.widgets_outlined),
                selectedIcon: Icon(Icons.widgets),
                label: '组件',
              ),
              NavigationDestination(
                icon: Icon(Icons.info_outline),
                selectedIcon: Icon(Icons.info),
                label: '关于',
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PageBody extends StatelessWidget {
  const _PageBody({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;
    final String title = switch (index) {
      0 => '主题与配色',
      1 => '组件皮肤',
      _ => '关于本页',
    };
    final MediaQueryData mq = MediaQuery.of(context);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            LessonIntroCard(
              anchor: 'phase09',
              points: const <String>[
                'LayoutBuilder 根据 maxWidth 切换布局；可与 Orientation 联用。',
                '关注 MediaQuery.textScaler，系统大字模式下避免溢出。',
                '触控目标建议约 48dp；自定义手势区域勿过小。',
              ],
              exercise: '调整窗口宽度跨越 600，确认导航形态切换且无溢出。',
            ),
            const SizedBox(height: 20),
            Text(title, style: tt.headlineSmall),
            const SizedBox(height: 12),
            Text(
              'maxWidth = ${mq.size.width.toStringAsFixed(0)} · '
              'textScaler = ${mq.textScaler.scale(1).toStringAsFixed(2)}',
              style: tt.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            Text('可点击区域建议至少约 48dp；系统字体放大时检查换行与溢出。', style: tt.bodyLarge),
          ],
        ),
      ),
    );
  }
}
