// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_test_app/app/config/environment_config.dart';
import 'package:weather_test_app/main.dart';

void main() {
  testWidgets('Weather app starts', (WidgetTester tester) async {
    await tester.pumpWidget(
      WeatherApp(environmentConfig: EnvironmentConfig.fromDefines()),
    );

    expect(find.text('Weather'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });
}
