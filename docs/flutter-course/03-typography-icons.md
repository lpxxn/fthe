# 03 文字与图标层级

## 学习目标
- 建立标题、副标题、辅助信息的视觉差异
- 使用图标强化信息结构

## 最小示例
~~~dart
Row(
  children: const [
    Icon(Icons.account_circle, size: 40, color: Color(0xFF6C5CE7)),
    SizedBox(width: 12),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('陈小满', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        SizedBox(height: 4),
        Text('产品设计师 · 上海', style: TextStyle(color: Colors.black54)),
      ],
    ),
  ],
)
~~~

## 练习
重构资料卡片的信息层级，让标题和辅助信息一眼可分。
