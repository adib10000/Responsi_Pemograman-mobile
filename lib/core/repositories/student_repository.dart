import '../models/student.dart';
import '../database/database_helper.dart';

class StudentRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Student>> getAllStudents() async {
    return await _dbHelper.readAllStudents();
  }

  Future<Student> addStudent(Student student) async {
    return await _dbHelper.create(student);
  }

  Future<Student?> getStudentByNim(String nim) async {
    return await _dbHelper.readStudentByNim(nim);
  }

  Future<void> updateStudent(Student student) async {
    await _dbHelper.update(student);
  }

  Future<void> deleteStudent(int id) async {
    await _dbHelper.delete(id);
  }
}
