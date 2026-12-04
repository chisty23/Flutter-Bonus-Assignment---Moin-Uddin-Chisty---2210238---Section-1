import 'dart:convert';

class StudentModel {
  final int id;
  final String name;
  final String department;
  final double cgpa;

  const StudentModel({
    required this.id,
    required this.name,
    required this.department,
    required this.cgpa,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'department': department, 'cgpa': cgpa};
  }

  factory StudentModel.fromMap(Map<String, dynamic> map) {
    final id = map['id'];
    final name = map['name'];
    final department = map['department'];
    final cgpa = map['cgpa'];

    if (id is! int ||
        name is! String ||
        department is! String ||
        cgpa is! num) {
      throw const FormatException(
        'Student data has invalid or missing fields.',
      );
    }

    return StudentModel(
      id: id,
      name: name,
      department: department,
      cgpa: cgpa.toDouble(),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory StudentModel.fromJson(String source) {
    final decoded = jsonDecode(source);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Student JSON must be an object.');
    }
    return StudentModel.fromMap(decoded);
  }

  @override
  String toString() {
    return 'ID: $id, name: $name, department: $department, CGPA: $cgpa';
  }
}
