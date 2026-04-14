# Flutter 主题实验室

**详细教案（目标 / API / 步骤 / 常见坑 / 练习）→ [docs/LEARNING.md](docs/LEARNING.md)**

本目录是「Flutter 控件美化与主题设计」的 **可运行示例** + **分阶段讲义**。入口代码：[lib/main.dart](lib/main.dart)。

## 环境

- 安装 [Flutter](https://docs.flutter.dev/get-started/install)（建议使用当前稳定版）。
- 阶段十 **网络图片** 需联网；**Google Fonts** 首次运行可能下载字体。

## 运行

```bash
cd flutter_theming_lab
flutter pub get
flutter run
```

首页列出阶段一至十，点按进入各专题。**建议学习顺序**：按阶段编号1 → 10。**阶段十（开源库）**建议在完成 **阶段三～五**（全局主题、组件主题、亮暗模式）之后再深入，否则容易只会调包、不会改 `ThemeData` 底层。

## 架构（主题如何进界面）

- [`lib/main.dart`](lib/main.dart)：`DynamicColorBuilder`（系统动态色；不支持或尚未返回时为 `null`）包裹 `MaterialApp`。
- [`lib/theme/app_themes.dart`](lib/theme/app_themes.dart)：`AppThemes.light(dynamicScheme)` / `dark` 合并 **FlexColorScheme**、**Google Fonts**、**组件子主题**、`ThemeExtension`（[`app_spacing.dart`](lib/theme/app_spacing.dart)）。
- [`lib/theme/theme_mode_notifier.dart`](lib/theme/theme_mode_notifier.dart)：`appThemeMode` 供阶段五等切换 `ThemeMode`。
- 子页面通过 `Theme.of(context).colorScheme` / `textTheme` / `context.appSpacing` 取样式。

```mermaid
flowchart TB
  subgraph root [Root]
    DC[DynamicColorBuilder]
    VM[ValueListenable ThemeMode]
    MA[MaterialApp]
  end
  DC --> MA  VM --> MA
  MA --> AT[AppThemes.light / dark]
  AT --> TD[ThemeData]
  TD --> CS[ColorScheme]
  TD --> TT[TextTheme]
  TD --> EXT[ThemeExtension AppSpacing]
  CS --> W[各阶段页面 Widgets]
  TT --> W
  EXT --> W
```

## 代码地图

| 阶段 | 文件 | 内容要点 |
|------|------|----------|
| 一 | [lib/phases/phase01_layout.dart](lib/phases/phase01_layout.dart) | `BoxDecoration`、裁剪、练习用扁平按钮 |
| 二 | [lib/phases/phase02_local_styles.dart](lib/phases/phase02_local_styles.dart) | 局部 `TextStyle`、`IconTheme`、设置行 |
| 三 | [lib/phases/phase03_global_theme.dart](lib/phases/phase03_global_theme.dart) | `ColorScheme` 语义色 |
| 四 | [lib/phases/phase04_component_themes.dart](lib/phases/phase04_component_themes.dart) | 按钮与 `TextField` 跟组件主题 |
| 五 | [lib/phases/phase05_dark_mode.dart](lib/phases/phase05_dark_mode.dart) | `themeMode`、反例与推荐对比 |
| 六 | [lib/phases/phase06_typography.dart](lib/phases/phase06_typography.dart) | `TextTheme` 阶梯 |
| 七 | [lib/theme/app_spacing.dart](lib/theme/app_spacing.dart)、[phase07_theme_extension.dart](lib/phases/phase07_theme_extension.dart) | `ThemeExtension` |
| 八 | [lib/phases/phase08_motion.dart](lib/phases/phase08_motion.dart) | 涟漪、`AnimatedScale`、`flutter_animate` |
| 九 | [lib/phases/phase09_responsive.dart](lib/phases/phase09_responsive.dart) | 断点、`NavigationBar` / `NavigationRail` |
| 十 | [lib/phases/phase10_packages.dart](lib/phases/phase10_packages.dart) | SVG、网络图、`gap`、Slidable、Badge、Dropdown2 |

屏上 **「本节导读」** 组件：[lib/widgets/lesson_intro_card.dart](lib/widgets/lesson_intro_card.dart)。

## 说明

- 教案与示例覆盖的对照表见 [docs/LEARNING.md — 示例覆盖 vs 仅文档说明](docs/LEARNING.md#coverage)。
