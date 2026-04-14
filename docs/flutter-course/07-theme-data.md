# 07 ThemeData 与颜色体系

## 学习目标
- 理解 ThemeData 与 ColorScheme 的作用
- 使用种子色生成统一色彩
- 让控件继承主题颜色与形态

## 要点速览
- ThemeData
- ColorScheme.fromSeed
- Theme.of(context)

## 最小示例
~~~dart
ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3B5BDB)),
  useMaterial3: true,
)

ElevatedButton(
  onPressed: () {},
  child: const Text('主题按钮'),
)
~~~

## 练习
为你的信息卡片补充主色与强调色，并观察整体氛围变化。
