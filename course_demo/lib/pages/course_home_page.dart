import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../widgets/lesson_card.dart';

class CourseHomePage extends StatelessWidget {
  const CourseHomePage({super.key});

  static const lessons = <Lesson>[
    Lesson(title: '阶段 0A · 样式基础元素', route: '/foundations'),
    Lesson(title: '主题系统与皮肤', route: '/themes'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter 美化与主题课程')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: lessons
            .map((lesson) => LessonCard(
                  lesson: lesson,
                  onTap: lesson.route == '/themes'
                      ? () => Navigator.of(context).pushNamed(lesson.route)
                      : null,
                ))
            .toList(),
      ),
    );
  }
}
