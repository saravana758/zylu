class Employee {
  final int? id;
  final String name;
  final DateTime joiningDate;
  final bool isActive;
  final String? email;
  final String? phone;
  final String? designation;
  final String? department;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Employee({
    this.id,
    required this.name,
    required this.joiningDate,
    required this.isActive,
    this.email,
    this.phone,
    this.designation,
    this.department,
    this.createdAt,
    this.updatedAt,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      name: json['name'],
      joiningDate: DateTime.parse(json['join_date']),
      isActive: json['is_active'] ?? true,
      email: json['email'],
      phone: json['phone'],
      designation: json['designation'],
      department: json['department'],
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "join_date": joiningDate.toIso8601String(),
      "is_active": isActive,
    };
  }

  bool get isLongTermActive {
    if (!isActive) return false;
    final now = DateTime.now();
    final fiveYearsAgo = DateTime(now.year - 5, now.month, now.day);
    return joiningDate.isBefore(fiveYearsAgo);
  }
}
