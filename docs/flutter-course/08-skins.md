# 08 多皮肤设计与主题切换

## 学习目标
- 区分“换主色”和完整皮肤设计的边界
- 能为每套皮肤规划颜色、排版、形态等关键要素
- 使用控制器维护皮肤清单并完成切换

## 要点速览
- 皮肤 = 颜色 + 字体 + 形状 + 背景层级 + 组件状态
- ThemeData / ColorScheme.fromSeed / 组件主题（CardTheme、AppBarTheme 等）
- ThemeMode + ChangeNotifier 负责切换与状态同步

## 皮肤设计 ≠ 简单换色
只改主色是“换色”，它只影响色彩体系；真正的皮肤需要表达场景与情绪，并统一组件的形态与层级。例如：
- **排版**：标题粗细、字间距、标题层级
- **形态**：卡片圆角、按钮高度、阴影强度
- **层级**：背景/卡片/浮层的对比关系
- **强调**：主按钮、危险态、提示态的表达方式

当你把这些维度一起设计，用户才能感知到“商务风”“科技风”“生活风”的明显差别。

## 示例：三套皮肤配置与切换
下面示例展示如何定义皮肤清单，并用控制器在三套风格间切换。

~~~dart
class AppSkin {
  const AppSkin({
    required this.name,
    required this.light,
    required this.dark,
  });

  final String name;
  final ThemeData light;
  final ThemeData dark;
}

ThemeData buildSkin(Color seed, {required Brightness brightness}) {
  return ThemeData(
    brightness: brightness,
    colorScheme: ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    ),
    textTheme: const TextTheme(
      titleMedium: TextStyle(fontWeight: FontWeight.w600),
    ),
    cardTheme: const CardTheme(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(18)),
      ),
    ),
    useMaterial3: true,
  );
}

final skins = <AppSkin>[
  AppSkin(
    name: '浅色商务风',
    light: buildSkin(const Color(0xFF3B5BDB), brightness: Brightness.light),
    dark: buildSkin(const Color(0xFF3B5BDB), brightness: Brightness.dark),
  ),
  AppSkin(
    name: '深色科技风',
    light: buildSkin(const Color(0xFF6C5CE7), brightness: Brightness.dark),
    dark: buildSkin(const Color(0xFF6C5CE7), brightness: Brightness.dark),
  ),
  AppSkin(
    name: '暖色生活风',
    light: buildSkin(const Color(0xFFE07A5F), brightness: Brightness.light)
        .copyWith(scaffoldBackgroundColor: const Color(0xFFFFF7F2)),
    dark: buildSkin(const Color(0xFFE07A5F), brightness: Brightness.dark),
  ),
];

class SkinController extends ChangeNotifier {
  int index = 0;
  ThemeMode mode = ThemeMode.light;

  AppSkin get current => skins[index];

  void nextSkin() {
    index = (index + 1) % skins.length;
    notifyListeners();
  }

  void toggleBrightness() {
    mode = mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

MaterialApp(
  theme: controller.current.light,
  darkTheme: controller.current.dark,
  themeMode: controller.themeMode,
)
~~~

如果某套皮肤固定深色，可以让 `light` 和 `dark` 指向同一份深色主题，仍然保持切换逻辑一致。

## 练习
- 在你的项目中新增“暖色生活风”，除了主色，还调整卡片圆角和背景色。
- 将皮肤切换从二选一改为“循环切换三套皮肤”。
- 在展示页中放入按钮、卡片、输入框各一个，观察不同皮肤的统一性。
