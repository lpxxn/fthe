# Flutter 主题与控件美化 — 详细教案

完整教程与仓库示例对应。运行示例：[README.md](../README.md)。**建议顺序**：阶段一 → 二 → … → 十；**阶段十**建议在完成 **阶段三～五**（全局主题、组件主题、亮暗模式）后再深入，否则容易只会调包、不会改底层主题。

官方参考：[Theming](https://docs.flutter.dev/cookbook/design/themes)、[Material 3](https://docs.flutter.dev/ui/design/material)、[ThemeData](https://api.flutter.dev/flutter/material/ThemeData-class.html)、[ColorScheme](https://api.flutter.dev/flutter/material/ColorScheme-class.html)、[ThemeExtension](https://api.flutter.dev/flutter/material/ThemeExtension-class.html)。

---

<a id="phase01"></a>

## Phase 01 — 布局与绘制顺序

### 目标

在改颜色之前，先理解 **约束、装饰绘制顺序、裁剪**，避免「圆角有了但点击/涟漪不对」「阴影被裁掉」等问题。

### 核心 API

- [`Container`](https://api.flutter.dev/flutter/widgets/Container-class.html)、[`BoxDecoration`](https://api.flutter.dev/flutter/painting/BoxDecoration-class.html)（`color`、`borderRadius`、`boxShadow`、`border`）
- [`Padding`](https://api.flutter.dev/flutter/widgets/Padding-class.html) / [`SizedBox`](https://api.flutter.dev/flutter/widgets/SizedBox-class.html) — 与 `Container` 分工：无装饰时优先专用控件
- [`ClipOval`](https://api.flutter.dev/flutter/widgets/ClipOval-class.html)、[`ClipRRect`](https://api.flutter.dev/flutter/widgets/ClipRRect-class.html)
- 需要 **Material 水波纹** 时：[`Material`](https://api.flutter.dev/flutter/material/Material-class.html) + [`InkWell`](https://api.flutter.dev/flutter/material/InkWell-class.html)，并注意 `clipBehavior`

### 代码在哪

- [`lib/phases/phase01_layout.dart`](../lib/phases/phase01_layout.dart)

### 跟着做

1. 运行 App，进入「阶段一」。
2. 阅读卡片示例：`decoration` 如何同时设置圆角与阴影。
3. 看头像示例：`ClipOval` 与占位色如何配合主题 `colorScheme`。
4. 打开 `phase01_layout.dart`，找到 `_FlatPracticeButton`：当前为「扁平」样式。

### 常见坑

- **只有 `Container` 没有 `Material`**：`GestureDetector` + `Container` **没有** Ink 涟漪；要涟漪请用 `Material` + `InkWell` 并处理好 `borderRadius` 与 `clipBehavior`。
- **`decoration` 与 `color` 互斥**：`Container` 同时设 `decoration` 与 `color` 会断言失败。
- **裁剪不改变命中区域**：`ClipOval` 只影响绘制，扩大点击需在外层用 `Material`/`InkWell` 或足够大的 `GestureDetector` 区域。
- **阴影被父级裁剪**：若父组件 `clipBehavior` 过严，阴影可能被切掉，需调整父级或使用 `PhysicalModel` 等。

### 练习与参考答案提示

- **练习**（与总计划一致）：把「扁平按钮」改成 **卡片式按钮**（圆角 + 轻微阴影），**只改装饰**，不改 `onTap` 逻辑。
- **提示**：给外层 `Container` 增加 `decoration: BoxDecoration(borderRadius: …, boxShadow: …)`；背景色用 `Theme.of(context).colorScheme.surfaceContainerHighest` 或 `primaryContainer`，避免硬编码。

---

<a id="phase02"></a>

## Phase 02 — 局部样式（TextStyle / IconTheme）

### 目标

学会 **就地** 用 `TextStyle`、`IconTheme`、小型列表单元拼界面；并意识到硬编码灰/色在暗色下的问题，为阶段三铺垫。

### 核心 API

- [`Text`](https://api.flutter.dev/flutter/widgets/Text-class.html)、[`TextStyle`](https://api.flutter.dev/flutter/painting/TextStyle-class.html)（`fontSize`、`fontWeight`、`letterSpacing`、`height`）
- [`Icon`](https://api.flutter.dev/flutter/widgets/Icon-class.html)、[`IconTheme`](https://api.flutter.dev/flutter/widgets/IconTheme-class.html)
- [`ListTile`](https://api.flutter.dev/flutter/material/ListTile-class.html)

### 代码在哪

- [`lib/phases/phase02_local_styles.dart`](../lib/phases/phase02_local_styles.dart)

### 跟着做

1. 看三种 `TextStyle`：标题 / 正文 / 辅助说明。
2. 看 `IconTheme` 包裹的 `Row`：`crossAxisAlignment: CrossAxisAlignment.center` 与图标对齐。
3. 对比 `_SettingsTile` 使用的 **常量** `_kAccent` 与阶段三的 `colorScheme.primary`。

### 常见坑

- **`height`（行高）**：多行正文过小会导致拥挤；一般正文 `1.3～1.5`视设计而定。
- **硬编码灰色**（如 `0xFF6B7280`）：暗色背景下可能过亮或过弱；阶段三改为 `onSurfaceVariant`。
- **全局散落 `TextStyle`**：后期维护困难；最终应上收到 `textTheme` 或 `ThemeExtension`。

### 练习与参考答案提示

- **练习**：完成「设置行」样式统一；然后在阶段三把 **图标/箭头颜色** 换成 `Theme.of(context).colorScheme.primary`。
- **提示**：删除或替换 `_kAccent`；`subtitle` 使用 `colorScheme.onSurfaceVariant`。

---

<a id="phase03"></a>

## Phase 03 — 全局主题与 ColorScheme

### 目标

理解 **`MaterialApp` → `ThemeData` → `ColorScheme` / `TextTheme`**，子树用 `Theme.of(context)` 取色，避免 `#RRGGBB` 散落。

### 核心 API

- [`MaterialApp`](https://api.flutter.dev/flutter/material/MaterialApp-class.html) 的 `theme`、`darkTheme`、`themeMode`
- [`Theme.of`](https://api.flutter.dev/flutter/material/Theme/of.html)、[`ColorScheme`](https://api.flutter.dev/flutter/material/ColorScheme-class.html)（`primary`、`onPrimary`、`surface`、`onSurface`、`error` 等）
- [`ColorScheme.fromSeed`](https://api.flutter.dev/flutter/material/ColorScheme/ColorScheme.fromSeed.html)（本仓库主入口另用 Flex +动态色，概念相同）

### 代码在哪

- [`lib/phases/phase03_global_theme.dart`](../lib/phases/phase03_global_theme.dart)
- 全局注入：[`lib/main.dart`](../lib/main.dart)、[`lib/theme/app_themes.dart`](../lib/theme/app_themes.dart)

### 跟着做

1. 在阶段三页看 `Wrap` 色块与 Chip：颜色均来自 `colorScheme`。
2. 打开 `main.dart`：主题由 `AppThemes.light/dark` 注入 `MaterialApp`。
3. 对比 `phase02` 与 `phase03` 的设置行实现差异。

### 常见坑

- **误用 `primary` 做大面积背景**：阅读长文背景应优先 `surface` / `surfaceContainer*`。
- **`onSurface` 与背景对比不足**：自定义组件时同时改背景与前景，勿只改一侧。
- **忽略 `Theme` 局部覆盖**：子树可用 [`Theme`](https://api.flutter.dev/flutter/material/Theme-class.html) 包裹做局部变体（本阶段未单独演示，可自行尝试）。

### 练习与参考答案提示

- **练习**：将阶段二所有硬编码主色改为 `colorScheme` / `textTheme`。
- **提示**：已在本文件对应示例 `phase03_global_theme.dart` 中给出 `_ThemedSettingsTile` 范式，可复制到个人项目。

**主题数据流（概念）**

```mermaid
flowchart LR
  MaterialApp["MaterialApp"]
  ThemeData["ThemeData"]
  ColorScheme["ColorScheme"]
  TextTheme["TextTheme"]
  Widgets["子树 Widget"]
  MaterialApp --> ThemeData
  ThemeData --> ColorScheme
  ThemeData --> TextTheme
  ThemeData --> Widgets
```

---

<a id="phase04"></a>

## Phase 04 — Material 3 组件主题

### 目标

用 **`FilledButtonTheme`、`OutlinedButtonTheme`、`TextButtonTheme`、`InputDecorationTheme`** 等统一高频控件，而不是每页复制 `styleFrom`。

### 核心 API

- [`FilledButtonThemeData`](https://api.flutter.dev/flutter/material/FilledButtonThemeData-class.html)、[`OutlinedButtonThemeData`](https://api.flutter.dev/flutter/material/OutlinedButtonThemeData-class.html)、[`TextButtonThemeData`](https://api.flutter.dev/flutter/material/TextButtonThemeData-class.html)
- [`InputDecorationTheme`](https://api.flutter.dev/flutter/material/InputDecorationTheme-class.html)
- 还可扩展（本示例未全部写入代码，避免噪音）：[`AppBarTheme`](https://api.flutter.dev/flutter/material/AppBarTheme-class.html)、[`CardTheme`](https://api.flutter.dev/flutter/material/CardTheme-class.html)、[`DialogTheme`](https://api.flutter.dev/flutter/material/DialogTheme-class.html)、[`NavigationBarTheme`](https://api.flutter.dev/flutter/material/NavigationBarThemeData-class.html)

### 代码在哪

- [`lib/phases/phase04_component_themes.dart`](../lib/phases/phase04_component_themes.dart)
- 全局合并位置：[`lib/theme/app_themes.dart`](../lib/theme/app_themes.dart) 内 `copyWith(filledButtonTheme: …, inputDecorationTheme: …)`

### 跟着做

1. 看阶段四页：多种按钮与表单控件是否 **无需单独传 shape**。
2. 打开 `app_themes.dart`，修改 `borderRadius`（如 `14` → `20`），热重载观察全局变化。

### 常见坑

- **只改 `ThemeData` 未改 `colorScheme`**：组件默认色仍跟语义色走；形状与密度靠 component theme。
- **`TextField` 与 `InputDecorationTheme` 冲突**：控件局部 `decoration` 会覆盖部分字段，调试时先去掉局部 decoration。
- **Elevated vs Filled**：M3 推荐主操作用 **Filled**；老教程常写 `ElevatedButton`，团队需统一规范。

### 练习与参考答案提示

- **练习**：表单页仅用主题统一 `TextField` 聚焦边框与圆角（本阶段示例已具备雏形；你可增加第二个字段并去掉任何局部 `OutlineInputBorder`）。
- **扩展提示**：在 `AppThemes.light` 的 `copyWith` 中追加 `cardTheme: CardThemeData(elevation: 0, shape: RoundedRectangleBorder(…))`，观察 `Card` 变化。

---

<a id="phase05"></a>

## Phase 05 — 暗色模式与对比度

### 目标

掌握 **`theme` + `darkTheme` + `themeMode`**，并在暗色下避免硬编码浅色文字；理解 **动态色为 null** 时 fallback（见 `AppThemes`）。

### 核心 API

- [`ThemeMode`](https://api.flutter.dev/flutter/material/ThemeMode.html)：`light` / `dark` / `system`
- `Brightness.dark` 下的 [`ColorScheme`](https://api.flutter.dev/flutter/material/ColorScheme-class.html) 表面色阶（`surface`、`surfaceContainerHighest` 等）

### 代码在哪

- [`lib/phases/phase05_dark_mode.dart`](../lib/phases/phase05_dark_mode.dart)
-全局开关：[`lib/theme/theme_mode_notifier.dart`](../lib/theme/theme_mode_notifier.dart)、[`lib/main.dart`](../lib/main.dart)

### 跟着做

1. 进入阶段五，切换 **浅色 / 深色 / 系统**。
2. 观察「反例」白底白字块：在浅色下可能「看不见」，说明硬编码组合的危害。
3. 对比「推荐」块：使用 `surfaceContainerHighest` + `onSurface`。

### 常见坑

- **只设 `theme` 不设 `darkTheme`**：`ThemeMode.dark` 时可能回退不理想；亮暗应成对设计。
- **暗色纯黑 + 纯灰字**：可读性差；用 `ColorScheme` / Flex 生成的 surface 阶梯更稳。
- **`themeMode` 与系统不同步**：用 `ThemeMode.system` 时，真机要开系统暗色才能看到自动切换。

### 练习与参考答案提示

- **练习**：自查项目中是否仍有 `Colors.white` 文字；改为 `onSurface` / `onPrimary` 等。
- **提示**：在 Android 上可开 Material You 动态色，对照 `main.dart` 中 `DynamicColorBuilder`行为。

---

<a id="phase06"></a>

## Phase 06 — 字体与排版（TextTheme）

### 目标

用 **M3 类型阶梯**（`display` / `headline` / `title` / `body` / `label`）统一排版；本工程用 **google_fonts** 映射到 `textTheme`。

### 核心 API

- [`TextTheme`](https://api.flutter.dev/flutter/material/TextTheme-class.html)
- [`google_fonts`](https://pub.dev/packages/google_fonts)（运行时获取字体，首次可能联网）
- **备选（文档练习，本仓库未单独放 assets 字体）**：在 `pubspec.yaml` 的 `flutter:` 下声明 [`fonts:`](https://docs.flutter.dev/cookbook/design/fonts)，再在 `ThemeData` 里 `textTheme: TextTheme(headlineMedium: TextStyle(fontFamily: 'YourFont', …))`

### 代码在哪

- [`lib/phases/phase06_typography.dart`](../lib/phases/phase06_typography.dart)
- 全局字体：[`lib/theme/app_themes.dart`](../lib/theme/app_themes.dart) 中 `GoogleFonts.sourceSans3TextTheme`

### 跟着做

1. 阅读阶段六页各段文字对应的 `tt.*` 样式。
2. 打开 `app_themes.dart`，将 `sourceSans3` 换成 `GoogleFonts.notoSansTextTheme(...)` 等，观察全局变化。

### 常见坑

- **混用手写 `fontSize` 与 `textTheme`**：长期会破坏阶梯；正文应固定用 `bodyLarge` / `bodyMedium`。
- **离线环境**：`google_fonts` 需缓存或改成本地 `fonts:` 资产。
- **未 `apply` bodyColor**：部分字体包生成 `TextTheme` 后需 `apply(bodyColor: scheme.onSurface)` 以跟暗色一致（本仓库已在 `app_themes.dart` 处理）。

### 练习与参考答案提示

- **练习**：做一篇文章阅读页，**禁止**手写 `fontSize`，只用 `textTheme`。
- **提示**：结构为 `headlineSmall` 标题 + `bodyLarge` 段落 + `bodySmall` 注释色 `onSurfaceVariant`。

---

<a id="phase07"></a>

## Phase 07 — ThemeExtension 与设计令牌

### 目标

当 **`success` / `warning`、页面边距、大圆角** 等不适合塞进 `ColorScheme` 时，用 [`ThemeExtension`](https://api.flutter.dev/flutter/material/ThemeExtension-class.html) 注册到 `ThemeData.extensions`，避免魔法数散落。

### 核心 API

- `ThemeExtension<T>` 的 `copyWith`、`lerp`
- `Theme.of(context).extension<AppSpacing>()` 或工程内 [`context.appSpacing`](../lib/theme/app_spacing.dart)

### 代码在哪

- [`lib/theme/app_spacing.dart`](../lib/theme/app_spacing.dart)
- [`lib/phases/phase07_theme_extension.dart`](../lib/phases/phase07_theme_extension.dart)

### 跟着做

1. 读 `AppSpacing` 字段与 `fromScheme`。
2. 在阶段七页看 `spacing.pagePadding`、`success` / `warning` 卡片。

### 常见坑

- **`extension` 为 null**：忘记挂到 `ThemeData.extensions` 或拼写类型不一致；可用 fallback（本仓库 `app_spacing.dart` 的 `AppSpacingX` 有兜底）。
- **`lerp` 实现不完整**：主题切换动画时可能闪烁；至少对 `Color`/`double` 做 `lerp`。
- **把一切都塞进 Extension**：仍应优先 `ColorScheme` 标准语义色，Extension 只放 **设计系统专有** 令牌。

### 练习与参考答案提示

- **练习**：把阶段二设置行的 **竖直间距 / 圆角** 改为读取 `context.appSpacing`（如在 `ListTile` 外包 `Padding` 使用 `pagePadding` 水平分量，或统一 `shape` 的 `BorderRadius.circular(radiusLg)`）。
- **提示**：在 `phase02` 复制 `_SettingsTile` 前，先思考哪些属于「令牌」、哪些属于「列表项业务」。

---

<a id="phase08"></a>

## Phase 08 — 动效与质感（选修）

### 目标

理解 **涟漪与 Material 层级**、简单 **隐式动画**；了解声明式 [`flutter_animate`](https://pub.dev/packages/flutter_animate) 的用法与节制。

### 核心 API

- [`InkWell`](https://api.flutter.dev/flutter/material/InkWell-class.html)、[`AnimatedScale`](https://api.flutter.dev/flutter/widgets/AnimatedScale-class.html)
- [`AnimatedContainer`](https://api.flutter.dev/flutter/widgets/AnimatedContainer-class.html) — **适合**颜色、圆角、padding 等「属性补间」；本阶段示例用 `AnimatedScale` 已达到「按下反馈」目标，与计划中的练习等价演示。
- [`BackdropFilter`](https://api.flutter.dev/flutter/widgets/BackdropFilter-class.html) —毛玻璃；**大面积慎用**（性能与可访问性「减少动态效果」需考虑）。

### 代码在哪

- [`lib/phases/phase08_motion.dart`](../lib/phases/phase08_motion.dart)

### 跟着做

1. 点击「涟漪」区域与「按下缩小」区域，观察差异。
2. 阅读 `flutter_animate` 链式：`fadeIn`、`slideY`。

### 常见坑

- **无 `Material` 无涟漪**：阶段八第一个示例已用 `Material` + `clipBehavior`。
- **动画堆叠过多**：列表项每条都跑复杂动画会掉帧；优先简单隐式动画。

### 练习与参考答案提示

- **练习**：列表项 **涟漪 + 轻微缩放**（示例已演示；可将逻辑迁移到你自己的 `ListView.builder` 项中）。
- **扩展**：尝试 `AnimatedContainer(duration: …, decoration: BoxDecoration(color: pressed ? … : …))` 做颜色过渡。

---

<a id="phase09"></a>

## Phase 09 — 响应式与可访问性（选修）

### 目标

用 [`LayoutBuilder`](https://api.flutter.dev/flutter/widgets/LayoutBuilder-class.html) 做 **断点**；窄屏 [`NavigationBar`](https://api.flutter.dev/flutter/material/NavigationBar-class.html)、宽屏 [`NavigationRail`](https://api.flutter.dev/flutter/material/NavigationRail-class.html)；关注 [`MediaQuery.textScaler`](https://api.flutter.dev/flutter/widgets/MediaQueryData/textScaler.html)。

### 代码在哪

- [`lib/phases/phase09_responsive.dart`](../lib/phases/phase09_responsive.dart)

### 跟着做

1. 旋转模拟器或调窗口宽度，跨越约 `600` 逻辑像素观察布局切换。
2. 看 `_PageBody` 中打印的 `textScaler`（系统字体缩放）。

### 常见坑

- **断点写死不做约束**：平板横屏还需 `maxWidth` + `ConstrainedBox` 限制阅读宽。
- **点击区域过小**：推荐约 **48dp** 最小触控目标；`IconButton` 默认已较大，自定义 `GestureDetector` 要注意。
- **仅按宽度判断**：折叠屏、桌面窗口还需结合 `Orientation` 与内容密度。

### 练习与参考答案提示

- **练习**：同一主题下分别在窄屏与「平板宽度」预览阶段九，确认导航可切换且文字无溢出。
- **提示**：把 `_railBreakpoint` 抽成 `AppSpacing` 或常量文件，便于设计统一。

---

<a id="phase10"></a>

## Phase 10 — 开源库与 Theme 对齐

### 10.1 怎么选库（简要准则）

- **维护**：pub.dev 最近版本时间、issue 活跃度、与当前 Flutter 稳定版兼容。
- **主题友好**：能否使用 `Theme.of(context).colorScheme` / `textTheme`，或提供与 `ThemeData` 合并的方式。
- **体量**：先引入 **一个** 包试用，再扩展。
- **授权**：企业图表/套件注意 License。

### 10.2 主题 / 动态色 / 字体（与本仓库对应）

- **flex_color_scheme**：[`lib/theme/app_themes.dart`](../lib/theme/app_themes.dart) 中 `FlexThemeData.light/dark`。
- **dynamic_color**：[`lib/main.dart`](../lib/main.dart) 中 `DynamicColorBuilder`；`lightDynamic` / `darkDynamic` 为 null 时使用 `AppThemes` 内 `base.colorScheme`。
- **google_fonts**：同上 `app_themes.dart`。

### 10.3 资源与绘制

- **flutter_svg**：矢量着色用 `ColorFilter.mode(cs.primary, BlendMode.srcIn)`。
- **cached_network_image**：列表图占位与 `ClipRRect`；阶段十示例使用外网占位图，需联网。

### 10.4 布局辅助

- **gap**：[`Gap`](https://pub.dev/packages/gap) 统一间距；可与 `ThemeExtension` 中间距令牌一致。
- **flutter_screenutil**（本仓库未引入）：常用但存在与 **系统字体缩放**、设计稿耦合等争议；官方思路是 `LayoutBuilder` + 断点（见阶段九）。

### 10.5 动效

- **flutter_animate**：链式声明动画；注意性能与「减少动态效果」系统设置（可后续结合 `MediaQuery.disableAnimations` 等深入）。

### 10.6 单组件库（套主题）

- **flutter_slidable**：动作背景色使用 `colorScheme.error` / `secondary` 等，勿写死 `#FF0000`。
- **badges**：`BadgeStyle.badgeColor` 绑定 `tertiary` 等。
- **dropdown_button2**：`ButtonStyleData.decoration` 使用 `outline`、`surface` 等。

### 10.7 大型 UI 套件

本仓库 **不绑定** 某全家桶套件；选型时请评估：主题能力、包体积、可定制性、授权。

### 10.8 练习与验收标准

1. 用 **flex_color_scheme + dynamic_color（可选）+ google_fonts** 跑通亮/暗（本仓库已满足，可 fork 后改 `FlexScheme` 实验）。
2. 自选 **一个** 单组件库，做列表项：**亮暗切换下无与 `colorScheme` 无关的硬编码主色**（可把色值限制为 `colorScheme.*` 或 `Theme.of(context).extension<AppSpacing>()`）。

### 代码在哪

- [`lib/phases/phase10_packages.dart`](../lib/phases/phase10_packages.dart)

---

<a id="coverage"></a>

## 示例覆盖 vs 仅文档说明

| 主题 | 运行代码中已有 | 仅在本文说明 / 可自行扩展 |
|------|----------------|---------------------------|
| 阶段六本地 `fonts:` 资产 | 使用 `google_fonts` | `pubspec.yaml` 声明字体路径的步骤 |
| 阶段四更多 component themes | `filled/outlined/text` + `inputDecoration` | `AppBarTheme`、`CardTheme`、`DialogTheme` 等片段 |
| 阶段八 | `AnimatedScale`、flutter_animate | `AnimatedContainer`、`BackdropFilter` 取舍 |
| 阶段十 dynamic_color | `main.dart` 已接 | 各 Android 版本差异可查阅 package 文档 |

---

## 推荐阅读

- [Theming cookbook](https://docs.flutter.dev/cookbook/design/themes)
- [Use themes](https://docs.flutter.dev/cookbook/design/themes)
- [Material 3 for Flutter](https://docs.flutter.dev/ui/design/material)
