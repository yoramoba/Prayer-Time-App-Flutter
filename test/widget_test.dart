import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:prayer_time_app/main.dart';

void main() {
  testWidgets('Prayer app renders search controls', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PrayerTimeApp());

    expect(find.text('Prayer Time'), findsOneWidget);
    expect(find.text('City'), findsOneWidget);
    expect(find.text('Country'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);

    await tester.pump();
  });
}
