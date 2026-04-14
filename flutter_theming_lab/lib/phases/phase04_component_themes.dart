import 'package:flutter/material.dart';

import '../widgets/lesson_intro_card.dart';

/// Phase 04 — Material 3 组件主题（按钮、输入框等）。
///
/// 形状与密度等在 [AppThemes] 通过 `copyWith` 挂载；避免每个页面重复 `styleFrom`。
///
/// 完整讲义：[docs/LEARNING.md#phase04](../../docs/LEARNING.md#phase04)。
class Phase04ComponentThemesScreen extends StatefulWidget {
  const Phase04ComponentThemesScreen({super.key});

  @override
  State<Phase04ComponentThemesScreen> createState() =>
      _Phase04ComponentThemesScreenState();
}

class _Phase04ComponentThemesScreenState
    extends State<Phase04ComponentThemesScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('阶段四 · 组件主题')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            LessonIntroCard(
              anchor: 'phase04',
              points: const <String>[
                'Filled / Outlined / Text 按钮的圆角与最小高度在 app_themes.dart 统一。',
                'TextField 的边框与 filled 背景由 InputDecorationTheme 控制。',
                '文档中还列出 AppBarTheme、CardTheme 等，可自行 copyWith 扩展。',
              ],
              exercise:
                  '在 AppThemes 增加 cardTheme 或 dialogTheme，观察 Card/AlertDialog 变化。',
            ),
            const SizedBox(height: 20),
            Text('按钮层级', style: tt.titleMedium),
            const SizedBox(height: 12),
            FilledButton(onPressed: () {}, child: const Text('主要操作 Filled')),
            const SizedBox(height: 8),
            OutlinedButton(onPressed: () {}, child: const Text('次要 Outlined')),
            const SizedBox(height: 8),
            TextButton(onPressed: () {}, child: const Text('文本 Text')),
            const SizedBox(height: 8),
            FilledButton.tonal(onPressed: () {}, child: const Text('Tonal')),
            const SizedBox(height: 24),
            Text('表单：聚焦态由 InputDecorationTheme 统一', style: tt.titleMedium),
            const SizedBox(height: 12),
            TextFormField(
              decoration: const InputDecoration(
                labelText: '邮箱',
                hintText: 'name@example.com',
              ),
              validator: (String? v) =>
                  (v == null || v.isEmpty) ? '请输入邮箱' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              obscureText: true,
              decoration: const InputDecoration(labelText: '密码'),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => _formKey.currentState?.validate(),
              child: const Text('校验表单'),
            ),
          ],
        ),
      ),
    );
  }
}
