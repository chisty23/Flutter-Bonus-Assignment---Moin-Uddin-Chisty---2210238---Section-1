import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:aut_cse464_class_project/provider/student_management_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddStudentsPage extends StatefulWidget {
  const AddStudentsPage({super.key});

  @override
  State<AddStudentsPage> createState() => _AddStudentsPageState();
}

class _AddStudentsPageState extends State<AddStudentsPage> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  final TextEditingController cgpaController = TextEditingController();
  final TextEditingController disController = TextEditingController();
  bool _isSaving = false;

  @override
  void dispose() {
    nameController.dispose();
    idController.dispose();
    cgpaController.dispose();
    disController.dispose();
    super.dispose();
  }

  Future<void> _saveStudent() async {
    if (_isSaving || !formKey.currentState!.validate()) {
      return;
    }

    final student = StudentModel(
      id: int.parse(idController.text.trim()),
      name: nameController.text.trim(),
      department: disController.text.trim(),
      cgpa: double.parse(cgpaController.text.trim()),
    );

    setState(() => _isSaving = true);
    try {
      await context.read<StudentManagementProvider>().addStudent(
        student: student,
      );
      if (!mounted) {
        return;
      }

      nameController.clear();
      idController.clear();
      cgpaController.clear();
      disController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Student saved to Firebase.')),
      );
      Navigator.of(context).pop();
    } on StudentAlreadyExistsException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.toString())));
      }
    } on FirebaseException catch (error) {
      if (mounted) {
        final message = error.message ?? error.code;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save student: $message')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Student'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            foregroundColor: Colors.white,
            backgroundColor: Colors.pink,
          ),
          onPressed: _isSaving ? null : _saveStudent,
          child:
              _isSaving
                  ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                  : const Text('Save Student'),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: nameController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    label: const Text('Student Name'),
                    prefixIcon: const Icon(Icons.person, color: Colors.pink),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  validator: (value) {
                    final name = value?.trim() ?? '';
                    if (name.isEmpty) {
                      return 'Name is required';
                    }
                    if (name.length < 5) {
                      return 'Name must be at least 5 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: idController,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    label: const Text('Student ID'),
                    prefixIcon: const Icon(Icons.person, color: Colors.pink),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  validator: (value) {
                    if (!RegExp(r'^\d{7}$').hasMatch(value?.trim() ?? '')) {
                      return 'Enter a valid 7-digit ID';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: cgpaController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    label: const Text('Student CGPA'),
                    prefixIcon: const Icon(Icons.numbers, color: Colors.pink),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  validator: (value) {
                    final cgpa = double.tryParse(value?.trim() ?? '');
                    if (cgpa == null || !cgpa.isFinite) {
                      return 'Enter a valid CGPA';
                    }
                    if (cgpa < 0 || cgpa > 4) {
                      return 'CGPA must be between 0 and 4';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: disController,
                  keyboardType: TextInputType.multiline,
                  maxLines: 5,
                  decoration: InputDecoration(
                    label: const Text('Student Department'),
                    prefixIcon: const Icon(Icons.school, color: Colors.pink),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Department is required';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
