class Employee {
  final int id;
  final String name;
  final int salary;
  final int age;

  const Employee({
    required this.id,
    required this.name,
    required this.salary,
    required this.age,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id:
          int.tryParse(json['id'].toString()) ??
          0, // Parse id from string, default to 0 if invalid
      name: json['employee_name'] as String,
      salary:
          int.tryParse(json['employee_salary'].toString()) ??
          0, // Parse salary from string, default to 0 if invalid
      age:
          int.tryParse(json['employee_age'].toString()) ??
          0, // Parse age from string, default to 0 if invalid
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employee_name': name,
      'employee_salary': salary,
      'employee_age': age,
    };
  }
}
