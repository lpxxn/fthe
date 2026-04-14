import 'package:flutter/material.dart';
import '../widgets/styled_button_examples.dart';
import '../widgets/styled_input_examples.dart';

class ComponentsShowcasePage extends StatelessWidget {
  const ComponentsShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('常见控件美化')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('按钮美化'),
          SizedBox(height: 12),
          StyledButtonExamples(),
          SizedBox(height: 24),
          Text('输入框美化'),
          SizedBox(height: 12),
          StyledInputExamples(),
        ],
      ),
    );
  }
}
