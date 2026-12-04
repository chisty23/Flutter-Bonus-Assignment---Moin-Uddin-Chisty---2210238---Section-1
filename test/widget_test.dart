import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:aut_cse464_class_project/screens/add_students_page.dart';
import 'package:aut_cse464_class_project/widgets/student_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('add student form validates required fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AddStudentsPage()));

    await tester.tap(find.text('Save Student'));
    await tester.pumpAndSettle();

    expect(find.text('Name is required'), findsOneWidget);
    expect(find.text('Enter a valid 7-digit ID'), findsOneWidget);
    expect(find.text('Enter a valid CGPA'), findsOneWidget);
    expect(find.text('Department is required'), findsOneWidget);
  });

  testWidgets('student card displays all student fields', (
    WidgetTester tester,
  ) async {
    const student = StudentModel(
      id: 1234567,
      name: 'Sample Student',
      department: 'CSE',
      cgpa: 3.75,
    );

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: StudentCard(student: student))),
    );

    expect(find.text('Sample Student'), findsOneWidget);
    expect(
      find.text('ID: 1234567\nDepartment: CSE\nCGPA: 3.75'),
      findsOneWidget,
    );
  });
}
