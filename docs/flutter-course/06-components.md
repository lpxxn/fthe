# 06 常见控件美化专题

## 学习目标
- 复习按钮与输入框的常用美化方式
- 能区分聚焦态、错误态等状态样式
- 通过组件组合快速搭建展示区域

## 要点速览
### 按钮专题
- `ElevatedButton.styleFrom`
- `ButtonStyle`
- 圆角、内边距、状态反馈

### 输入框专题
- `InputDecoration`
- `prefixIcon` / `suffixIcon`
- 焦点态、错误态、禁用态

## 最小示例
~~~dart
Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    TextField(
      decoration: InputDecoration(
        labelText: '邮箱',
        prefixIcon: const Icon(Icons.mail_outline),
        filled: true,
        fillColor: const Color(0xFFF6F7FB),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
        ),
      ),
    ),
    const SizedBox(height: 12),
    TextField(
      decoration: InputDecoration(
        labelText: '验证码',
        errorText: '验证码格式不正确',
        prefixIcon: const Icon(Icons.lock_outline),
      ),
    ),
    const SizedBox(height: 16),
    ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: const Text('提交'),
    ),
  ],
)
~~~

## 练习
补充一个“注册表单”片段：包含两个输入框、错误提示与一个主按钮。
