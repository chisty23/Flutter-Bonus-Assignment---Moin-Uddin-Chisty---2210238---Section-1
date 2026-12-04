import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:flutter/material.dart';

class StudentCard extends StatelessWidget {
  final StudentModel student;

  const StudentCard({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final studentName = student.name.trim();

    return Card(
      elevation: 10,
      child: ListTile(
        title: Text(student.name),
        subtitle: Text(
          'ID: ${student.id}\nDepartment: ${student.department}\nCGPA: ${student.cgpa}',
        ),
        isThreeLine: true,
        leading: CircleAvatar(
          backgroundColor: Colors.pink,
          child: Text(
            studentName.isEmpty
                ? '?'
                : studentName.substring(0, 1).toUpperCase(),
            style: const TextStyle(fontSize: 20, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
