import 'package:flutter/material.dart';
import '../../models/student.dart';

class StudentCardWidget extends StatelessWidget {
  final Student student;
  final Function(Student) onUpdate; // ✅ Pass student to callback
  final Function(Student) onView; // ✅
  final Function(String) onDelete; // ✅ Pass id for delete

  const StudentCardWidget({
    super.key,
    required this.student,
    required this.onUpdate,
    required this.onView,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        title: Text(
          student.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          '${student.age} years old • Grade: ${student.grade}',
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
        trailing: Wrap(
          // ✅ Prevents overflow
          spacing: 8, // ✅ Adds space between icons
          children: [
            IconButton(
              icon: const Icon(Icons.remove_red_eye, color: Colors.blue),
              onPressed: () => onView(student),
              tooltip: 'View Details', // ✅ Accessibility
              splashRadius: 20,
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.green),
              onPressed: () => onUpdate(student),
              tooltip: 'Edit Student',
              splashRadius: 20,
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => onDelete(student.id),
              tooltip: 'Delete Student',
              splashRadius: 20,
            ),
          ],
        ),
        onTap:
            () => onView(
              student,
            ), // Optional: keep or remove based on UX preference
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
