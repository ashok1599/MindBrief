import 'package:flutter/material.dart';

/// Categories for micro-learning lessons.
enum LessonCategory {
  productivity('Productivity', Icons.bolt_rounded, Color(0xFF4F46E5)),
  psychology('Psychology', Icons.psychology_rounded, Color(0xFF0D9488)),
  tech('Tech & AI', Icons.memory_rounded, Color(0xFF2563EB)),
  finance('Finance', Icons.savings_rounded, Color(0xFFD97706)),
  communication('Communication', Icons.forum_rounded, Color(0xFFDB2777));

  const LessonCategory(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}

/// A single-question knowledge check at the end of a micro-lesson.
class LessonQuiz {
  const LessonQuiz({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// A bite-sized lesson designed to be completed in 2-3 minutes.
class MicroLesson {
  const MicroLesson({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.readMinutes,
    required this.xpReward,
    required this.cards,
    required this.quiz,
  });

  final String id;
  final String title;
  final String subtitle;
  final LessonCategory category;
  final int readMinutes;
  final int xpReward;
  final List<String> cards;
  final LessonQuiz quiz;
}
