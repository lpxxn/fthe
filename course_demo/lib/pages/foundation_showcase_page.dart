import 'package:flutter/material.dart';
import '../widgets/showcase_section.dart';

class FoundationShowcasePage extends StatelessWidget {
  const FoundationShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('基础美化阶段')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ShowcaseSection(
            title: '0A 样式基础元素',
            description: '颜色、间距、圆角、阴影和文字层级的最小组合。',
            exercise: '练习：做 3 个不同风格的信息卡片',
          ),
          ShowcaseSection(
            title: '0B Container 与装饰',
            description: '用 BoxDecoration 搭建卡片、标签和 Banner。',
            exercise: '练习：做一个渐变 Banner',
          ),
          ShowcaseSection(
            title: '0C 文字与图标层级',
            description: '建立标题、副标题和辅助信息的视觉差异。',
            exercise: '练习：重构资料卡片的信息层级',
          ),
          ShowcaseSection(
            title: '0D 按钮与输入框美化',
            description: '掌握按钮状态和输入框装饰的基础写法。',
            exercise: '练习：做统一风格的登录表单',
          ),
          ShowcaseSection(
            title: '0E 列表、卡片与布局组合',
            description: '用 Row、Column、Card 和 ListTile 组织页面模块。',
            exercise: '练习：做一个商品卡片列表',
          ),
        ],
      ),
    );
  }
}
