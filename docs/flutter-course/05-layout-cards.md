# 05 列表、卡片与布局组合

## 学习目标
- 熟悉 Row/Column 与 Card 的组合
- 用 ListView 组织商品或内容列表

## 最小示例
~~~dart
Card(
  margin: const EdgeInsets.only(bottom: 16),
  child: ListTile(
    leading: const Icon(Icons.shopping_bag),
    title: const Text('轻量双肩包'),
    subtitle: const Text('防水材质 · 适合通勤'),
    trailing: const Text('¥199'),
  ),
)
~~~

## 练习
做一个商品卡片列表：包含图片占位、标题、描述与价格。
