import 'package:flutter/material.dart';

/// Displays the original lesson text when its illustrated page is unavailable.
class LessonSourceText extends StatelessWidget {
  final String text;

  const LessonSourceText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SelectableText(
        text,
        style: const TextStyle(
          fontSize: 24,
          height: 1.5,
          color: Colors.black87,
        ),
      ),
    );
  }
}
