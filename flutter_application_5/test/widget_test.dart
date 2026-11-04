import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_5/main.dart';

void main() {
  testWidgets('Home screen shows welcome texts', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Welcome to the Home Screen!'), findsOneWidget);
    expect(find.text('This is a simple Flutter application.'), findsOneWidget);
  });

  testWidgets('Named route /screen2 opens Second and Go back returns',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.ensureVisible(find.text('Go to Second'));
    await tester.tap(find.text('Go to Second'));
    await tester.pumpAndSettle();

    expect(find.text('Second'), findsOneWidget);

    await tester.tap(find.text('Go back'));
    await tester.pumpAndSettle();

    expect(find.text('Go to Second'), findsOneWidget);
  });

  testWidgets('Third screen shows the buttons and Go Back returns',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.ensureVisible(find.text('Go to Third'));
    await tester.tap(find.text('Go to Third'));
    await tester.pumpAndSettle();

    expect(find.text('Buttons en Flutter'), findsOneWidget);
    expect(find.byType(TextButton), findsOneWidget);
    expect(find.text('Botón de Texto'), findsOneWidget);

    await tester.tap(find.text('Go Back'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to the Home Screen!'), findsOneWidget);
  });
}
