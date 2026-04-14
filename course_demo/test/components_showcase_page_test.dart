import 'package:course_demo/pages/components_showcase_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('components page shows styled buttons and inputs', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ComponentsShowcasePage()));

    expect(find.text('按钮美化'), findsOneWidget);
    expect(find.text('输入框美化'), findsOneWidget);
    expect(find.text('商务主按钮'), findsOneWidget);
    expect(find.byType(TextField), findsAtLeastNWidgets(2));
    expect(find.text('验证码格式不正确'), findsOneWidget);
  });
}
