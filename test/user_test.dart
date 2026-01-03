import 'package:flutter_test/flutter_test.dart';
import 'package:medi_slot_flutter/models/user.dart';

void main() {
  group('User Model Tests', () {
    test('should create user from JSON', () {
      final json = {
        'id': '1',
        'name': 'John Doe',
        'email': 'john@example.com',
        'password': 'password123',
        'role': 'patient',
        'createdAt': '2024-01-01T00:00:00.000Z',
      };

      final user = User.fromJson(json);

      expect(user.id, '1');
      expect(user.name, 'John Doe');
      expect(user.email, 'john@example.com');
      expect(user.role, 'patient');
    });

    test('should convert user to JSON', () {
      final user = User(
        id: '1',
        name: 'Jane Doe',
        email: 'jane@example.com',
        password: 'password123',
        role: 'doctor',
        createdAt: DateTime(2024, 1, 1),
      );

      final json = user.toJson();

      expect(json['id'], '1');
      expect(json['name'], 'Jane Doe');
      expect(json['email'], 'jane@example.com');
      expect(json['role'], 'doctor');
    });
  });
}