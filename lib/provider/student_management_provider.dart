import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:flutter/material.dart';

class StudentManagementProvider with ChangeNotifier {
  final CollectionReference<Map<String, dynamic>> _studentsCollection =
      FirebaseFirestore.instance.collection('students');

  Stream<List<StudentModel>> getStudentsStream() {
    return _studentsCollection
        .orderBy('id')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((document) => StudentModel.fromMap(document.data()))
              .toList(growable: false),
        );
  }

  Future<void> addStudent({required StudentModel student}) async {
    final studentDocument = _studentsCollection.doc(student.id.toString());

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      final existingStudent = await transaction.get(studentDocument);
      if (existingStudent.exists) {
        throw StudentAlreadyExistsException(student.id);
      }
      transaction.set(studentDocument, student.toMap());
    });
  }

  Future<void> updateStudent({required StudentModel student}) {
    return _studentsCollection
        .doc(student.id.toString())
        .update(student.toMap());
  }
}

class StudentAlreadyExistsException implements Exception {
  final int studentId;

  const StudentAlreadyExistsException(this.studentId);

  @override
  String toString() => 'A student with ID $studentId already exists.';
}
