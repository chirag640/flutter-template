import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setup_template/screens/adaptive_widgets_demo.dart';

void main() {
  testWidgets('AdaptiveWidgetsDemo builds', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AdaptiveWidgetsDemo()));
    await tester.pumpAndSettle();

    expect(find.text('Adaptive Widgets Demo'), findsOneWidget);
  });
}
