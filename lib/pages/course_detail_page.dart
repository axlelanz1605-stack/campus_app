
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../course.dart';

class CourseDetailPage extends StatelessWidget {
  final String id;

  const CourseDetailPage({
    super.key,
    required this.id,
  });

  Future<void> _enroll(BuildContext context, Course course) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Enrollment'),
          content: Text(
            'Do you want to enroll in ${course.code} - ${course.name}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );

    if (result == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Enrolled in ${course.code}.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Course? course;

    for (final item in courses) {
      if (item.id == id) {
        course = item;
        break;
      }
    }

    if (course == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Course Details'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 60,
              ),
              const SizedBox(height: 16),
              const Text(
                'Course not found',
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  context.go('/');
                },
                child: const Text('Back to Courses'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.school,
              size: 65,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            Text(
              course.name,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              course.code,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.blue,
              ),
            ),

            const Divider(height: 32),

            Text(
              course.description,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            Text('Instructor: ${course.instructor}'),

            const SizedBox(height: 12),

            Text('Units: ${course.units}'),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _enroll(context, course!);
                },
                child: const Text('Enroll'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}