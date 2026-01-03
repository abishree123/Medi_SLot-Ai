import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medi_slot_flutter/screens/login_screen.dart';

void main() {
  group('Login Screen Tests', () {
    testWidgets('should display login buttons', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: LoginScreen()),
      );

      expect(find.text('MediSlot Login'), findsOneWidget);
      expect(find.text('Login as Patient'), findsOneWidget);
      expect(find.text('Login as Doctor'), findsOneWidget);
      expect(find.text('Sign Up'), findsOneWidget);
    });

    testWidgets('should navigate when patient login pressed', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: LoginScreen()),
      );

      await tester.tap(find.text('Login as Patient'));
      await tester.pumpAndSettle();

      expect(find.text('Patient Dashboard'), findsOneWidget);
    });

    testWidgets('should navigate when doctor login pressed', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: LoginScreen()),
      );

      await tester.tap(find.text('Login as Doctor'));
      await tester.pumpAndSettle();

      expect(find.text('Doctor Dashboard'), findsOneWidget);
    });
  });
}