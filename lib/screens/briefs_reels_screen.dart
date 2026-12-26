import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:bitewise/models/brief_reel.dart';
import 'package:bitewise/services/brief_audio_service.dart';
import 'package:bitewise/state/learning_state.dart';

/// Calm, distraction-free Reels feed for DailyPulse 5-Min Smart Briefs.
class BriefsReelsScreen extends StatefulWidget {
  const BriefsReelsScreen({
    super.key,
    required this.state,
    this.isActive = true,
    this.loadNetworkImages = true,
  });

  final LearningState state;
  final bool isActive;
  final bool loadNetworkImages;

  @override
  State<BriefsReelsScreen> createState() => _BriefsReelsScreenState();
}

class _BriefsReelsScreenState extends State<BriefsReelsScreen> {
  final PageController _verticalController = PageController();
  int _currentReelIndex = 0;
  bool _audioPlaying = false;

  @override
  void initState() {
    super.initState();
    widget.state.syncDailyFeed();
  }

  @override
  void dispose() {
    BriefAudioService.stop();
    _verticalController.dispose();
    super.dispose();
  }

  void _resetFeedPosition() {
    _stopAudio();
    _currentReelIndex = 0;
    if (_verticalController.hasClients) {
      _verticalController.jumpToPage(0);
    }
  }

  void _toggleAudioBrief() {
    if (_audioPlaying) {
      _stopAudio();
      return;
    }
    final reels = widget.state.filteredBriefs;
    if (reels.isEmpty) return;
    final startIdx = _currentReelIndex.clamp(0, reels.length - 1);
    setState(() => _audioPlaying = true);
    _playReelAt(startIdx);
  }

  void _playReelAt(int index) {
    final reels = widget.state.filteredBriefs;
    if (!_audioPlaying || index >= reels.length) {
      _stopAudio();
      return;
    }
    if (_verticalController.hasClients && _currentReelIndex != index) {
      _verticalController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
    BriefAudioService.speakReel(
      reels[index],
      onDone: () {
        if (!mounted || !_audioPlaying) return;
        _playReelAt(index + 1);
      },
    );
  }

  void _stopAudio() {
    BriefAudioService.stop();
    if (mounted && _audioPlaying) {
      setState(() => _audioPlaying = false);
    }
  }

  void _showStatusSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _openFilterAndSourcesSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF09090B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _FilterAndSourcesSheet(
        state: widget.state,
        onFilterChanged: _resetFeedPosition,
      ),
    );
  }

  Future<void> _openQuizSheet(BriefReel reel) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF09090B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _BriefQuizSheet(
        reel: reel,
        state: widget.state,
      ),
    );
  }

  Future<void> _openMentalModelSheet(BriefReel model) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF09090B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _MentalModelSheet(model: model),
    );
  }

  Future<void> _openShareSheet(BriefReel reel) async {
    HapticFeedback.selectionClick();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF09090B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _ShareInsightSheet(
        reel: reel,
        onCopied: () => _showStatusSnack('Insight card copied to clipboard'),
      ),
    );
  }

  Future<void> _openOriginalSourceSheet(BriefReel reel) async {
    final rawUrl = reel.sourceUrl.trim();
    final uri = Uri.tryParse(rawUrl);
    if (uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty) {
      for (final mode in const [
        LaunchMode.externalApplication,
        LaunchMode.inAppBrowserView,
        LaunchMode.platformDefault,
      ]) {
        try {
          final launched = await launchUrl(uri, mode: mode);
          if (launched) return;
        } catch (_) {}
      }
    }
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF09090B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              reel.source == 'Podcasts'
                  ? 'Podcast Reference • ${reel.pubDate}'
                  : '${reel.source} • ${reel.pubDate}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white12),
              ),
              child: SelectableText(
                reel.sourceUrl,
                style: const TextStyle(color: Colors.lightBlueAccent, fontSize: 13),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: reel.sourceUrl));
                      Navigator.of(sheetCtx).pop();
                      _showStatusSnack('Source link copied');
                    },
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    label: Text(
                      reel.source == 'Podcasts'
                          ? 'Copy Episode Link'
                          : 'Copy Link',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                TextButton(
                  onPressed: () => Navigator.of(sheetCtx).pop(),
                  child: const Text(
                    'Close',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.state,
      builder: (context, _) {
        final reels = widget.state.filteredBriefs;

        return Container(
          color: const Color(0xFF050507),
          alignment: Alignment.center,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 540;
              return Container(
                width: isWide ? 430 : constraints.maxWidth,
                height: isWide ? constraints.maxHeight * 0.96 : constraints.maxHeight,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFF09090B),
                  borderRadius:
                      isWide ? BorderRadius.circular(28) : BorderRadius.zero,
                  border: isWide
                      ? Border.all(color: Colors.white.withOpacity(0.14))
                      : null,
                ),
                child: Stack(
                  children: [
                    if (reels.isEmpty)
                      _EmptyBriefsState(
                        onReset: () {
                          widget.state.selectBriefCategory(null);
                          _resetFeedPosition();
                        },
                      )
                    else
                      PageView.builder(
                        controller: _verticalController,
                        scrollDirection: Axis.vertical,
                        itemCount: reels.length + 1,
                        onPageChanged: (index) {
                          setState(() => _currentReelIndex = index);
                          if (index == reels.length) {
                            HapticFeedback.mediumImpact();
                          }
                        },
                        itemBuilder: (context, index) {
                          if (index == reels.length) {
                            final otherEdition =
                                widget.state.briefEdition == BriefEdition.morning
                                    ? BriefEdition.evening
                                    : BriefEdition.morning;
                            return _EditionCompleteCard(
                              edition: widget.state.briefEdition,
                              earnedXp: widget.state.earnedXp,
                              streakDays: widget.state.streakDays,
                              otherEdition: otherEdition,
                              onSwitchEdition: () {
                                widget.state.setBriefEdition(otherEdition);
                                _resetFeedPosition();
                              },
                              onBackToTop: _resetFeedPosition,
                            );
                          }
                          final reel = reels[index];
                          final relatedModel = reel.relatedModelId == null
                              ? null
                              : widget.state.findBriefById(reel.relatedModelId!);
                          return _BriefReelCard(
                            key: ValueKey(reel.id),
                            reel: reel,
                            reelNumber: index + 1,
                            totalReels: reels.length,
                            relatedModel: relatedModel,
                            isSaved: widget.state.isBriefSaved(reel.id),
                            isQuizDone: widget.state.isBriefQuizDone(reel.id),
                            isReviewDue: widget.state.isBriefReviewDue(reel.id),
                            intuitionChoice: widget.state.intuitionChoiceFor(reel.id),
                            loadNetworkImages: widget.loadNetworkImages,
                            onAnswerIntuition: (choice) {
                              HapticFeedback.lightImpact();
                              widget.state.answerIntuition(reel, choice);
                            },
                            onToggleSave: () {
                              HapticFeedback.lightImpact();
                              final wasSaved = widget.state.isBriefSaved(reel.id);
                              widget.state.toggleBriefSave(reel.id);
                              _showStatusSnack(
                                wasSaved
                                    ? 'Removed from Saved'
                                    : 'Saved • Review queued in 3 days',
                              );
                            },
                            onOpenQuiz: () => _openQuizSheet(reel),
                            onShare: () => _openShareSheet(reel),
                            onOpenModel: relatedModel == null
                                ? null
                                : () => _openMentalModelSheet(relatedModel),
                            onOpenSource: () => _openOriginalSourceSheet(reel),
                          );
                        },
                      ),

                    // Minimal Single-Row Top Bar: Edition Switcher + Topic/Source Filter
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: _EditionSwitcher(
                                      current: widget.state.briefEdition,
                                      onChanged: (ed) {
                                        widget.state.setBriefEdition(ed);
                                        _resetFeedPosition();
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  GestureDetector(
                                    onTap: _toggleAudioBrief,
                                    child: Container(
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        color: _audioPlaying
                                            ? Colors.white
                                            : Colors.black.withOpacity(0.58),
                                        shape: BoxShape.circle,
                                        border: Border.all(color: Colors.white24),
                                      ),
                                      child: Icon(
                                        _audioPlaying
                                            ? Icons.stop_rounded
                                            : Icons.headphones_rounded,
                                        size: 18,
                                        color: _audioPlaying
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  GestureDetector(
                                    onTap: _openFilterAndSourcesSheet,
                                    child: Tooltip(
                                      message: 'Topics & Sources',
                                      child: Container(
                                        width: 38,
                                        height: 38,
                                        decoration: BoxDecoration(
                                          color: Colors.black.withOpacity(0.58),
                                          shape: BoxShape.circle,
                                          border: Border.all(color: Colors.white24),
                                        ),
                                        child: const Icon(
                                          Icons.tune_rounded,
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                height: 32,
                                child: ListView(
                                  scrollDirection: Axis.horizontal,
                                  children: [
                                    _QuickTopicChip(
                                      label: 'All',
                                      selected:
                                          widget.state.selectedBriefCategory ==
                                                  null &&
                                              !widget.state.podcastsOnly &&
                                              !widget.state.researchOnly,
                                      onTap: () {
                                        widget.state.selectBriefCategory(null);
                                        _resetFeedPosition();
                                      },
                                    ),
                                    _QuickTopicChip(
                                      label: 'India',
                                      selected:
                                          widget.state.selectedBriefCategory ==
                                              BriefCategory.india,
                                      onTap: () {
                                        widget.state.selectBriefCategory(
                                          BriefCategory.india,
                                        );
                                        _resetFeedPosition();
                                      },
                                    ),
                                    _QuickTopicChip(
                                      label: '🎙️ Podcasts',
                                      selected: widget.state.podcastsOnly,
                                      onTap: () {
                                        widget.state.selectPodcastsOnly();
                                        _resetFeedPosition();
                                      },
                                    ),
                                    for (final cat in BriefCategory.values.where(
                                      (c) =>
                                          c != BriefCategory.mentalModels &&
                                          c != BriefCategory.india,
                                    ))
                                      _QuickTopicChip(
                                        label: cat.label,
                                        selected:
                                            widget.state.selectedBriefCategory ==
                                                cat,
                                        onTap: () {
                                          widget.state.selectBriefCategory(cat);
                                          _resetFeedPosition();
                                        },
                                      ),
                                    _QuickTopicChip(
                                      label: '🔬 Research',
                                      selected: widget.state.researchOnly,
                                      onTap: () {
                                        widget.state.selectResearchOnly();
                                        _resetFeedPosition();
                                      },
                                    ),
                                  ],
                                ),
                              ),
                        ],
                      ),
                    ),
                  ),
                ),

                    if (_audioPlaying && reels.isNotEmpty)
                      Positioned(
                        left: 14,
                        right: 14,
                        bottom: 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xE618181B),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white24),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.graphic_eq_rounded,
                                color: Color(0xFFFCD34D),
                                size: 18,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Commute Audio • 100-word brief • ${(_currentReelIndex + 1).clamp(1, reels.length)}/${reels.length}',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () =>
                                    _playReelAt(_currentReelIndex + 1),
                                child: const Text('Next'),
                              ),
                              IconButton(
                                tooltip: 'Stop audio',
                                onPressed: _stopAudio,
                                icon: const Icon(
                                  Icons.close_rounded,
                                  color: Colors.white70,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _EditionSwitcher extends StatelessWidget {
  const _EditionSwitcher({required this.current, required this.onChanged});

  final BriefEdition current;
  final ValueChanged<BriefEdition> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.62),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        children: [
          for (final ed in BriefEdition.values)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(ed),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: current == ed ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        ed.icon,
                        size: 14,
                        color: current == ed ? Colors.black : Colors.white70,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        ed.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: current == ed ? Colors.black : Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _BriefReelCard extends StatefulWidget {
  const _BriefReelCard({
    super.key,
    required this.reel,
    required this.reelNumber,
    required this.totalReels,
    required this.isSaved,
    required this.isQuizDone,
    required this.isReviewDue,
    required this.loadNetworkImages,
    required this.onToggleSave,
    required this.onOpenQuiz,
    required this.onShare,
    required this.onOpenSource,
    this.intuitionChoice,
    this.onAnswerIntuition,
    this.relatedModel,
    this.onOpenModel,
  });

  final BriefReel reel;
  final int reelNumber;
  final int totalReels;
  final BriefReel? relatedModel;
  final bool isSaved;
  final bool isQuizDone;
  final bool isReviewDue;
  final int? intuitionChoice;
  final bool loadNetworkImages;
  final VoidCallback onToggleSave;
  final VoidCallback onOpenQuiz;
  final VoidCallback onShare;
  final ValueChanged<int>? onAnswerIntuition;
  final VoidCallback? onOpenModel;
  final VoidCallback onOpenSource;

  @override
  State<_BriefReelCard> createState() => _BriefReelCardState();
}

class _BriefReelCardState extends State<_BriefReelCard> {
  final PageController _slideController = PageController();
  int _slideIndex = 0;

  String _ensureSentence(String raw) {
    var s = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (s.isEmpty) return '';
    if (s.endsWith('...')) {
      s = s.substring(0, s.length - 3).trimRight();
    }
    if (s.endsWith('.') || s.endsWith('!') || s.endsWith('?')) return s;
    return '$s.';
  }

  String _buildCohesiveBrief(BriefReel reel) {
    final parts = <String>[];
    final seen = <String>{};
    void addPart(String text) {
      final cleaned = _ensureSentence(text);
      if (cleaned.isEmpty) return;
      final key = cleaned.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
      if (key.length < 8) return;
      // Skip if substantially already covered by an earlier part
      for (final prev in seen) {
        if (prev.contains(key) || key.contains(prev)) return;
      }
      seen.add(key);
      parts.add(cleaned);
    }

    addPart(reel.hook);
    for (final t in reel.takeaways) {
      addPart(t);
    }
    addPart(reel.whyItMatters);
    return parts.join(' ');
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final grad = sourceGradients[widget.reel.source] ??
        const [Color(0xFF18181B), Color(0xFF09090B)];

    return Stack(
      fit: StackFit.expand,
      children: [
        // Full-bleed background photo with partial top view
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: grad,
            ),
          ),
        ),
        if (widget.loadNetworkImages && widget.reel.imageUrl.isNotEmpty)
          Image.network(
            widget.reel.imageUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return _BriefFallbackVisual(category: widget.reel.category);
            },
            errorBuilder: (_, __, ___) =>
                _BriefFallbackVisual(category: widget.reel.category),
          )
        else
          _BriefFallbackVisual(category: widget.reel.category),
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.0, 0.28, 0.55, 1.0],
              colors: [
                Color(0xA609090B),
                Color(0x2609090B),
                Color(0xCC09090B),
                Color(0xF809090B),
              ],
            ),
          ),
        ),

        // Eye-level Editorial Reading Card (~75% of screen, top ~20% photo visible)
        Positioned(
          left: 12,
          right: 68,
          top: (MediaQuery.sizeOf(context).height * 0.19).clamp(104.0, 200.0),
          bottom: 14,
          child: Container(
            padding: const EdgeInsets.fromLTRB(0, 12, 0, 12),
            decoration: BoxDecoration(
              color: const Color(0xDF0C0C11),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.white.withOpacity(0.14)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.45),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Clear Reel Counter + First-Card Swipe Guide
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          '${widget.reel.category.label.toUpperCase()} • ${widget.reelNumber}/${widget.totalReels}',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFFFCD34D),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                      if (widget.reelNumber == 1) ...[
                        const SizedBox(width: 8),
                        const Text(
                          'Swipe ↑ for next',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // Interactive 3-Step Self-Paced Pills (Hook · Takeaways · Why)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: Row(
                    children: [
                      for (final entry in const [
                        (0, 'Hook'),
                        (1, 'Brief'),
                        (2, 'Why'),
                      ])
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if (_slideController.hasClients) {
                                _slideController.animateToPage(
                                  entry.$1,
                                  duration: const Duration(milliseconds: 240),
                                  curve: Curves.easeOutCubic,
                                );
                              }
                            },
                            child: Container(
                              margin: EdgeInsets.only(
                                right: entry.$1 < 2 ? 6 : 0,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              decoration: BoxDecoration(
                                border: Border(
                                  top: BorderSide(
                                    width: 2.5,
                                    color: entry.$1 <= _slideIndex
                                        ? Colors.white
                                        : Colors.white24,
                                  ),
                                ),
                              ),
                              child: Text(
                                entry.$2,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: entry.$1 == _slideIndex
                                      ? Colors.white
                                      : Colors.white54,
                                  fontSize: 10.5,
                                  fontWeight: entry.$1 == _slideIndex
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                if (widget.isReviewDue)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6366F1),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        '🔄 Review Due • +35 XP',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                // 3-Slide Carousel filling ~75% screen card
                Expanded(
                  child: PageView(
                  controller: _slideController,
                  onPageChanged: (i) => setState(() => _slideIndex = i),
                  children: [
                    // Slide 1: Hook
                    Align(
                      alignment: Alignment.topLeft,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    '${widget.reel.source.toUpperCase()} • ${widget.reel.pubDate.toUpperCase()}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFFFCD34D),
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.7,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Text(
                              widget.reel.title,
                              maxLines: widget.reel.intuitionHook != null ? 2 : 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFFF4F4F5),
                                fontSize: 19.5,
                                fontWeight: FontWeight.w800,
                                height: 1.16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.only(left: 10),
                              decoration: BoxDecoration(
                                border: Border(
                                  left: BorderSide(
                                    color: grad.first.withOpacity(0.9),
                                    width: 3,
                                  ),
                                ),
                              ),
                              child: Text(
                                widget.reel.hook,
                                maxLines:
                                    widget.reel.intuitionHook != null ? 2 : 5,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Color(0xFFE4E4E7),
                                  fontSize: 14,
                                  height: 1.44,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            if (widget.reel.intuitionHook != null)
                              _IntuitionCheckBox(
                                hook: widget.reel.intuitionHook!,
                                selected: widget.intuitionChoice,
                                onSelect: widget.onAnswerIntuition,
                              )
                            else ...[
                              if (widget.relatedModel != null)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: InkWell(
                                    onTap: widget.onOpenModel,
                                    borderRadius: BorderRadius.circular(10),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.07),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: Colors.white12,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.psychology_alt_rounded,
                                            size: 15,
                                            color: Color(0xFFA5B4FC),
                                          ),
                                          const SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              'Mental Lens: ${widget.relatedModel!.title}',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: Color(0xFFC7D2FE),
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              InkWell(
                                onTap: () {
                                  if (_slideController.hasClients) {
                                    _slideController.animateToPage(
                                      1,
                                      duration:
                                          const Duration(milliseconds: 240),
                                      curve: Curves.easeOutCubic,
                                    );
                                  }
                                },
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: const Text(
                                    'Read 100-Word Brief →',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    // Slide 2: ~100-Word Cohesive Brief Summary
                    Align(
                      alignment: Alignment.topLeft,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              '100-WORD BRIEF',
                              style: TextStyle(
                                color: Color(0xFF6EE7B7),
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.0,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              _buildCohesiveBrief(widget.reel),
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.93),
                                fontSize: 14.5,
                                height: 1.55,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.06),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.white12),
                              ),
                              child: Text(
                                'Source: ${widget.reel.source} • ${widget.reel.pubDate}',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Slide 3: Why It Matters + Quiz CTA
                    Align(
                      alignment: Alignment.topLeft,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                          const Text(
                            'WHY IT MATTERS',
                            style: TextStyle(
                              color: Color(0xFF7DD3FC),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            widget.reel.whyItMatters,
                            style: const TextStyle(
                              color: Color(0xFFF4F4F5),
                              fontSize: 15.5,
                              fontWeight: FontWeight.w500,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              FilledButton(
                                onPressed: widget.onOpenQuiz,
                                style: FilledButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 11,
                                  ),
                                ),
                                child: Text(
                                  widget.isQuizDone && !widget.isReviewDue
                                      ? '✓ Quiz Completed'
                                      : (widget.isReviewDue
                                          ? 'Review Quiz (+35 XP)'
                                          : 'Quick Check (+25 XP)'),
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              if (widget.relatedModel != null &&
                                  widget.onOpenModel != null)
                                OutlinedButton.icon(
                                  onPressed: widget.onOpenModel,
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: const Color(0xFFC7D2FE),
                                    side: const BorderSide(
                                      color: Color(0x66818CF8),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 10,
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.lightbulb_outline_rounded,
                                    size: 16,
                                  ),
                                  label: Text(
                                    widget.relatedModel!.title,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                            ],
                          ),
                        ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

                          // Source Attribution Footer
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                            child: GestureDetector(
                              onTap: widget.onOpenSource,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: Colors.white24),
                                ),
                                child: Text(
                                  widget.reel.source == 'Podcasts'
                                      ? '🎙️ ${widget.reel.pubDate} • Listen in Browser ↗'
                                      : '${widget.reel.source} • ${widget.reel.pubDate} • Read Original ↗',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Color(0xFFF4F4F5),
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

        // Minimal Action Rail (Save + Quiz + Share)
        Positioned(
          right: 10,
          bottom: 24,
          child: Column(
            children: [
              _RailActionButton(
                icon: widget.isSaved
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                iconColor: widget.isSaved ? Colors.amberAccent : Colors.white,
                label: widget.isSaved ? 'Saved' : 'Save',
                onTap: widget.onToggleSave,
              ),
              const SizedBox(height: 14),
              _RailActionButton(
                icon: Icons.psychology_rounded,
                iconColor: const Color(0xFFFCD34D),
                label: widget.isQuizDone ? 'Done' : 'Quiz',
                highlight: true,
                onTap: widget.onOpenQuiz,
              ),
              const SizedBox(height: 14),
              _RailActionButton(
                icon: Icons.ios_share_rounded,
                iconColor: Colors.white,
                label: 'Share',
                onTap: widget.onShare,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickTopicChip extends StatelessWidget {
  const _QuickTopicChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.black.withOpacity(0.55),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: selected ? Colors.white : Colors.white24,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? Colors.black : const Color(0xFFE4E4E7),
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _BriefFallbackVisual extends StatelessWidget {
  const _BriefFallbackVisual({required this.category});

  final BriefCategory category;

  IconData _iconFor(BriefCategory c) {
    switch (c) {
      case BriefCategory.india:
        return Icons.flag_rounded;
      case BriefCategory.leadership:
        return Icons.groups_rounded;
      case BriefCategory.techAi:
        return Icons.memory_rounded;
      case BriefCategory.markets:
        return Icons.trending_up_rounded;
      case BriefCategory.science:
        return Icons.science_rounded;
      case BriefCategory.history:
        return Icons.history_edu_rounded;
      case BriefCategory.world:
        return Icons.public_rounded;
      case BriefCategory.mentalModels:
        return Icons.lightbulb_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: const Alignment(0, -0.35),
      child: Icon(
        _iconFor(category),
        size: 140,
        color: Colors.white.withOpacity(0.12),
      ),
    );
  }
}

class _RailActionButton extends StatelessWidget {
  const _RailActionButton({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.onTap,
    this.highlight = false,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: highlight
                  ? Colors.amber.withOpacity(0.22)
                  : Colors.black.withOpacity(0.45),
              shape: BoxShape.circle,
              border: Border.all(
                color: highlight
                    ? Colors.amberAccent.withOpacity(0.5)
                    : Colors.white24,
              ),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: highlight ? const Color(0xFFFDE68A) : Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterAndSourcesSheet extends StatelessWidget {
  const _FilterAndSourcesSheet({
    required this.state,
    required this.onFilterChanged,
  });

  final LearningState state;
  final VoidCallback onFilterChanged;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final sources = state.briefSources;
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Topics & Sources',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Done'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('All Topics'),
                    selected: state.selectedBriefCategory == null,
                    onSelected: (_) {
                      state.selectBriefCategory(null);
                      onFilterChanged();
                    },
                  ),
                  for (final cat in BriefCategory.values)
                    ChoiceChip(
                      label: Text(cat.label),
                      selected: state.selectedBriefCategory == cat,
                      onSelected: (_) {
                        state.selectBriefCategory(cat);
                        onFilterChanged();
                      },
                    ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                'Publishers',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              for (final entry in sources.entries)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    entry.key,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    entry.key == 'Declassified Archives'
                        ? 'Opt-in public historical archives'
                        : 'Verified primary source',
                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                  value: entry.value,
                  onChanged: (val) {
                    state.toggleBriefSource(entry.key, val);
                    onFilterChanged();
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}

class _BriefQuizSheet extends StatefulWidget {
  const _BriefQuizSheet({required this.reel, required this.state});

  final BriefReel reel;
  final LearningState state;

  @override
  State<_BriefQuizSheet> createState() => _BriefQuizSheetState();
}

class _BriefQuizSheetState extends State<_BriefQuizSheet> {
  int? _selected;
  int _earnedNow = 0;

  void _choose(int index) {
    setState(() {
      _selected = index;
      if (index == widget.reel.quiz.correctIndex) {
        HapticFeedback.mediumImpact();
        _earnedNow = widget.state.completeBriefQuiz(widget.reel);
      } else {
        HapticFeedback.lightImpact();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final quiz = widget.reel.quiz;
    final reviewDue = widget.state.isBriefReviewDue(widget.reel.id);
    final isCorrect = _selected == quiz.correctIndex;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        28 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: Colors.amberAccent.withOpacity(0.4)),
                ),
                child: Text(
                  reviewDue
                      ? '🔄 Spaced Review • +35 XP'
                      : '+25 XP Quick Check',
                  style: const TextStyle(
                    color: Color(0xFFFCD34D),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text(
                  'Close',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            quiz.question,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < quiz.options.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () => _choose(i),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: _selected == i
                        ? Colors.white.withOpacity(0.14)
                        : Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _selected == i ? Colors.white54 : Colors.white12,
                    ),
                  ),
                  child: Text(
                    quiz.options[i],
                    style: const TextStyle(color: Colors.white, fontSize: 13.5),
                  ),
                ),
              ),
            ),
          if (_selected != null) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isCorrect
                    ? const Color(0xFF10B981).withOpacity(0.14)
                    : Colors.redAccent.withOpacity(0.14),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isCorrect
                      ? Colors.greenAccent.withOpacity(0.4)
                      : Colors.redAccent.withOpacity(0.4),
                ),
              ),
              child: Text(
                isCorrect
                    ? 'Correct! ${_earnedNow > 0 ? '+$_earnedNow XP earned. ' : ''}${quiz.explanation}'
                    : 'Not quite. ${quiz.explanation}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _EmptyBriefsState extends StatelessWidget {
  const _EmptyBriefsState({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_rounded, color: Colors.white54, size: 42),
            const SizedBox(height: 12),
            const Text(
              'No reels match this filter',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Switch topic or enable a publisher in Topics & Sources.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white60, fontSize: 12),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onReset,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              child: const Text('Show Edition Briefs'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShareInsightSheet extends StatelessWidget {
  const _ShareInsightSheet({
    required this.reel,
    required this.onCopied,
  });

  final BriefReel reel;
  final VoidCallback onCopied;

  String _formattedText() {
    final bullets = reel.takeaways.map((t) => '• $t').join('\n');
    final ref = reel.source == 'Podcasts'
        ? 'Podcast: ${reel.pubDate} (${reel.sourceUrl})'
        : 'Source: ${reel.source} (${reel.sourceUrl})';
    return '${reel.title}\n\n$bullets\n\nWhy it matters: ${reel.whyItMatters}\n\n$ref\n— Shared via MindBrief';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'SHARE INSIGHT CARD',
            style: TextStyle(
              color: Color(0xFFFCD34D),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1E1B4B), Color(0xFF09090B)],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${reel.category.label} • ${reel.source}',
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  reel.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                for (final t in reel.takeaways)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      '▸ $t',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () async {
                    Navigator.of(context).pop();
                    try {
                      await Share.share(
                        _formattedText(),
                        subject: reel.title,
                      );
                    } catch (_) {
                      await Clipboard.setData(
                        ClipboardData(text: _formattedText()),
                      );
                      onCopied();
                    }
                  },
                  icon: const Icon(Icons.ios_share_rounded, size: 18),
                  label: const Text('Share to Apps'),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: _formattedText()));
                  Navigator.of(context).pop();
                  onCopied();
                },
                icon: const Icon(Icons.copy_rounded, size: 16),
                label: const Text('Copy'),
              ),
              const SizedBox(width: 4),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text(
                  'Close',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IntuitionCheckBox extends StatelessWidget {
  const _IntuitionCheckBox({
    required this.hook,
    required this.selected,
    required this.onSelect,
  });

  final IntuitionHook hook;
  final int? selected;
  final ValueChanged<int>? onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            hook.prompt,
            style: const TextStyle(
              color: Color(0xFFFDE68A),
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var i = 0; i < hook.options.length; i++)
                GestureDetector(
                  onTap: selected == null && onSelect != null
                      ? () => onSelect!(i)
                      : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: selected == null
                          ? Colors.white.withOpacity(0.12)
                          : (i == hook.correctIndex
                              ? const Color(0xFF10B981).withOpacity(0.32)
                              : (i == selected
                                  ? Colors.redAccent.withOpacity(0.32)
                                  : Colors.white.withOpacity(0.05))),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: selected != null && i == hook.correctIndex
                            ? const Color(0xFF6EE7B7)
                            : Colors.white24,
                      ),
                    ),
                    child: Text(
                      selected != null && i == hook.correctIndex
                          ? '${hook.options[i]} ✓'
                          : hook.options[i],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EditionCompleteCard extends StatelessWidget {
  const _EditionCompleteCard({
    required this.edition,
    required this.earnedXp,
    required this.streakDays,
    required this.otherEdition,
    required this.onSwitchEdition,
    required this.onBackToTop,
  });

  final BriefEdition edition;
  final int earnedXp;
  final int streakDays;
  final BriefEdition otherEdition;
  final VoidCallback onSwitchEdition;
  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final isMorning = edition == BriefEdition.morning;
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1E1B4B), Color(0xFF09090B)],
        ),
      ),
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withOpacity(0.18),
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFF10B981).withOpacity(0.5),
              ),
            ),
            child: const Icon(
              Icons.check_rounded,
              color: Color(0xFF6EE7B7),
              size: 36,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            isMorning
                ? "You're caught up for this morning"
                : "You're caught up for tonight",
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '5-min synthesis for Builders, Operators & Investors complete.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 13.5),
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _CompletionStatPill(label: 'Today', value: '$earnedXp XP'),
              const SizedBox(width: 10),
              _CompletionStatPill(label: 'Streak', value: '${streakDays}d'),
            ],
          ),
          const SizedBox(height: 26),
          FilledButton(
            onPressed: onSwitchEdition,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: Text('Open ${otherEdition.label}'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: onBackToTop,
            child: const Text(
              'Back to top',
              style: TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompletionStatPill extends StatelessWidget {
  const _CompletionStatPill({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Colors.white60, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _MentalModelSheet extends StatelessWidget {
  const _MentalModelSheet({required this.model});

  final BriefReel model;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'PAIRED MENTAL MODEL',
            style: TextStyle(
              color: Color(0xFFA5B4FC),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            model.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            model.hook,
            style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.45),
          ),
          const SizedBox(height: 14),
          for (final point in model.takeaways)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '▸ ',
                    style: TextStyle(
                      color: Color(0xFF6EE7B7),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      point,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.5,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white12),
            ),
            child: Text(
              model.whyItMatters,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
