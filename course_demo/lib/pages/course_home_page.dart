import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../widgets/lesson_card.dart';

class CourseHomePage extends StatelessWidget {
  const CourseHomePage({super.key});

  static const lessons = <Lesson>[
    Lesson(
      title: '阶段 0A · 样式基础元素',
      description: '掌握颜色、间距、圆角和基础组件装饰。',
      route: '/foundations',
    ),
    Lesson(
      title: '常见控件美化',
      description: '打磨按钮、输入框与列表类组件的视觉体验。',
      route: '/components',
    ),
    Lesson(
      title: '主题系统与皮肤',
      description: '建立主题体系，并在多套皮肤之间切换。',
      route: '/themes',
    ),
    Lesson(
      title: '开源资源与灵感',
      description: '整理组件包、设计灵感和学习路径。',
      route: '/resources',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter 美化与主题课程')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) => LessonCard(lesson: lessons[index]),
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemCount: lessons.length,
      ),
    );
  }
}
