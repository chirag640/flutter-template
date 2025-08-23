import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_setup_template/core/utils/platform_utils.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('getTextScaleFactor clamps values', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));

    // Build a context
    final context = tester.element(find.byType(SizedBox));

    // Use MediaQuery to set text scale
    final mq = MediaQuery.of(context).copyWith(textScaleFactor: 2.0);
    final newContextWidget = MediaQuery(data: mq, child: const SizedBox());
    await tester.pumpWidget(MaterialApp(home: newContextWidget));

    final scale = PlatformUtils.getTextScaleFactor(tester.element(find.byType(SizedBox)));
    expect(scale <= 1.3, true);
    expect(scale >= 0.8, true);
  });
}
