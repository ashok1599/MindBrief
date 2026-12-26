import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:bitewise/models/brief_reel.dart';
import 'package:bitewise/state/learning_state.dart';
import 'package:bitewise/widgets/model_diagram.dart';

/// Full-screen graphical story reader for mastering a Mental Model.
class ModelReaderScreen extends StatefulWidget {
  const ModelReaderScreen({
    super.key,
    required this.model,
    required this.state,
  });

  final BriefReel model;
  final LearningState state;

  @override
  State<ModelReaderScreen> createState() => _ModelReaderScreenState();
}

class _ModelReaderScreenState extends State<ModelReaderScreen> {
  final PageController _pageController = PageController();
  int _page = 0;
  int? _selectedOption;
  int _earnedNow = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    if (!_pageController.hasClients) return;
    _pageController.animateToPage(
      index.clamp(0, 3),
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final spec = diagramSpecFor(widget.model.id);

    return AnimatedBuilder(
      animation: widget.state,
      builder: (context, _) {
        final isSaved = widget.state.isBriefSaved(widget.model.id);
        final isMastered = widget.state.isBriefQuizDone(widget.model.id);

        return Scaffold(
          backgroundColor: const Color(0xFF101014),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Column(
                  children: [
                    // Top Bar: Back + 4 Interactive Step Pills + Save
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
                      child: Row(
                        children: [
                          IconButton(
                            tooltip: 'Back',
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(
                              Icons.arrow_back_rounded,
                              color: Colors.white,
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                for (final step in const [
                                  (0, 'Visual'),
                                  (1, 'Steps'),
                                  (2, 'Apply'),
                                  (3, 'Quiz'),
                                ])
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () => _goToPage(step.$1),
                                      child: Container(
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 2.5,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          border: Border(
                                            top: BorderSide(
                                              width: 2.5,
                                              color: step.$1 <= _page
                                                  ? spec.accent
                                                  : Colors.white24,
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          step.$2,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: step.$1 == _page
                                                ? Colors.white
                                                : Colors.white54,
                                            fontSize: 10.5,
                                            fontWeight: step.$1 == _page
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
                          IconButton(
                            tooltip: isSaved ? 'Remove saved' : 'Save model',
                            onPressed: () {
                              HapticFeedback.lightImpact();
                              widget.state.toggleBriefSave(widget.model.id);
                            },
                            icon: Icon(
                              isSaved
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                              color: isSaved ? Colors.amberAccent : Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // 4-Card Visual Story
                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        onPageChanged: (i) => setState(() => _page = i),
                        children: [
                          _VisualConceptCard(
                            model: widget.model,
                            accent: spec.accent,
                            isMastered: isMastered,
                            onNext: () => _goToPage(1),
                          ),
                          _VisualStepsCard(
                            model: widget.model,
                            accent: spec.accent,
                            onNext: () => _goToPage(2),
                          ),
                          _VisualApplyCard(
                            model: widget.model,
                            accent: spec.accent,
                            onNext: () => _goToPage(3),
                          ),
                          _VisualQuizCard(
                            model: widget.model,
                            accent: spec.accent,
                            selectedOption: _selectedOption,
                            earnedNow: _earnedNow,
                            onSelect: (i) {
                              setState(() {
                                _selectedOption = i;
                                if (i == widget.model.quiz.correctIndex) {
                                  HapticFeedback.mediumImpact();
                                  _earnedNow = widget.state
                                      .completeBriefQuiz(widget.model);
                                } else {
                                  HapticFeedback.lightImpact();
                                }
                              });
                            },
                            onDone: () => Navigator.of(context).pop(),
                            onNextModel: () {
                              final models = widget.state.mentalModels;
                              final next = models.firstWhere(
                                (m) =>
                                    m.id != widget.model.id &&
                                    !widget.state.isBriefQuizDone(m.id),
                                orElse: () => models.firstWhere(
                                  (m) => m.id != widget.model.id,
                                  orElse: () => widget.model,
                                ),
                              );
                              if (next.id == widget.model.id) {
                                Navigator.of(context).pop();
                                return;
                              }
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute<void>(
                                  builder: (_) => ModelReaderScreen(
                                    model: next,
                                    state: widget.state,
                                  ),
                                ),
                              );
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
        );
      },
    );
  }
}

class _VisualConceptCard extends StatefulWidget {
  const _VisualConceptCard({
    required this.model,
    required this.accent,
    required this.isMastered,
    required this.onNext,
  });

  final BriefReel model;
  final Color accent;
  final bool isMastered;
  final VoidCallback onNext;

  @override
  State<_VisualConceptCard> createState() => _VisualConceptCardState();
}

class _VisualConceptCardState extends State<_VisualConceptCard> {
  double _slider = 0.5;

  String _liveCaption() {
    switch (widget.model.id) {
      case 'mm-rule-of-72':
        final rate = (4 + _slider * 16).round();
        final years = (72 / rate).toStringAsFixed(1);
        return 'At $rate% annual return → Doubles in $years years';
      case 'mm-pareto-80-20':
        final focus = (10 + _slider * 30).round();
        final impact = (55 + _slider * 35).round();
        return 'Top $focus% inputs → ~$impact% of total impact';
      case 'mm-asymmetric-barbell':
        final core = (60 + _slider * 35).round();
        return '$core% Safe Core ↔ ${100 - core}% Asymmetric Bets';
      case 'mm-margin-of-safety':
        final buffer = (1.2 + _slider * 1.8).toStringAsFixed(1);
        return '${buffer}x Safety Buffer against unexpected shocks';
      case 'mm-network-effects':
        final users = (10 + _slider * 90).round();
        final links = (users * (users - 1) / 200).round();
        return '$users users → ~${links}x connection density';
      case 'mm-bayes-theorem':
        final prior = (20 + _slider * 65).round();
        return 'Evidence Weight → Confidence shifts to $prior%';
      case 'mm-mr-market':
        final discount = (5 + _slider * 35).round();
        return 'Market Dip -$discount% → Margin of Safety widens';
      case 'mm-eisenhower-matrix':
        final q2 = (20 + _slider * 60).round();
        return '$q2% Focus on Quadrant 2 (Important, Not Urgent)';
      default:
        final step = (_slider * 3.99).floor().clamp(0, 3) + 1;
        return 'Interactive Lens • Stage $step / 4';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: widget.accent.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: widget.accent.withOpacity(0.45)),
                ),
                child: Text(
                  widget.isMastered ? 'MASTERED ✓' : 'INTERACTIVE SIMULATOR',
                  style: TextStyle(
                    color: widget.accent,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ModelDiagram(
            modelId: widget.model.id,
            height: 185,
            sliderValue: _slider,
            customCaption: _liveCaption(),
          ),
          Slider(
            value: _slider,
            activeColor: widget.accent,
            inactiveColor: Colors.white24,
            onChanged: (v) => setState(() => _slider = v),
          ),
          const SizedBox(height: 6),
          Text(
            widget.model.title,
            style: const TextStyle(
              color: Color(0xFFF4F4F5),
              fontSize: 25,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.model.hook,
            style: const TextStyle(
              color: Color(0xFFD4D4D8),
              fontSize: 15.5,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: widget.onNext,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text(
                'How It Works →',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VisualStepsCard extends StatelessWidget {
  const _VisualStepsCard({
    required this.model,
    required this.accent,
    required this.onNext,
  });

  final BriefReel model;
  final Color accent;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'HOW IT WORKS',
            style: TextStyle(
              color: accent,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            model.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < model.takeaways.length; i++)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: accent.withOpacity(0.28)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: accent.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '0${i + 1}',
                      style: TextStyle(
                        color: accent,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      model.takeaways[i],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.5,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onNext,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text(
                'Apply This Today →',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VisualApplyCard extends StatelessWidget {
  const _VisualApplyCard({
    required this.model,
    required this.accent,
    required this.onNext,
  });

  final BriefReel model;
  final Color accent;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'APPLY THIS TODAY',
            style: TextStyle(
              color: accent,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  accent.withOpacity(0.22),
                  Colors.white.withOpacity(0.04),
                ],
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: accent.withOpacity(0.45)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.auto_awesome_rounded, color: accent, size: 28),
                const SizedBox(height: 14),
                Text(
                  model.whyItMatters,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onNext,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text(
                'Take Mastery Check (+25 XP) →',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VisualQuizCard extends StatelessWidget {
  const _VisualQuizCard({
    required this.model,
    required this.accent,
    required this.selectedOption,
    required this.earnedNow,
    required this.onSelect,
    required this.onDone,
    required this.onNextModel,
  });

  final BriefReel model;
  final Color accent;
  final int? selectedOption;
  final int earnedNow;
  final ValueChanged<int> onSelect;
  final VoidCallback onDone;
  final VoidCallback onNextModel;

  @override
  Widget build(BuildContext context) {
    final quiz = model.quiz;
    final isCorrect = selectedOption == quiz.correctIndex;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.18),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: Colors.amberAccent.withOpacity(0.45)),
            ),
            child: const Text(
              'MASTERY CHECK • +25 XP',
              style: TextStyle(
                color: Color(0xFFFCD34D),
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            quiz.question,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w700,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < quiz.options.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () => onSelect(i),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: selectedOption == i
                        ? accent.withOpacity(0.22)
                        : Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: selectedOption == i ? accent : Colors.white12,
                    ),
                  ),
                  child: Text(
                    quiz.options[i],
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ),
            ),
          if (selectedOption != null) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isCorrect
                    ? const Color(0xFF10B981).withOpacity(0.16)
                    : Colors.redAccent.withOpacity(0.16),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isCorrect
                      ? Colors.greenAccent.withOpacity(0.45)
                      : Colors.redAccent.withOpacity(0.45),
                ),
              ),
              child: Text(
                isCorrect
                    ? 'Mastered! ${earnedNow > 0 ? '+$earnedNow XP earned. ' : ''}${quiz.explanation}'
                    : 'Not quite. ${quiz.explanation}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13.5,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onDone,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white24),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'Done',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    onPressed: onNextModel,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'Next Model →',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
