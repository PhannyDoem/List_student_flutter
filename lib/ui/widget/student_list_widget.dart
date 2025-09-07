import 'package:flutter/material.dart';
import '../../models/student.dart';
import 'student_card_widget.dart';

class StudentListWidget extends StatelessWidget {
  final List<Student> students;
  final Function(Student) onUpdate;
  final Function(Student) onView;
  final Function(String) onDelete;

  const StudentListWidget({
    super.key,
    required this.students,
    required this.onUpdate,
    required this.onView,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (students.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school, size: 60, color: Colors.grey),
            const SizedBox(height: 16),
            const Text(
              'No students yet.\nTap + to add one!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(
        top: 8,
        bottom: 80,
      ), // ✅ Add bottom padding for FAB
      itemCount: students.length,
      itemBuilder: (context, index) {
        final student = students[index];
        return StudentCardWidget(
          student: student,
          onUpdate: onUpdate, // ✅ Pass directly — no wrapper needed
          onView: onView, // ✅
          onDelete: onDelete, // ✅
        );
      },
    );
  }
}
