import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medi_slot_flutter/main.dart';

void main() {
  testWidgets('MediSlot app loads login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MediSlotApp());
    
    expect(find.text('MediSlot AI'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
