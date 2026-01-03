import 'package:flutter_test/flutter_test.dart';
import 'package:medi_slot_flutter/models/appointment.dart';

void main() {
  group('Appointment Model Tests', () {
    test('should create appointment from JSON', () {
      final json = {
        'id': '1',
        'patientId': 'p1',
        'patientName': 'John Doe',
        'symptoms': 'Fever, headache',
        'department': 'General Medicine',
        'priority': 'High',
        'date': '2024-01-15T00:00:00.000Z',
        'time': '10:00 AM',
        'token': 'T001',
        'status': 'Scheduled',
        'createdAt': '2024-01-01T00:00:00.000Z',
      };

      final appointment = Appointment.fromJson(json);

      expect(appointment.id, '1');
      expect(appointment.patientName, 'John Doe');
      expect(appointment.symptoms, 'Fever, headache');
      expect(appointment.department, 'General Medicine');
      expect(appointment.priority, 'High');
      expect(appointment.status, 'Scheduled');
    });

    test('should convert appointment to JSON', () {
      final appointment = Appointment(
        id: '2',
        patientId: 'p2',
        patientName: 'Jane Smith',
        symptoms: 'Back pain',
        department: 'Orthopedics',
        priority: 'Medium',
        date: DateTime(2024, 1, 20),
        time: '2:00 PM',
        token: 'T002',
        status: 'Confirmed',
        createdAt: DateTime(2024, 1, 1),
      );

      final json = appointment.toJson();

      expect(json['id'], '2');
      expect(json['patientName'], 'Jane Smith');
      expect(json['symptoms'], 'Back pain');
      expect(json['department'], 'Orthopedics');
      expect(json['priority'], 'Medium');
      expect(json['status'], 'Confirmed');
    });
  });
}