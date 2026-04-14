import 'package:course_demo/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('theme showcase toggles between light and dark labels', (tester) async {
    await tester.pumpWidget(const CourseApp());
    await tester.tap(find.text('主题系统与皮肤'));
    await tester.pumpAndSettle();

    expect(find.text('当前皮肤：浅色商务风'), findsOneWidget);
    expect(find.text('切换到深色科技风'), findsOneWidget);
    await tester.tap(find.text('切换到深色科技风'));
    await tester.pumpAndSettle();
    expect(find.text('当前皮肤：深色科技风'), findsOneWidget);
    expect(find.text('切换到浅色商务风'), findsOneWidget);
    await tester.tap(find.text('切换到浅色商务风'));
    await tester.pumpAndSettle();
    expect(find.text('当前皮肤：浅色商务风'), findsOneWidget);
    expect(find.text('切换到深色科技风'), findsOneWidget);
  });
}
