import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:prayer_time_app/app/app.dart';

void main() {
  testWidgets('Islamic lifestyle app renders core navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const IslamicLifestyleApp());

    expect(find.text('Islamic Lifestyle'), findsOneWidget);
    expect(find.text('City'), findsOneWidget);
    expect(find.text('Country'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
    expect(find.text('Quran'), findsWidgets);
    expect(find.text('Qibla'), findsWidgets);

    await tester.pump();
  });
}
