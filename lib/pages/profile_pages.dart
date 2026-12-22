import 'package:flutter/material.dart';
import 'package:classwork3/models/student_model.dart';
import 'package:classwork3/widgets/card_widget.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final List<StudentModel> students = [
    StudentModel(fname: 'Aarav', lname: 'Sharma', city: 'Kathmandu'),
    StudentModel(fname: 'Priya', lname: 'Thapa', city: 'Pokhara'),
    StudentModel(fname: 'Rohan', lname: 'Adhikari', city: 'Lalitpur'),
    StudentModel(fname: 'Sita', lname: 'Gurung', city: 'Butwal'),
  ];

  void _deleteWithAlert(int index) {
    final s = students[index];
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text('Delete ${s.fname} ${s.lname}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => students.removeAt(index));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Deleted ${s.fname} ${s.lname}')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: students.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) => Cardwidget(
        student: students[index],
        onDelete: () => _deleteWithAlert(index),
      ),
    );
  }
}