import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sarthi/app.dart';
import 'package:sarthi/screens/common/foundation_screen.dart';

void main() {
  testWidgets('Sarthi foundation loads', (WidgetTester tester) async {
    await tester.pumpWidget(const SarthiApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(FoundationScreen), findsOneWidget);
    expect(find.text('SARTHI'), findsOneWidget);
    expect(find.text('Your Travel Guide'), findsOneWidget);
    expect(find.text('Application foundation'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsNothing);
  });
}
