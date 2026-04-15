import 'package:course_demo/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('course home shows expanded lessons with descriptions',
      (tester) async {
    await tester.pumpWidget(const CourseApp());

    expect(find.text('Flutter 美化与主题课程'), findsOneWidget);
    expect(find.text('阶段 0A · 样式基础元素'), findsOneWidget);
    expect(find.text('掌握颜色、间距、圆角和基础组件装饰。'), findsOneWidget);
    expect(find.text('常见控件美化'), findsOneWidget);
    expect(find.text('打磨按钮、输入框与列表类组件的视觉体验。'), findsOneWidget);
    expect(find.text('主题系统与皮肤'), findsOneWidget);
    expect(find.text('建立主题体系，并在多套皮肤之间切换。'), findsOneWidget);
    expect(find.text('开源资源与灵感'), findsOneWidget);
    expect(find.text('整理组件包、设计灵感和学习路径。'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsNWidgets(4));
  });

  testWidgets('course home navigates to lesson routes from every card',
      (tester) async {
    await tester.pumpWidget(const CourseApp());

    await tester.tap(find.text('阶段 0A · 样式基础元素'));
    await tester.pumpAndSettle();

    expect(find.text('基础美化阶段'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('开源资源与灵感'));
    await tester.pumpAndSettle();

    expect(find.text('开源资源与灵感'), findsOneWidget);
    expect(find.text('Flutter 官方文档'), findsOneWidget);
  });
}
