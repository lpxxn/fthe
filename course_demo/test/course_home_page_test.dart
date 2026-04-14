import 'package:course_demo/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('course home shows title and starter lessons', (tester) async {
    await tester.pumpWidget(const CourseApp());

    expect(find.text('Flutter 美化与主题课程'), findsOneWidget);
    expect(find.text('阶段 0A · 样式基础元素'), findsOneWidget);
    expect(find.text('阶段 5 · 完整 Demo 实战'), findsOneWidget);
  });
}
