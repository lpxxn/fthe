import 'package:flutter/material.dart';

class ResourcesPage extends StatelessWidget {
  const ResourcesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('开源资源与灵感')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ResourceSection(
            title: 'Flutter 官方文档',
            items: [
              '先读 docs.flutter.dev 的 layout、theming 和 cookbook，建立官方术语。',
              '遇到组件细节时，再跳到 API 文档核对属性和示例。',
            ],
          ),
          SizedBox(height: 16),
          _ResourceSection(
            title: '常用组件包',
            items: [
              'go_router：管理页面跳转与嵌套路由。',
              'cached_network_image：处理图片缓存与占位状态。',
              'flutter_staggered_grid_view：快速搭建瀑布流与复杂栅格。',
            ],
          ),
          SizedBox(height: 16),
          _ResourceSection(
            title: 'Dribbble',
            items: [
              '用关键词搜索 dashboard、finance、travel 等场景，积累界面节奏。',
              '收藏配色、卡片层级和按钮状态，再回到 Flutter 中拆成主题与组件。',
            ],
          ),
          SizedBox(height: 16),
          _ResourceSection(
            title: '学习路径',
            items: [
              '先用官方文档打好 Widget、布局和主题基础。',
              '再整理 3～5 个常用组件包，形成自己的项目脚手架清单。',
              '最后从 Dribbble 等社区提炼风格关键词，把灵感转换成主题与组件规范。',
            ],
          ),
        ],
      ),
    );
  }
}

class _ResourceSection extends StatelessWidget {
  const _ResourceSection({required this.title, required this.items});

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('• $item'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
