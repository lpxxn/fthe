import 'package:flutter/material.dart';
import 'pages/components_showcase_page.dart';
import 'pages/course_home_page.dart';
import 'pages/foundation_showcase_page.dart';
import 'pages/resources_page.dart';
import 'pages/theme_showcase_page.dart';
import 'state/theme_controller.dart';
import 'theme/app_themes.dart';

class CourseApp extends StatefulWidget {
  const CourseApp({super.key});

  @override
  State<CourseApp> createState() => _CourseAppState();
}

class _CourseAppState extends State<CourseApp> {
  final controller = ThemeController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return MaterialApp(
          theme: AppThemes.businessLight(),
          darkTheme: AppThemes.techDark(),
          themeMode: controller.themeMode,
          routes: {
            '/': (_) => const CourseHomePage(),
            '/foundations': (_) => const FoundationShowcasePage(),
            '/components': (_) => const ComponentsShowcasePage(),
            '/resources': (_) => const ResourcesPage(),
            '/themes': (_) => ThemeShowcasePage(controller: controller),
          },
          initialRoute: '/',
        );
      },
    );
  }
}
