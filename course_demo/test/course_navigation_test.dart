import 'package:course_demo/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('course home navigates to foundations, components, themes, and resources',
      (tester) async {
    await tester.pumpWidget(const CourseApp());

    await tester.tap(find.text('阶段 0A · 样式基础元素'));
    await tester.pumpAndSettle();
    expect(find.text('基础美化阶段'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('常见控件美化'));
    await tester.pumpAndSettle();
    expect(find.text('常见控件美化'), findsOneWidget);
    expect(find.text('按钮美化'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('主题系统与皮肤'));
    await tester.pumpAndSettle();
    expect(find.textContaining('当前皮肤：'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('开源资源与灵感'));
    await tester.pumpAndSettle();
    expect(find.text('Flutter 官方文档'), findsOneWidget);
  });
}
