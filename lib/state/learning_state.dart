import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bitewise/data/sample_briefs.dart';
import 'package:bitewise/data/sample_lessons.dart';
import 'package:bitewise/models/brief_reel.dart';
import 'package:bitewise/models/lesson.dart';
import 'package:bitewise/services/brief_feed_service.dart';

/// Holds user progress, bookmarks, and feed filters for BiteWise & DailyPulse.
class LearningState extends ChangeNotifier {
  LearningState({
    List<MicroLesson>? lessons,
    List<BriefReel>? briefs,
    DateTime? clock,
  })  : _lessons = lessons ?? sampleLessons,
        _briefs = briefs ?? starterBriefReels,
        _briefEdition = _defaultEditionFor(clock ?? DateTime.now());

  static BriefEdition _defaultEditionFor(DateTime now) {
    final hour = now.hour;
    return (hour >= 17 || hour < 5)
        ? BriefEdition.evening
        : BriefEdition.morning;
  }

  static const Duration reviewInterval = Duration(days: 3);
  static const String _stateStorageKey = 'dailypulse_state_v4';
  static const String _cachedFeedKey = 'dailypulse_cached_feed_v1';

  final List<MicroLesson> _lessons;
  List<BriefReel> _briefs;

  final Set<String> _completedIds = <String>{};
  final Set<String> _bookmarkedIds = <String>{};

  final Set<String> _likedBriefIds = <String>{};
  final Map<String, DateTime> _savedBriefTimes = <String, DateTime>{};
  final Map<String, String> _savedNotes = <String, String>{};
  final Set<String> _completedBriefIds = <String>{};
  final Map<String, int> _intuitionChoices = <String, int>{};
  final Map<String, bool> _briefSources = Map<String, bool>.from(
    defaultBriefSources,
  );

  int _dailyGoalXp = 60;
  int _earnedXp = 0;
  int _streakDays = 3;
  int _streakFreezes = 1;
  bool _streakProtected = false;
  bool _remindersEnabled = true;
  String _feedSyncLabel = 'Starter Deck';
  bool _loadedFromDisk = false;
  LessonCategory? _selectedCategory;
  String _searchQuery = '';

  BriefEdition _briefEdition;
  BriefCategory? _selectedBriefCategory;
  bool _podcastsOnly = false;
  bool _researchOnly = false;

  List<MicroLesson> get allLessons => List.unmodifiable(_lessons);
  int get dailyGoalXp => _dailyGoalXp;
  int get earnedXp => _earnedXp;
  int get streakDays => _streakDays;
  LessonCategory? get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  int get completedCount => _completedIds.length;
  double get dailyProgress =>
      _dailyGoalXp == 0 ? 1.0 : (_earnedXp / _dailyGoalXp).clamp(0.0, 1.0);

  bool isCompleted(String lessonId) => _completedIds.contains(lessonId);
  bool isBookmarked(String lessonId) => _bookmarkedIds.contains(lessonId);

  List<MicroLesson> get filteredLessons {
    final query = _searchQuery.trim().toLowerCase();
    return _lessons.where((lesson) {
      final matchesCategory =
          _selectedCategory == null || lesson.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          lesson.title.toLowerCase().contains(query) ||
          lesson.subtitle.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<MicroLesson> get bookmarkedLessons =>
      _lessons.where((l) => _bookmarkedIds.contains(l.id)).toList();

  /// Returns the next uncompleted lesson as today's featured pick.
  MicroLesson get dailyPick => _lessons.firstWhere(
        (l) => !_completedIds.contains(l.id),
        orElse: () => _lessons.first,
      );

  void selectCategory(LessonCategory? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleBookmark(String lessonId) {
    if (_bookmarkedIds.contains(lessonId)) {
      _bookmarkedIds.remove(lessonId);
    } else {
      _bookmarkedIds.add(lessonId);
    }
    notifyListeners();
  }

  void completeLesson(MicroLesson lesson) {
    if (_completedIds.add(lesson.id)) {
      _earnedXp += lesson.xpReward;
      if (_completedIds.length == 1) {
        _streakDays += 1;
      }
      notifyListeners();
    }
  }

  void setDailyGoalXp(int goalXp) {
    _dailyGoalXp = goalXp;
    notifyListeners();
    _persistState();
  }

  // --- DailyPulse Smart Briefs state ---

  BriefEdition get briefEdition => _briefEdition;
  BriefCategory? get selectedBriefCategory => _selectedBriefCategory;
  bool get podcastsOnly => _podcastsOnly;
  bool get researchOnly => _researchOnly;
  Map<String, bool> get briefSources => Map.unmodifiable(_briefSources);
  int get completedBriefCount => _completedBriefIds.length;
  int get savedBriefCount => _savedBriefTimes.length;
  int get streakFreezes => _streakFreezes;
  bool get streakProtected => _streakProtected;
  bool get remindersEnabled => _remindersEnabled;
  String get feedSyncLabel => _feedSyncLabel;

  String savedNoteFor(String briefId) => _savedNotes[briefId] ?? '';

  List<BriefReel> get allBriefs => List.unmodifiable(_briefs);

  List<BriefReel> get mentalModels => _briefs
      .where((reel) => reel.category == BriefCategory.mentalModels)
      .toList();

  int get masteredModelCount => mentalModels
      .where((m) => _completedBriefIds.contains(m.id))
      .length;

  List<BriefReel> get dueReviewBriefs => savedBriefs
      .where((r) => isBriefReviewDue(r.id))
      .toList();

  BriefReel? get spotlightModel {
    final models = mentalModels;
    if (models.isEmpty) return null;
    final unmastered =
        models.where((m) => !_completedBriefIds.contains(m.id)).toList();
    final pool = unmastered.isNotEmpty ? unmastered : models;
    final daySeed = DateTime.now().difference(DateTime(2026, 1, 1)).inDays;
    return pool[daySeed.abs() % pool.length];
  }

  Future<void> loadPersistedState() async {
    if (_loadedFromDisk) return;
    _loadedFromDisk = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final cachedFeed = prefs.getString(_cachedFeedKey);
      if (cachedFeed != null && cachedFeed.isNotEmpty) {
        final parsed = BriefFeedService.parseReelsJson(cachedFeed);
        if (parsed != null && parsed.isNotEmpty) {
          _briefs = _mergeWithEvergreenModels(parsed);
          _feedSyncLabel = 'Offline Cache (${parsed.length} briefs)';
        }
      }

      final rawState = prefs.getString(_stateStorageKey);
      if (rawState != null && rawState.isNotEmpty) {
        final data = jsonDecode(rawState) as Map<String, dynamic>;
        _earnedXp = data['earnedXp'] as int? ?? _earnedXp;
        _streakDays = data['streakDays'] as int? ?? _streakDays;
        _streakFreezes = data['streakFreezes'] as int? ?? _streakFreezes;
        _streakProtected = data['streakProtected'] as bool? ?? false;
        _dailyGoalXp = data['dailyGoalXp'] as int? ?? _dailyGoalXp;
        _remindersEnabled = data['remindersEnabled'] as bool? ?? true;

        final completed = data['completedBriefIds'] as List<dynamic>? ?? const [];
        _completedBriefIds
          ..clear()
          ..addAll(completed.map((e) => e.toString()));

        final savedMap =
            data['savedBriefTimes'] as Map<String, dynamic>? ?? const {};
        _savedBriefTimes.clear();
        for (final entry in savedMap.entries) {
          final ms = entry.value as int?;
          if (ms != null) {
            _savedBriefTimes[entry.key] =
                DateTime.fromMillisecondsSinceEpoch(ms);
          }
        }

        final notesMap = data['savedNotes'] as Map<String, dynamic>? ?? const {};
        _savedNotes.clear();
        for (final entry in notesMap.entries) {
          _savedNotes[entry.key] = entry.value.toString();
        }

        final intuitionMap =
            data['intuitionChoices'] as Map<String, dynamic>? ?? const {};
        _intuitionChoices.clear();
        for (final entry in intuitionMap.entries) {
          final v = entry.value as int?;
          if (v != null) _intuitionChoices[entry.key] = v;
        }

        final sourcesMap =
            data['briefSources'] as Map<String, dynamic>? ?? const {};
        for (final entry in sourcesMap.entries) {
          if (entry.value is bool) {
            _briefSources[entry.key] = entry.value as bool;
          }
        }
      }
      notifyListeners();
    } catch (_) {
      // Safe fallback to in-memory defaults when storage is unavailable.
    }
  }

  Future<void> _persistState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final payload = <String, dynamic>{
        'earnedXp': _earnedXp,
        'streakDays': _streakDays,
        'streakFreezes': _streakFreezes,
        'streakProtected': _streakProtected,
        'dailyGoalXp': _dailyGoalXp,
        'remindersEnabled': _remindersEnabled,
        'briefEdition': _briefEdition == BriefEdition.evening
            ? 'evening'
            : 'morning',
        'completedBriefIds': _completedBriefIds.toList(),
        'savedBriefTimes': _savedBriefTimes.map(
          (k, v) => MapEntry(k, v.millisecondsSinceEpoch),
        ),
        'savedNotes': _savedNotes,
        'intuitionChoices': _intuitionChoices,
        'briefSources': _briefSources,
      };
      await prefs.setString(_stateStorageKey, jsonEncode(payload));
    } catch (_) {}
  }

  int? intuitionChoiceFor(String briefId) => _intuitionChoices[briefId];

  Map<BriefCategory, int> get topicBreakdown {
    final counts = <BriefCategory, int>{};
    for (final reel in _briefs) {
      if (_completedBriefIds.contains(reel.id) ||
          _intuitionChoices.containsKey(reel.id)) {
        counts[reel.category] = (counts[reel.category] ?? 0) + 1;
      }
    }
    return counts;
  }

  bool answerIntuition(BriefReel reel, int choice) {
    final hook = reel.intuitionHook;
    if (hook == null || _intuitionChoices.containsKey(reel.id)) return false;
    _intuitionChoices[reel.id] = choice;
    if (choice == hook.correctIndex) {
      _earnedXp += 10;
    }
    notifyListeners();
    _persistState();
    return choice == hook.correctIndex;
  }

  bool useStreakFreeze() {
    if (_streakFreezes <= 0 || _streakProtected) return false;
    _streakFreezes -= 1;
    _streakProtected = true;
    notifyListeners();
    _persistState();
    return true;
  }

  void setRemindersEnabled(bool enabled) {
    _remindersEnabled = enabled;
    notifyListeners();
    _persistState();
  }

  void setSavedNote(String briefId, String note) {
    final trimmed = note.trim();
    if (trimmed.isEmpty) {
      _savedNotes.remove(briefId);
    } else {
      _savedNotes[briefId] = trimmed;
    }
    notifyListeners();
    _persistState();
  }

  List<BriefReel> _mergeWithEvergreenModels(List<BriefReel> dailyReels) {
    final dailyIds = dailyReels.map((r) => r.id).toSet();
    final starterExtras = starterBriefReels.where(
      (r) => !dailyIds.contains(r.id),
    );
    return [...dailyReels, ...starterExtras];
  }

  Future<bool> syncDailyFeed({
    String url = BriefFeedService.defaultFeedUrl,
  }) async {
    final payload = await BriefFeedService.fetchDailyReels(url: url);
    if (payload == null || payload.reels.isEmpty) return false;
    _briefs = _mergeWithEvergreenModels(payload.reels);
    _feedSyncLabel = 'Synced ${payload.reels.length} briefs';
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_cachedFeedKey, payload.rawJson);
    } catch (_) {}
    notifyListeners();
    return true;
  }

  bool isBriefLiked(String briefId) => _likedBriefIds.contains(briefId);
  bool isBriefSaved(String briefId) => _savedBriefTimes.containsKey(briefId);
  bool isBriefQuizDone(String briefId) => _completedBriefIds.contains(briefId);

  bool isBriefReviewDue(String briefId, {DateTime? now}) {
    final savedAt = _savedBriefTimes[briefId];
    if (savedAt == null) return false;
    return (now ?? DateTime.now()).difference(savedAt) >= reviewInterval;
  }

  BriefReel? findBriefById(String id) {
    for (final reel in _briefs) {
      if (reel.id == id) return reel;
    }
    return null;
  }

  List<BriefReel> get filteredBriefs {
    final matching = _briefs.where((reel) {
      if (_briefSources[reel.source] == false) return false;
      if (_podcastsOnly) {
        return reel.source == 'Podcasts';
      }
      if (_researchOnly) {
        return reel.id.startsWith('paper-') ||
            reel.id.startsWith('arxiv-') ||
            reel.source == 'OpenAlex Research' ||
            reel.pubDate.startsWith('Research •');
      }
      if (_selectedBriefCategory != null) {
        return reel.category == _selectedBriefCategory;
      }
      if (reel.category == BriefCategory.mentalModels) return false;
      return reel.edition == _briefEdition;
    }).toList();

    // Surface spaced-repetition due reviews at the start of the feed.
    matching.sort((a, b) {
      final aDue = isBriefReviewDue(a.id) ? 0 : 1;
      final bDue = isBriefReviewDue(b.id) ? 0 : 1;
      return aDue.compareTo(bDue);
    });
    return matching;
  }

  List<BriefReel> get savedBriefs => _briefs
      .where((reel) => _savedBriefTimes.containsKey(reel.id))
      .toList();

  void setBriefEdition(BriefEdition edition) {
    if (_briefEdition == edition) return;
    _briefEdition = edition;
    _selectedBriefCategory = null;
    _podcastsOnly = false;
    _researchOnly = false;
    notifyListeners();
    _persistState();
  }

  void selectBriefCategory(BriefCategory? category) {
    _selectedBriefCategory = category;
    _podcastsOnly = false;
    _researchOnly = false;
    notifyListeners();
  }

  void selectPodcastsOnly() {
    _podcastsOnly = true;
    _researchOnly = false;
    _selectedBriefCategory = null;
    notifyListeners();
  }

  void selectResearchOnly() {
    _researchOnly = true;
    _podcastsOnly = false;
    _selectedBriefCategory = null;
    notifyListeners();
  }

  void toggleBriefSource(String source, bool enabled) {
    _briefSources[source] = enabled;
    notifyListeners();
    _persistState();
  }

  void toggleBriefLike(String briefId, {bool? forceLike}) {
    final shouldLike = forceLike ?? !_likedBriefIds.contains(briefId);
    if (shouldLike) {
      _likedBriefIds.add(briefId);
    } else {
      _likedBriefIds.remove(briefId);
    }
    notifyListeners();
  }

  void toggleBriefSave(String briefId) {
    if (_savedBriefTimes.containsKey(briefId)) {
      _savedBriefTimes.remove(briefId);
    } else {
      _savedBriefTimes[briefId] = DateTime.now();
    }
    notifyListeners();
    _persistState();
  }

  int completeBriefQuiz(BriefReel reel) {
    final reviewDue = isBriefReviewDue(reel.id);
    final firstTime = !_completedBriefIds.contains(reel.id);
    if (!firstTime && !reviewDue) return 0;

    final reward = reviewDue ? 35 : 25;
    _earnedXp += reward;
    if (_completedIds.isEmpty && _completedBriefIds.isEmpty) {
      _streakDays += 1;
    }
    _completedBriefIds.add(reel.id);
    if (reviewDue) {
      _savedBriefTimes[reel.id] = DateTime.now();
    }
    notifyListeners();
    _persistState();
    return reward;
  }

  /// Backdates a brief bookmark by 4 days to preview the +35 XP spaced review.
  BriefReel? triggerSampleSpacedReview() {
    final target = filteredBriefs.isNotEmpty
        ? filteredBriefs.first
        : (_briefs.isNotEmpty ? _briefs.first : null);
    if (target == null) return null;
    _briefEdition = target.edition;
    _selectedBriefCategory = null;
    _savedBriefTimes[target.id] =
        DateTime.now().subtract(const Duration(days: 4));
    notifyListeners();
    return target;
  }
}
