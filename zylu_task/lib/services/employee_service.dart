import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:zylu_task/config/config.dart';
import '../config/api_endpoint.dart';
import '../models/employee_model.dart';

class EmployeeService {

  // GET Employee List
  static Future<List<Employee>> getEmployees() async {
    final response = await http.get(
      Uri.parse(AppConfig.baseUrl + ApiEndpoint.employeeList),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List list = data['data'];

      return list.map((e) => Employee.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load employees");
    }
  }

  // POST Create Employee
  static Future<void> createEmployee(Employee employee) async {
    final response = await http.post(
      Uri.parse(AppConfig.baseUrl + ApiEndpoint.employeeStore),
      headers: {
        "Content-Type": "application/json",
      },
      body: json.encode(employee.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception("Failed to create employee");
    }
  }
}