import 'package:course_demo/app.dart';
import 'package:course_demo/pages/theme_showcase_page.dart';
import 'package:course_demo/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('theme showcase toggles skins with distinct theme data', (tester) async {
    await tester.pumpWidget(const CourseApp());
    await tester.tap(find.text('主题系统与皮肤'));
    await tester.pumpAndSettle();

    expect(find.text('当前皮肤：浅色商务风'), findsOneWidget);
    expect(find.text('切换到深色科技风'), findsOneWidget);
    final lightContext = tester.element(find.byType(ThemeShowcasePage));
    final lightTheme = Theme.of(lightContext);
    expect(lightTheme.brightness, Brightness.light);
    expect(lightTheme.colorScheme.primary, AppColors.brand);
    await tester.tap(find.text('切换到深色科技风'));
    await tester.pumpAndSettle();
    expect(find.text('当前皮肤：深色科技风'), findsOneWidget);
    expect(find.text('切换到浅色商务风'), findsOneWidget);
    final darkContext = tester.element(find.byType(ThemeShowcasePage));
    final darkTheme = Theme.of(darkContext);
    expect(darkTheme.brightness, Brightness.dark);
    expect(darkTheme.colorScheme.primary, AppColors.warm);
    await tester.tap(find.text('切换到浅色商务风'));
    await tester.pumpAndSettle();
    expect(find.text('当前皮肤：浅色商务风'), findsOneWidget);
    expect(find.text('切换到深色科技风'), findsOneWidget);
  });
}
