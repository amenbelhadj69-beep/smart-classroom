import 'package:classsensor/screens/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('dashboard shows the room data', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: DashboardScreen(roomData: {
        'temperature': 22.5,
        'humidity': 40.0,
        'people_count': 12,
        'room_state': 'Comfortable',
      }),
    ));
    expect(find.text('Température: 22.5 °C'), findsOneWidget);
    expect(find.text('Personnes: 12'), findsOneWidget);
  });
}
