import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aaro/main.dart';

void main() {
  testWidgets('Home shows then Periods opens tracker', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Tips of the day'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText().contains('Priya'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Periods'));
    await tester.pumpAndSettle();

    expect(find.text('March 2026'), findsOneWidget);
    expect(find.text('Cycle Analysis'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Tips of the day'), findsOneWidget);

    await tester.tap(find.text('Chat AI'));
    await tester.pumpAndSettle();
    expect(find.text('Sakhi'), findsOneWidget);
    expect(find.text('Frequently Asked'), findsOneWidget);
    expect(find.text('Ask me anything...'), findsOneWidget);

    await tester.tap(find.text('Community'));
    await tester.pumpAndSettle();
    expect(find.text('Safe & anonymous • Share freely'), findsOneWidget);
    expect(find.text('All posts are anonymous. Your identity is always protected.'),
        findsOneWidget);
  });
}
