import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../widgets/lesson_card.dart';

class CourseHomePage extends StatelessWidget {
  const CourseHomePage({super.key});

  static const lessons = <Lesson>[
    Lesson(
      title: '阶段 0A · 样式基础元素',
      route: '/foundations',
      description: '先掌握颜色、间距、圆角、阴影和文字层级。',
    ),
    Lesson(
      title: '常见控件美化',
      route: '/components',
      description: '集中练按钮、输入框、卡片和导航元素。',
    ),
    Lesson(
      title: '主题系统与皮肤',
      route: '/themes',
      description: '学习 ThemeData、ColorScheme 和多皮肤切换。',
    ),
    Lesson(
      title: '开源资源与灵感',
      route: '/resources',
      description: '整理组件包、设计灵感和学习路径。',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter 美化与主题课程')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: lessons.map((lesson) => LessonCard(lesson: lesson)).toList(),
      ),
    );
  }
}
