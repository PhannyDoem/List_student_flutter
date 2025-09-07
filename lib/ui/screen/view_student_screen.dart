import 'package:flutter/material.dart';
import 'package:list_student/ui/screen/update_student_screen.dart';
import '../../models/student.dart';

class ViewStudentScreen extends StatelessWidget {
  final Student student;
  const ViewStudentScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(student.name), // ✅ Show student name in AppBar
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UpdateStudentScreen(student: student),
                ),
              );
            },
            tooltip: 'Edit Student',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow(' ID', student.id),
                const Divider(height: 32, thickness: 1),
                _buildDetailRow(' Name', student.name),
                _buildDetailRow(' Age', '${student.age} years old'),
                _buildDetailRow(' Gender', student.gender),
                _buildDetailRow(' Grade', student.grade),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.blueGrey,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}
