import 'package:flutter/material.dart';

import 'phases/phase01_layout.dart';
import 'phases/phase02_local_styles.dart';
import 'phases/phase03_global_theme.dart';
import 'phases/phase04_component_themes.dart';
import 'phases/phase05_dark_mode.dart';
import 'phases/phase06_typography.dart';
import 'phases/phase07_theme_extension.dart';
import 'phases/phase08_motion.dart';
import 'phases/phase09_responsive.dart';
import 'phases/phase10_packages.dart';

class PhaseHub extends StatelessWidget {
  const PhaseHub({super.key});

  static const List<({String title, String subtitle, WidgetBuilder builder})>
  phases = <({String title, String subtitle, WidgetBuilder builder})>[
    (title: '阶段一 · 布局与装饰', subtitle: 'BoxDecoration、圆角、阴影、裁剪', builder: _b1),
    (title: '阶段二 · 局部样式', subtitle: 'TextStyle、设置行、图标对齐', builder: _b2),
    (title: '阶段三 · 全局主题', subtitle: 'Theme.of、ColorScheme 语义色', builder: _b3),
    (title: '阶段四 · 组件主题', subtitle: '按钮与输入框统一皮肤', builder: _b4),
    (title: '阶段五 · 亮/暗与对比', subtitle: 'themeMode、验收硬编码颜色', builder: _b5),
    (title: '阶段六 · 字体与排版', subtitle: 'TextTheme 阶梯、Google Fonts', builder: _b6),
    (
      title: '阶段七 · ThemeExtension',
      subtitle: '设计令牌 success / warning / 间距',
      builder: _b7,
    ),
    (
      title: '阶段八 · 动效与质感',
      subtitle: 'InkWell、隐式动画、flutter_animate',
      builder: _b8,
    ),
    (title: '阶段九 · 响应式', subtitle: '断点、NavigationBar / Rail', builder: _b9),
    (
      title: '阶段十 · 开源库整合',
      subtitle: 'SVG、网络图、Gap、Slidable、Badge、Dropdown2',
      builder: _b10,
    ),
  ];

  static Widget _b1(BuildContext _) => const Phase01LayoutScreen();
  static Widget _b2(BuildContext _) => const Phase02LocalStylesScreen();
  static Widget _b3(BuildContext _) => const Phase03GlobalThemeScreen();
  static Widget _b4(BuildContext _) => const Phase04ComponentThemesScreen();
  static Widget _b5(BuildContext _) => const Phase05DarkModeScreen();
  static Widget _b6(BuildContext _) => const Phase06TypographyScreen();
  static Widget _b7(BuildContext _) => const Phase07ThemeExtensionScreen();
  static Widget _b8(BuildContext _) => const Phase08MotionScreen();
  static Widget _b9(BuildContext _) => const Phase09ResponsiveScreen();
  static Widget _b10(BuildContext _) => const Phase10PackagesScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter 控件美化与主题设计')),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: phases.length,
        separatorBuilder: (BuildContext context, int index) =>
            const Divider(height: 1),
        itemBuilder: (BuildContext context, int i) {
          final p = phases[i];
          return ListTile(
            title: Text(p.title),
            subtitle: Text(p.subtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute<void>(builder: p.builder));
            },
          );
        },
      ),
    );
  }
}
