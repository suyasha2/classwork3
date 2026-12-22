import 'package:flutter/material.dart';
import 'package:classwork3/models/student_model.dart';

class Cardwidget extends StatelessWidget {
  const Cardwidget({
    super.key,
    required this.student,
    this.onDelete,
  });

  final StudentModel student;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      width: double.infinity,
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 3),
              content: Text(
                '${student.fname} ${student.lname} - ${student.city}',
              ),
            ),
          );
        },
        child: Card(
          color: Colors.amber.shade100, // dim/pastel yellow
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.amber.shade300),
          ),
          elevation: 2,
          child: Stack(
            children: [
              if (onDelete != null)
                Positioned(
                  top: 6,
                  right: 6,
                  child: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: onDelete,
                  ),
                ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'First name: ${student.fname}',
                      style: TextStyle(fontSize: 22, color: Colors.grey.shade800),
                    ),
                    Text(
                      'Last name: ${student.lname}',
                      style: TextStyle(fontSize: 22, color: Colors.grey.shade800),
                    ),
                    Text(
                      'City: ${student.city}',
                      style: TextStyle(fontSize: 22, color: Colors.grey.shade800),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}