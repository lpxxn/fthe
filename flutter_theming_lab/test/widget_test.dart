import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_theming_lab/main.dart';

void main() {
  testWidgets('Phase hub loads', (WidgetTester tester) async {
    await tester.pumpWidget(const ThemingLabApp());
    await tester.pumpAndSettle();
    expect(find.text('Flutter 控件美化与主题设计'), findsOneWidget);
  });
}
