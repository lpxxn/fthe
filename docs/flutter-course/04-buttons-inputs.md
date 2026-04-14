# 04 按钮与输入框美化

## 学习目标
- 统一按钮状态（主按钮、次按钮）
- 熟悉输入框装饰与错误提示

## 最小示例
~~~dart
Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    TextField(
      decoration: InputDecoration(
        labelText: '手机号',
        filled: true,
        fillColor: const Color(0xFFF5F5F7),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    ),
    const SizedBox(height: 16),
    ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: const Text('登录'),
    ),
  ],
)
~~~

## 练习
做一个统一风格的登录表单（输入框 + 主按钮 + 次按钮）。
