# 02 Container 与装饰

## 学习目标
- 掌握 BoxDecoration 的常用属性
- 能构建标签、Banner 或高亮卡片

## 最小示例
~~~dart
Container(
  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [Color(0xFF6C5CE7), Color(0xFF00CEC9)],
    ),
    borderRadius: BorderRadius.circular(24),
  ),
  child: const Text(
    '渐变 Banner',
    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
  ),
)
~~~

## 练习
做一个渐变 Banner，包含主标题与角标。
