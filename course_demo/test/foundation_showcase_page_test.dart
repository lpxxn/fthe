import 'package:course_demo/pages/foundation_showcase_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('foundation page renders all five intro stages', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FoundationShowcasePage()));

    expect(find.text('0A 样式基础元素'), findsOneWidget);
    expect(find.text('0E 列表、卡片与布局组合'), findsOneWidget);
    expect(find.text('练习：做 3 个不同风格的信息卡片'), findsOneWidget);
  });
}
