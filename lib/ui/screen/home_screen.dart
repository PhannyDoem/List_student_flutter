import 'package:flutter/material.dart';
import 'package:list_student/models/student.dart';
import 'package:list_student/providers/student_provider.dart';
import 'package:list_student/ui/screen/add_student_screen.dart';
import 'package:list_student/ui/screen/update_student_screen.dart';
import 'package:list_student/ui/screen/view_student_screen.dart';
import 'package:list_student/ui/widget/student_list_widget.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadStudents();
  }

  Future<void> _loadStudents() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      await Provider.of<StudentProvider>(
        context,
        listen: false,
      ).fetchAllStudents();
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleDeleteStudent(String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Confirm Delete'),
            content: const Text(
              'Are you sure you want to delete this student?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
    );

    if (confirmed == true) {
      try {
        await Provider.of<StudentProvider>(
          context,
          listen: false,
        ).deleteStudent(id);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Student deleted successfully'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete student: ${e.toString()}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    }
  }

  void _navigateToAddStudent() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddStudentScreen()),
    ).then((_) {
      // Refresh the list when returning from AddStudentScreen
      _loadStudents();
    });
  }

  void _navigateToUpdateStudent(Student student) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UpdateStudentScreen(student: student),
      ),
    ).then((_) {
      // Refresh the list when returning from UpdateStudentScreen
      _loadStudents();
    });
  }

  void _navigateToViewStudent(Student student) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ViewStudentScreen(student: student),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading students...'),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 60, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Error: $_error',
            style: const TextStyle(color: Colors.red, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _loadStudents, child: const Text('Retry')),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.school, size: 60, color: Colors.grey),
          const SizedBox(height: 16),
          const Text(
            'No students found.\nTap + to add one!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _navigateToAddStudent,
            child: const Text('Add Student'),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentList(StudentProvider provider) {
    return RefreshIndicator(
      onRefresh: _loadStudents,
      child: StudentListWidget(
        students: provider.students,
        onUpdate: _navigateToUpdateStudent,
        onView: _navigateToViewStudent,
        onDelete: _handleDeleteStudent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Students'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _navigateToAddStudent,
            tooltip: 'Add Student',
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadStudents,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Consumer<StudentProvider>(
        builder: (context, provider, child) {
          if (_isLoading) {
            return _buildLoadingState();
          }

          if (_error != null) {
            return _buildErrorState();
          }

          if (provider.students.isEmpty) {
            return _buildEmptyState();
          }

          return _buildStudentList(provider);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddStudent,
        tooltip: 'Add Student',
        child: const Icon(Icons.add),
      ),
    );
  }
}
