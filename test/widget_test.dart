import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';

void main() {
  testWidgets('Пошук групи та ім\'я', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final textFinder = find.text('IPZ-31: Mykola\'s last Flutter App');

    expect(textFinder, findsOneWidget);
  });

  testWidgets('Пошук миші', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final fabFinder = find.byType(FloatingActionButton);
    expect(fabFinder, findsOneWidget);

    final iconFinder = find.descendant(
        of: fabFinder, matching: find.byIcon(Icons.mouse));
    expect(iconFinder, findsOneWidget);

  });

  testWidgets('перевірки правильнрсті Y', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final fabFinder = find.byType(FloatingActionButton);
    expect(find.text('0'), findsOneWidget);

    await tester.tap(fabFinder);
    await tester.pump();
    expect(find.text('0'), findsOneWidget);

    await tester.tap(fabFinder);
    await tester.pump();
    expect(find.text('-1'), findsOneWidget);
  });
}
