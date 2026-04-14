import 'package:flutter/material.dart';
import 'pages/course_home_page.dart';

class CourseApp extends StatelessWidget {
  const CourseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const CourseHomePage(),
    );
  }
}
