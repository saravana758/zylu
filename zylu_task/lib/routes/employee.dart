class Employee {
  final String name;
  final DateTime joiningDate;
  final bool isActive;

  Employee({
    required this.name,
    required this.joiningDate,
    required this.isActive,
  });

  bool get isLongTermActive {
    if (!isActive) return false;
    final now = DateTime.now();
    final fiveYearsAgo = DateTime(now.year - 5, now.month, now.day);
    return joiningDate.isBefore(fiveYearsAgo);
  }
}
