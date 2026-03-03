import 'package:flutter_test/flutter_test.dart';
import 'package:zylu_task/models/employee_model.dart';

void main() {
  group('Employee Logic Tests', () {
    test('Employee active and > 5 years should be flagged', () {
      final now = DateTime.now();
      final employee = Employee(
        name: 'Test User',
        joiningDate: DateTime(now.year - 6, now.month, now.day),
        isActive: true,
      );
      expect(employee.isLongTermActive, isTrue);
    });

    test('Employee active but < 5 years should NOT be flagged', () {
      final now = DateTime.now();
      final employee = Employee(
        name: 'Test User',
        joiningDate: DateTime(now.year - 2, now.month, now.day),
        isActive: true,
      );
      expect(employee.isLongTermActive, isFalse);
    });

    test('Employee > 5 years but inactive should NOT be flagged', () {
      final now = DateTime.now();
      final employee = Employee(
        name: 'Test User',
        joiningDate: DateTime(now.year - 6, now.month, now.day),
        isActive: false,
      );
      expect(employee.isLongTermActive, isFalse);
    });

    test('Employee.fromJson parses full JSON correctly', () {
      final json = {
        "id": 5,
        "name": "Nirmal",
        "join_date": "2024-09-01",
        "is_active": true,
        "email": "nirmal@gmail.com",
        "phone": "2398289210",
        "designation": "Software Developer",
        "department": "IT",
        "created_at": "2026-03-03T10:53:52.000000Z",
        "updated_at": "2026-03-03T10:53:52.000000Z",
      };

      final employee = Employee.fromJson(json);

      expect(employee.id, 5);
      expect(employee.name, 'Nirmal');
      expect(employee.joiningDate, DateTime(2024, 9, 1));
      expect(employee.isActive, isTrue);
      expect(employee.email, 'nirmal@gmail.com');
      expect(employee.phone, '2398289210');
      expect(employee.designation, 'Software Developer');
      expect(employee.department, 'IT');
      expect(employee.createdAt, DateTime.parse('2026-03-03T10:53:52.000000Z'));
      expect(employee.updatedAt, DateTime.parse('2026-03-03T10:53:52.000000Z'));
    });
  });
}
