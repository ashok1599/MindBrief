import 'dart:convert';
import 'package:bitewise/models/brief_reel.dart';
import 'package:bitewise/services/brief_feed_io.dart'
    if (dart.library.js_interop) 'package:bitewise/services/brief_feed_web.dart'
    as impl;

/// Result of parsing a daily-reels.json payload.
class BriefFeedPayload {
  const BriefFeedPayload({required this.reels, required this.rawJson});

  final List<BriefReel> reels;
  final String rawJson;
}

/// Loads and parses fresh daily briefs from /daily-reels.json when available.
class BriefFeedService {
  static List<BriefReel>? parseReelsJson(String raw) {
    if (raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return null;
      final list = decoded['reels'];
      if (list is! List) return null;
      final reels = list
          .whereType<Map<String, dynamic>>()
          .map(BriefReel.fromJson)
          .where((r) => r.id.isNotEmpty && r.title.isNotEmpty)
          .toList();
      return reels.isEmpty ? null : reels;
    } catch (_) {
      return null;
    }
  }

  static const String defaultFeedUrl =
      'https://raw.githubusercontent.com/ashok1599/MindBrief/main/web/daily-reels.json';

  static Future<BriefFeedPayload?> fetchDailyReels({
    String url = defaultFeedUrl,
  }) async {
    final raw = await impl.fetchJsonText(url);
    if (raw == null || raw.isEmpty) return null;
    final reels = parseReelsJson(raw);
    if (reels == null) return null;
    return BriefFeedPayload(reels: reels, rawJson: raw);
  }
}
