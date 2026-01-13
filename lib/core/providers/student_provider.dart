import 'package:flutter/material.dart';
import '../models/student.dart';
import '../repositories/student_repository.dart';

class StudentProvider with ChangeNotifier {
  final StudentRepository _repository = StudentRepository();
  List<Student> _students = [];
  bool _isLoading = false;

  List<Student> get students => _students;
  bool get isLoading => _isLoading;

  Future<void> loadStudents() async {
    _isLoading = true;
    notifyListeners();

    try {
      _students = await _repository.getAllStudents();
      debugPrint('Successfully loaded ${_students.length} students');
    } catch (e) {
      // Handle error
      debugPrint('Error loading students: $e');
      _students = []; // Ensure students list is initialized
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addStudent(Student student) async {
    try {
      await _repository.addStudent(student);
      await loadStudents(); // Reload the list
    } catch (e) {
      debugPrint('Error adding student: $e');
      rethrow;
    }
  }

  Future<Student?> getStudentByNim(String nim) async {
    try {
      return await _repository.getStudentByNim(nim);
    } catch (e) {
      debugPrint('Error getting student by NIM: $e');
      return null;
    }
  }

  Future<void> updateStudent(Student student) async {
    try {
      await _repository.updateStudent(student);
      await loadStudents(); // Reload the list
    } catch (e) {
      debugPrint('Error updating student: $e');
      rethrow;
    }
  }

  Future<void> deleteStudent(int id) async {
    try {
      await _repository.deleteStudent(id);
      await loadStudents(); // Reload the list
    } catch (e) {
      debugPrint('Error deleting student: $e');
      rethrow;
    }
  }
}
