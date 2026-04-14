import 'package:flutter/material.dart';
import '../state/theme_controller.dart';

class ThemeShowcasePage extends StatelessWidget {
  const ThemeShowcasePage({super.key, required this.controller});

  final ThemeController controller;

  @override
  Widget build(BuildContext context) {
    final buttonLabel =
        controller.isDark ? '切换到浅色商务风' : '切换到深色科技风';
    return Scaffold(
      appBar: AppBar(title: const Text('主题系统与皮肤')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('当前皮肤：${controller.skinName}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: controller.toggleSkin,
              child: Text(buttonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
