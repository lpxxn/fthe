import 'package:flutter/material.dart';
import 'pages/components_showcase_page.dart';
import 'pages/course_home_page.dart';
import 'pages/foundation_showcase_page.dart';

class CourseApp extends StatelessWidget {
  const CourseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (_) => const CourseHomePage(),
        '/foundations': (_) => const FoundationShowcasePage(),
        '/components': (_) => const ComponentsShowcasePage(),
      },
      initialRoute: '/',
    );
  }
}
