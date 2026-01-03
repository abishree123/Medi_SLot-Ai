import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medi_slot_flutter/main.dart';

void main() {
  group('MediSlot App Integration Tests', () {
    testWidgets('complete patient flow', (WidgetTester tester) async {
      await tester.pumpWidget(const MediSlotApp());
      await tester.pumpAndSettle();

      // Verify login screen loads
      expect(find.text('MediSlot Login'), findsOneWidget);

      // Navigate to patient dashboard
      await tester.tap(find.text('Login as Patient'));
      await tester.pumpAndSettle();

      // Verify patient dashboard loads
      expect(find.text('Patient Dashboard'), findsOneWidget);
    });

    testWidgets('complete doctor flow', (WidgetTester tester) async {
      await tester.pumpWidget(const MediSlotApp());
      await tester.pumpAndSettle();

      // Navigate to doctor dashboard
      await tester.tap(find.text('Login as Doctor'));
      await tester.pumpAndSettle();

      // Verify doctor dashboard loads
      expect(find.text('Doctor Dashboard'), findsOneWidget);
    });
  });
}