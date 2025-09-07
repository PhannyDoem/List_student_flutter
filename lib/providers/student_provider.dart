import 'package:flutter/material.dart';
import 'package:list_student/mock/mock_student_repository.dart';
import 'package:list_student/models/student.dart';
import 'package:list_student/repository/student_repository.dart'; 

class StudentProvider extends ChangeNotifier {
  final StudentRepository _studentRepository = MockStudentRepository();
  List<Student> _students = [];
  bool _isLoading = false;
  String? _error;


  List<Student> get students => _students;
  bool get isLoading => _isLoading;
  String? get error => _error; // ❗ Fixed typo: "erorr" → "error"

  //  Fetch all students with error handling
  Future<void> fetchAllStudents() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _students = await _studentRepository.getAllStudents();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //  Get single student by ID
  Future<Student?> getStudentById(String id) async {
    //  Fixed typo: "getStudentByid" → "getStudentById"
    try {
      return await _studentRepository.getStudentById(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  //  Add student
  Future<void> addStudent(Student student) async {
    try {
      await _studentRepository.addStudent(student);
      await fetchAllStudents(); // Refresh list
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  //  Update student
  Future<void> updateStudent(Student student) async {
    try {
      await _studentRepository.updateStudent(student);
      await fetchAllStudents(); // Refresh list
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  //  Delete student
  Future<void> deleteStudent(String id) async {
    try {
      await _studentRepository.deleteStudent(id);
      await fetchAllStudents(); // Refresh list
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  //  Generate unique ID (improved version)
  String _generateId() {
    // ❗ Your version is unsafe — if you delete student #2, next ID is still 4, but #2 is missing.
    // Let's generate a random or UUID-based ID instead.
    return DateTime.now().millisecondsSinceEpoch.toString(); // Simple unique ID
    // OR use `uuid` package for better IDs (recommended)
  }

  // Create student helper (optional — you can also just use addStudent directly)
  Future<void> createStudent({
    required String name,
    required int age,
    required String gender,
    required String grade,
  }) async {
  
    // Removed "required id" — we generate it internally.
    final id = _generateId();
    final student = Student(
      id: id,
      name: name,
      age: age,
      gender: gender,
      grade: grade,
    );
    await addStudent(student);
  }
}
