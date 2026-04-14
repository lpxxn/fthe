import 'package:flutter/material.dart';

class StyledInputExamples extends StatelessWidget {
  const StyledInputExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return const TextField(
      decoration: InputDecoration(
        labelText: '邮箱',
        hintText: 'name@example.com',
        prefixIcon: Icon(Icons.mail_outline),
      ),
    );
  }
}
