import 'package:course_demo/pages/resources_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('resources page shows key reference sections', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ResourcesPage()));

    expect(find.text('开源资源与灵感'), findsOneWidget);
    expect(find.text('Flutter 官方文档'), findsOneWidget);
    expect(find.text('常用组件包'), findsOneWidget);
    expect(find.text('Dribbble'), findsOneWidget);
    expect(find.text('学习路径'), findsOneWidget);
    expect(find.text('• 先用官方文档打好 Widget、布局和主题基础。'), findsOneWidget);
    expect(find.text('• 再整理 3～5 个常用组件包，形成自己的项目脚手架清单。'), findsOneWidget);
    expect(find.text('• 最后从 Dribbble 等社区提炼风格关键词，把灵感转换成主题与组件规范。'), findsOneWidget);
  });
}
