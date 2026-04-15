import 'package:flutter/material.dart';
import '../models/lesson.dart';

class LessonCard extends StatelessWidget {
  const LessonCard({super.key, required this.lesson});

  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(lesson.title),
        subtitle: Text(lesson.description),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(context, lesson.route),
      ),
    );
  }
}
