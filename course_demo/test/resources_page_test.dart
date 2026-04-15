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
    expect(find.text('• 官方文档打基础'), findsOneWidget);
    expect(find.text('• 整理常用组件包清单'), findsOneWidget);
    expect(find.text('• 从社区灵感提炼为主题/组件规范'), findsOneWidget);
  });
}
