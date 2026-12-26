import 'package:flutter/material.dart';

/// Time-of-day edition for DailyPulse smart briefs.
enum BriefEdition {
  morning('Morning • 7 AM', Icons.wb_sunny_rounded),
  evening('Evening • 6 PM', Icons.nights_stay_rounded);

  const BriefEdition(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Categories for DailyPulse 5-minute smart briefs.
enum BriefCategory {
  india('India'),
  leadership('Leadership'),
  techAi('Tech/AI'),
  markets('Markets'),
  science('Science'),
  history('History'),
  world('World'),
  mentalModels('Mental Models');

  const BriefCategory(this.label);

  final String label;
}

/// A 1-tap intuition check shown on Slide 1 before revealing the answer.
class IntuitionHook {
  const IntuitionHook({
    required this.prompt,
    required this.options,
    required this.correctIndex,
  });

  final String prompt;
  final List<String> options;
  final int correctIndex;

  factory IntuitionHook.fromJson(Map<String, dynamic> json) {
    return IntuitionHook(
      prompt: json['prompt'] as String? ?? '',
      options: (json['options'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      correctIndex: json['correctIndex'] as int? ?? 0,
    );
  }
}

/// A single-question quick check attached to a smart brief reel.
class BriefQuiz {
  const BriefQuiz({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  factory BriefQuiz.fromJson(Map<String, dynamic> json) {
    return BriefQuiz(
      question: json['question'] as String? ?? '',
      options: (json['options'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      correctIndex: json['correctIndex'] as int? ?? 0,
      explanation: json['explanation'] as String? ?? '',
    );
  }
}

/// A vertical, 3-slide smart brief reel (Hook, Key Takeaways, Why It Matters).
class BriefReel {
  const BriefReel({
    required this.id,
    required this.edition,
    required this.category,
    required this.source,
    required this.pubDate,
    required this.title,
    required this.hook,
    required this.takeaways,
    required this.whyItMatters,
    required this.sourceUrl,
    required this.imageUrl,
    required this.quiz,
    this.relatedModelId,
    this.intuitionHook,
  });

  final String id;
  final BriefEdition edition;
  final BriefCategory category;
  final String source;
  final String pubDate;
  final String title;
  final String hook;
  final List<String> takeaways;
  final String whyItMatters;
  final String sourceUrl;
  final String imageUrl;
  final BriefQuiz quiz;
  final String? relatedModelId;
  final IntuitionHook? intuitionHook;

  factory BriefReel.fromJson(Map<String, dynamic> json) {
    final edStr = (json['edition'] as String? ?? 'morning').toLowerCase();
    final edition = edStr == 'evening'
        ? BriefEdition.evening
        : BriefEdition.morning;

    final catStr = json['category'] as String? ?? 'World';
    final category = BriefCategory.values.firstWhere(
      (c) => c.label.toLowerCase() == catStr.toLowerCase(),
      orElse: () => BriefCategory.world,
    );

    return BriefReel(
      id: json['id'] as String,
      edition: edition,
      category: category,
      source: json['source'] as String? ?? 'Reuters',
      pubDate: json['pubDate'] as String? ?? '',
      title: json['title'] as String? ?? '',
      hook: json['hook'] as String? ?? '',
      takeaways: (json['takeaways'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      whyItMatters: json['whyItMatters'] as String? ?? '',
      sourceUrl: json['sourceUrl'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      quiz: BriefQuiz.fromJson(
        json['quiz'] as Map<String, dynamic>? ?? const {},
      ),
      relatedModelId: json['relatedModelId'] as String?,
      intuitionHook: json['intuitionHook'] is Map<String, dynamic>
          ? IntuitionHook.fromJson(
              json['intuitionHook'] as Map<String, dynamic>,
            )
          : null,
    );
  }
}

/// Visual gradient fallback per publisher when offline or in tests.
const Map<String, List<Color>> sourceGradients = {
  'Reuters': [Color(0xFF431407), Color(0xFF09090B)],
  'Mint': [Color(0xFF7C2D12), Color(0xFF09090B)],
  'ET Markets': [Color(0xFF7F1D1D), Color(0xFF09090B)],
  'The Hindu': [Color(0xFF1E3A8A), Color(0xFF09090B)],
  'PIB India': [Color(0xFF713F12), Color(0xFF09090B)],
  'BSE Filings': [Color(0xFF14532D), Color(0xFF09090B)],
  'First Round': [Color(0xFF1E3A8A), Color(0xFF09090B)],
  'Hacker News': [Color(0xFF7C2D12), Color(0xFF09090B)],
  'Podcasts': [Color(0xFF581C87), Color(0xFF09090B)],
  'Wikipedia': [Color(0xFF1E293B), Color(0xFF09090B)],
  'Nature': [Color(0xFF064E3B), Color(0xFF09090B)],
  'BiteWise': [Color(0xFF312E81), Color(0xFF09090B)],
  'Declassified Archives': [Color(0xFF3B0764), Color(0xFF09090B)],
};
