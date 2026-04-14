# 01 样式基础元素

## 学习目标
- 理解颜色、间距、圆角、阴影、字体层级
- 能做出清晰的基础卡片外观

## 最小示例
~~~dart
Container(
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: const [
      BoxShadow(
        color: Color(0x14000000),
        blurRadius: 12,
        offset: Offset(0, 6),
      ),
    ],
  ),
  child: const Text('样式基础卡片'),
)
~~~

## 练习
制作 3 个不同风格的信息卡片：浅色、深色、强调色各一套。
