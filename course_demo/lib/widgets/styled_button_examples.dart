import 'package:flutter/material.dart';

class StyledButtonExamples extends StatelessWidget {
  const StyledButtonExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: const Text('商务主按钮'),
        ),
        OutlinedButton(
          onPressed: () {},
          child: const Text('描边按钮'),
        ),
      ],
    );
  }
}
