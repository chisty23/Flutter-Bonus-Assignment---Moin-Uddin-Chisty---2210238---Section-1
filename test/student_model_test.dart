import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const student = StudentModel(
    id: 1234567,
    name: 'Sample Student',
    department: 'CSE',
    cgpa: 3.75,
  );

  test('converts a student to and from a Firestore map', () {
    expect(StudentModel.fromMap(student.toMap()).toMap(), student.toMap());
  });

  test('converts a student to and from JSON', () {
    expect(StudentModel.fromJson(student.toJson()).toMap(), student.toMap());
  });

  test('rejects student data with missing or invalid fields', () {
    expect(
      () => StudentModel.fromMap({'id': 'not-an-id'}),
      throwsA(isA<FormatException>()),
    );
  });
}
