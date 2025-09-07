import 'package:list_student/models/student.dart';
import 'package:list_student/repository/student_repository.dart';


class MockStudentRepository implements StudentRepository {
  // In-memory storage
  final List<Student> _students = [
    Student(id: '1', name: 'Alice', age: 20, gender: 'Female', grade: 'A'),
    Student(id: '2', name: 'Bob', age: 21, gender: 'Male', grade: 'B'),
    Student(id: '3', name: 'Charlie', age: 19, gender: 'Male', grade: 'A'),
  ];

  @override
  Future<List<Student>> getAllStudents() async {
    // Return a COPY of the list to prevent external mutation
    return List.unmodifiable(_students);
  }

  @override
  Future<Student?> getStudentById(String id) async {
    // Use orElse — clean, safe, no exception
    return _students.where((student) => student.id == id).isNotEmpty
        ? _students.firstWhere((student) => student.id == id)
        : null;
  }

  @override
  Future<void> addStudent(Student student) async {
    _students.add(student);
  }

  @override
  Future<void> updateStudent(Student student) async {
    final index = _students.indexWhere((s) => s.id == student.id);
    if (index != -1) {
      _students[index] = student;
    }
    // Optional: else throw or log — student not found
  }

  @override
  Future<void> deleteStudent(String id) async {
    _students.removeWhere((student) => student.id == id);
  }
}
