import 'package:course_demo/pages/resources_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('resources page shows key reference sections', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ResourcesPage()));
    final scrollableFinder = find.byType(Scrollable);

    expect(find.text('开源资源与灵感'), findsOneWidget);
    expect(find.text('Flutter 官方文档'), findsOneWidget);

    expect(find.text('• Flutter 官方文档适合做“主线学习材料”。建议把它分成三层来读：'), findsOneWidget);
    expect(
      find.text(
        '• 1. **入门与布局**：先看 Widget、Layout、Navigation 相关章节，建立页面结构和常用组件认知。',
      ),
      findsOneWidget,
    );
    expect(
      find.text(
        '• 2. **主题与样式**：结合 ThemeData、ColorScheme、Material 3 文档，理解样式系统如何统一到全局。',
      ),
      findsOneWidget,
    );
    expect(
      find.text(
        '• 3. **Cookbook 与 API**：当你知道自己要做什么时，再从 Cookbook 找做法，从 API 文档确认参数细节。',
      ),
      findsOneWidget,
    );
    expect(find.text('• 这样的顺序可以减少“看了很多文章但不知道从哪下手”的情况。'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('常用组件包'), 200, scrollable: scrollableFinder);
    expect(find.text('常用组件包'), findsOneWidget);
    expect(find.text('• 给自己准备一份“小而稳”的组件包名单，比收藏大量链接更有价值。下面这几个方向最常见：'), findsOneWidget);
    expect(find.text('• **路由导航**：`go_router` 适合声明式路由和嵌套路由管理。'), findsOneWidget);
    expect(find.text('• **图片加载**：`cached_network_image` 能补上占位、缓存和失败态。'), findsOneWidget);
    expect(find.text('• **复杂布局**：`flutter_staggered_grid_view` 适合瀑布流、拼贴卡片等展示页。'), findsOneWidget);
    expect(find.text('• **状态管理**：根据项目规模选择 `provider`、`riverpod` 或其他方案，但要先统一团队习惯。'), findsOneWidget);
    expect(
      find.text('• 挑选组件包时，至少检查三件事：最近是否仍在更新、README 是否完整、Issue 区是否有人维护。'),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(find.text('Dribbble'), 200, scrollable: scrollableFinder);
    expect(find.text('Dribbble'), findsOneWidget);
    expect(
      find.text('• Dribbble 适合用来找“视觉方向”，尤其是你准备做商务风、科技风、生活风等主题时。推荐的用法是：'),
      findsOneWidget,
    );
    expect(find.text('• 用业务词搜索：如 `finance dashboard`、`travel app`、`profile card`'), findsOneWidget);
    expect(find.text('• 观察共性：记录常见配色、留白、圆角、阴影和信息分组方式'), findsOneWidget);
    expect(find.text('• 拆成实现任务：把截图拆成卡片、按钮、标签、导航栏等可落地的 Flutter 组件'), findsOneWidget);
    expect(find.text('• 灵感站的价值在于帮助你建立审美词汇表，而不是机械复刻一张图。'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('建议学习路径'), 200, scrollable: scrollableFinder);
    expect(find.text('建议学习路径'), findsOneWidget);
    expect(find.text('• 先用官方文档打好 Widget、布局和主题基础。'), findsOneWidget);
    expect(find.text('• 再整理 3～5 个常用组件包，形成自己的项目脚手架清单。'), findsOneWidget);
    expect(find.text('• 最后从 Dribbble 等社区提炼风格关键词，把灵感转换成主题与组件规范。'), findsOneWidget);
  });
}
