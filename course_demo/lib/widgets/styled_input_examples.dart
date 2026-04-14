import 'package:flutter/material.dart';

class StyledInputExamples extends StatelessWidget {
  const StyledInputExamples({super.key});

  @override
  Widget build(BuildContext context) {
    final baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          decoration: InputDecoration(
            labelText: '邮箱',
            hintText: 'name@example.com',
            prefixIcon: const Icon(Icons.mail_outline),
            filled: true,
            fillColor: const Color(0xFFF6F7FB),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: baseBorder,
            enabledBorder: baseBorder.copyWith(
              borderSide: const BorderSide(color: Color(0xFFCCD2E3)),
            ),
            focusedBorder: baseBorder.copyWith(
              borderSide: const BorderSide(color: Color(0xFF5B6BFF), width: 1.6),
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: InputDecoration(
            labelText: '验证码',
            hintText: '6 位数字',
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: const Icon(Icons.error_outline),
            helperText: '短信将发送到已绑定手机号',
            errorText: '验证码格式不正确',
            filled: true,
            fillColor: const Color(0xFFFFF5F5),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: baseBorder,
            enabledBorder: baseBorder.copyWith(
              borderSide: const BorderSide(color: Color(0xFFE0A3A3)),
            ),
            focusedBorder: baseBorder.copyWith(
              borderSide: const BorderSide(color: Color(0xFFD45B5B), width: 1.6),
            ),
          ),
        ),
      ],
    );
  }
}
