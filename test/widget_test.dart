import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_setup_template/features/home/presentation/pages/main_screen.dart';

void main() {
  testWidgets('MainScreen displays welcome title', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: MainScreen()));

    // Allow one frame
    await tester.pump();

    expect(find.text('Welcome Back!'), findsOneWidget);
  });
}
