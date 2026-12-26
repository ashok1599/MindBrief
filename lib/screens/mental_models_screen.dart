import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:bitewise/models/brief_reel.dart';
import 'package:bitewise/screens/model_reader_screen.dart';
import 'package:bitewise/state/learning_state.dart';
import 'package:bitewise/widgets/model_diagram.dart';

/// Dedicated tab for revisiting and mastering evergreen mental models.
class MentalModelsScreen extends StatefulWidget {
  const MentalModelsScreen({super.key, required this.state});

  final LearningState state;

  @override
  State<MentalModelsScreen> createState() => _MentalModelsScreenState();
}

enum _ModelFilter { all, toLearn, mastered, saved }

class _MentalModelsScreenState extends State<MentalModelsScreen> {
  String _query = '';
  _ModelFilter _filter = _ModelFilter.all;
  String _domain = 'All';

  static const List<String> _domains = [
    'All',
    'Decision',
    'Markets & Risk',
    'Systems & AI',
    'Leadership',
  ];

  String _rankFor(int mastered) {
    if (mastered >= 40) return 'Latticework Master';
    if (mastered >= 24) return 'Systems Strategist';
    if (mastered >= 10) return 'Pattern Spotter';
    return 'Apprentice Thinker';
  }

  String _nextMilestoneFor(int mastered, int total) {
    if (mastered >= total) return 'All $total models mastered!';
    if (mastered < 10) return '${10 - mastered} more to reach Pattern Spotter';
    if (mastered < 24) return '${24 - mastered} more to reach Systems Strategist';
    if (mastered < 40) return '${40 - mastered} more to reach Latticework Master';
    return '${total - mastered} left to complete the full latticework';
  }

  BriefReel? _pickSpotlight(List<BriefReel> allModels) {
    if (allModels.isEmpty) return null;
    final unmastered =
        allModels.where((m) => !widget.state.isBriefQuizDone(m.id)).toList();
    final pool = unmastered.isNotEmpty ? unmastered : allModels;
    final daySeed = DateTime.now().difference(DateTime(2026, 1, 1)).inDays;
    return pool[daySeed.abs() % pool.length];
  }

  Future<void> _openModelDetail(BriefReel model) async {
    HapticFeedback.selectionClick();
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ModelReaderScreen(
          model: model,
          state: widget.state,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnimatedBuilder(
      animation: widget.state,
      builder: (context, _) {
        final q = _query.trim().toLowerCase();
        final allModels = widget.state.mentalModels;
        final masteredCount = widget.state.masteredModelCount;
        final spotlight = _pickSpotlight(allModels);

        final linkedCounts = <String, int>{};
        for (final reel in widget.state.allBriefs) {
          final id = reel.relatedModelId;
          if (id != null && id.isNotEmpty) {
            linkedCounts[id] = (linkedCounts[id] ?? 0) + 1;
          }
        }

        final models = allModels.where((m) {
          final isMastered = widget.state.isBriefQuizDone(m.id);
          final isSaved = widget.state.isBriefSaved(m.id);
          if (_filter == _ModelFilter.toLearn && isMastered) return false;
          if (_filter == _ModelFilter.mastered && !isMastered) return false;
          if (_filter == _ModelFilter.saved && !isSaved) return false;
          if (_domain != 'All' && modelDomainFor(m.id) != _domain) return false;
          if (q.isEmpty) return true;
          return m.title.toLowerCase().contains(q) ||
              m.hook.toLowerCase().contains(q);
        }).toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withOpacity(0.55),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        child: const Icon(Icons.psychology_alt_rounded),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _rankFor(masteredCount),
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              '$masteredCount / ${allModels.length} Mastered • ${_nextMilestoneFor(masteredCount, allModels.length)}',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      FilledButton.tonalIcon(
                        onPressed: models.isEmpty
                            ? null
                            : () {
                                final unmastered = models
                                    .where((m) => !widget.state.isBriefQuizDone(m.id))
                                    .toList();
                                final pool = unmastered.isNotEmpty ? unmastered : models;
                                final pick = pool[DateTime.now().millisecond % pool.length];
                                _openModelDetail(pick);
                              },
                        icon: const Icon(Icons.casino_rounded, size: 16),
                        label: const Text('Surprise'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: allModels.isEmpty
                          ? 0
                          : masteredCount / allModels.length,
                      minHeight: 7,
                    ),
                  ),
                ],
              ),
            ),
            if (spotlight != null) ...[
              const SizedBox(height: 14),
              _SpotlightModelCard(
                model: spotlight,
                mastered: widget.state.isBriefQuizDone(spotlight.id),
                onTap: () => _openModelDetail(spotlight),
              ),
            ],
            const SizedBox(height: 14),
            TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Search ${allModels.length} mental models...',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final item in [
                    (_ModelFilter.all, 'All (${allModels.length})'),
                    (_ModelFilter.toLearn, 'To Learn'),
                    (_ModelFilter.mastered, 'Mastered'),
                    (_ModelFilter.saved, 'Saved'),
                  ])
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(item.$2),
                        selected: _filter == item.$1,
                        onSelected: (_) => setState(() => _filter = item.$1),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final domain in _domains)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(domain),
                        selected: _domain == domain,
                        onSelected: (_) => setState(() => _domain = domain),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (models.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: Text('No mental models match that filter.')),
              )
            else
              for (final model in models)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _ModelCard(
                    model: model,
                    domain: modelDomainFor(model.id),
                    linkedCount: linkedCounts[model.id] ?? 0,
                    mastered: widget.state.isBriefQuizDone(model.id),
                    saved: widget.state.isBriefSaved(model.id),
                    onTap: () => _openModelDetail(model),
                    onToggleSave: () {
                      HapticFeedback.lightImpact();
                      widget.state.toggleBriefSave(model.id);
                    },
                  ),
                ),
          ],
        );
      },
    );
  }
}

class _SpotlightModelCard extends StatelessWidget {
  const _SpotlightModelCard({
    required this.model,
    required this.mastered,
    required this.onTap,
  });

  final BriefReel model;
  final bool mastered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spec = diagramSpecFor(model.id);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF11131C),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: spec.accent.withOpacity(0.45)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: spec.accent.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'TODAY\'S SPOTLIGHT • ${modelDomainFor(model.id).toUpperCase()}',
                    style: TextStyle(
                      color: spec.accent,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  mastered ? 'Mastered ✓' : '+25 XP',
                  style: TextStyle(
                    color: mastered ? const Color(0xFF34D399) : Colors.amberAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ModelDiagram(
              modelId: model.id,
              height: 128,
              sliderValue: 0.65,
            ),
            const SizedBox(height: 12),
            Text(
              model.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              model.hook,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFD4D4D8),
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                FilledButton.icon(
                  onPressed: onTap,
                  style: FilledButton.styleFrom(
                    backgroundColor: spec.accent,
                    foregroundColor: Colors.black,
                  ),
                  icon: const Icon(Icons.play_arrow_rounded, size: 18),
                  label: Text(
                    mastered ? 'Revisit Simulator' : 'Master in 60s',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ModelCard extends StatelessWidget {
  const _ModelCard({
    required this.model,
    required this.domain,
    required this.linkedCount,
    required this.mastered,
    required this.saved,
    required this.onTap,
    required this.onToggleSave,
  });

  final BriefReel model;
  final String domain;
  final int linkedCount;
  final bool mastered;
  final bool saved;
  final VoidCallback onTap;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spec = diagramSpecFor(model.id);
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: mastered
                    ? Colors.teal.withOpacity(0.16)
                    : spec.accent.withOpacity(0.16),
                child: Icon(
                  mastered ? Icons.verified_rounded : Icons.auto_graph_rounded,
                  color: mastered ? Colors.teal : spec.accent,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: spec.accent.withOpacity(0.14),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            domain,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: spec.accent,
                            ),
                          ),
                        ),
                        if (linkedCount > 0) ...[
                          const SizedBox(width: 6),
                          Text(
                            '• $linkedCount brief${linkedCount == 1 ? '' : 's'}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      model.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      model.hook,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      mastered ? 'Mastered ✓' : 'Interactive Simulator • +25 XP',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: mastered ? Colors.teal : Colors.indigo,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: saved ? 'Remove saved model' : 'Save model',
                onPressed: onToggleSave,
                icon: Icon(
                  saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MentalModelDetailSheet extends StatefulWidget {
  const _MentalModelDetailSheet({
    required this.model,
    required this.state,
  });

  final BriefReel model;
  final LearningState state;

  @override
  State<_MentalModelDetailSheet> createState() =>
      _MentalModelDetailSheetState();
}

class _MentalModelDetailSheetState extends State<_MentalModelDetailSheet> {
  int? _selected;
  int _earnedNow = 0;

  @override
  Widget build(BuildContext context) {
    final model = widget.model;
    final quiz = model.quiz;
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
              const Text(
                'MENTAL MODEL',
                style: TextStyle(
                  color: Color(0xFFA5B4FC),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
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
          Text(
            model.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            model.hook,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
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
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            quiz.question,
            style: const TextStyle(
              color: Color(0xFFFCD34D),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < quiz.options.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selected = i;
                    if (i == quiz.correctIndex) {
                      HapticFeedback.mediumImpact();
                      _earnedNow = widget.state.completeBriefQuiz(model);
                    } else {
                      HapticFeedback.lightImpact();
                    }
                  });
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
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
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ),
              ),
            ),
          if (_selected != null) ...[
            const SizedBox(height: 6),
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
                    ? 'Mastered! ${_earnedNow > 0 ? '+$_earnedNow XP earned. ' : ''}${quiz.explanation}'
                    : 'Not quite. ${quiz.explanation}',
                style: const TextStyle(color: Colors.white, fontSize: 12.5),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
