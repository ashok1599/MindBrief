import 'package:flutter/material.dart';
import 'package:bitewise/models/brief_reel.dart';
import 'package:bitewise/screens/briefs_reels_screen.dart';
import 'package:bitewise/screens/mental_models_screen.dart';
import 'package:bitewise/screens/model_reader_screen.dart';
import 'package:bitewise/state/learning_state.dart';
import 'package:bitewise/widgets/mindbrief_logo.dart';

/// Main hub for BiteWise with Briefs, Models, Saved, and Progress tabs.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.state,
    this.loadNetworkImages = true,
  });

  final LearningState state;
  final bool loadNetworkImages;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.state,
      builder: (context, _) {
        final isBriefsTab = _tabIndex == 0;
        final titles = ['Briefs', 'Mental Models', 'Saved', 'Progress'];
        return Scaffold(
          appBar: isBriefsTab
              ? null
              : AppBar(
                  title: Text(
                    titles[_tabIndex],
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  actions: [
                    Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.local_fire_department_rounded,
                            color: Colors.deepOrange,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${widget.state.streakDays}d',
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
          body: IndexedStack(
            index: _tabIndex,
            children: [
              BriefsReelsScreen(
                state: widget.state,
                isActive: isBriefsTab,
                loadNetworkImages: widget.loadNetworkImages,
              ),
              MentalModelsScreen(state: widget.state),
              _SavedTab(
                state: widget.state,
                onOpenBriefs: () => setState(() => _tabIndex = 0),
              ),
              _ProgressTab(
                state: widget.state,
                onTriggerReview: () {
                  widget.state.triggerSampleSpacedReview();
                  setState(() => _tabIndex = 0);
                },
              ),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _tabIndex,
            onDestinationSelected: (index) => setState(() => _tabIndex = index),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.bolt_outlined),
                selectedIcon: Icon(Icons.bolt_rounded),
                label: 'Briefs',
              ),
              NavigationDestination(
                icon: Icon(Icons.lightbulb_outline_rounded),
                selectedIcon: Icon(Icons.lightbulb_rounded),
                label: 'Models',
              ),
              NavigationDestination(
                icon: Icon(Icons.bookmark_outline_rounded),
                selectedIcon: Icon(Icons.bookmark_rounded),
                label: 'Saved',
              ),
              NavigationDestination(
                icon: Icon(Icons.insights_outlined),
                selectedIcon: Icon(Icons.insights_rounded),
                label: 'Progress',
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SavedTab extends StatelessWidget {
  const _SavedTab({
    required this.state,
    required this.onOpenBriefs,
  });

  final LearningState state;
  final VoidCallback onOpenBriefs;

  @override
  Widget build(BuildContext context) {
    final savedBriefs = state.savedBriefs;
    final theme = Theme.of(context);

    if (savedBriefs.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.bookmark_border_rounded,
                size: 56,
                color: theme.colorScheme.outline,
              ),
              const SizedBox(height: 12),
              Text(
                'No saved briefs yet',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              const Text('Save any brief to queue it for 3-day spaced review.'),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: savedBriefs.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final brief = savedBriefs[index];
        return _SavedBriefCard(
          brief: brief,
          note: state.savedNoteFor(brief.id),
          reviewDue: state.isBriefReviewDue(brief.id),
          onTap: onOpenBriefs,
          onEditNote: () => _editNoteDialog(context, brief),
          onRemove: () => state.toggleBriefSave(brief.id),
        );
      },
    );
  }

  Future<void> _editNoteDialog(BuildContext context, BriefReel brief) async {
    final saved = await showDialog<String>(
      context: context,
      builder: (_) => _NoteDialog(initialText: state.savedNoteFor(brief.id)),
    );
    if (saved != null) {
      state.setSavedNote(brief.id, saved);
    }
  }
}

class _NoteDialog extends StatefulWidget {
  const _NoteDialog({required this.initialText});

  final String initialText;

  @override
  State<_NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<_NoteDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialText,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('1-Line Takeaway'),
      content: TextField(
        controller: _controller,
        maxLines: 2,
        decoration: const InputDecoration(
          hintText: 'How does this apply to my work or investing?',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _SavedBriefCard extends StatelessWidget {
  const _SavedBriefCard({
    required this.brief,
    required this.note,
    required this.reviewDue,
    required this.onTap,
    required this.onEditNote,
    required this.onRemove,
  });

  final BriefReel brief;
  final String note;
  final bool reviewDue;
  final VoidCallback onTap;
  final VoidCallback onEditNote;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
                backgroundColor: Colors.indigo.withOpacity(0.14),
                child: const Icon(Icons.bolt_rounded, color: Colors.indigo),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      brief.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${brief.source} • ${brief.category.label}${reviewDue ? ' • Review Due (+35 XP)' : ''}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: reviewDue ? Colors.indigo : null,
                        fontWeight: reviewDue ? FontWeight.w600 : null,
                      ),
                    ),
                    if (note.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        'Note: $note',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Add or edit note',
                onPressed: onEditNote,
                icon: const Icon(Icons.edit_note_rounded),
              ),
              IconButton(
                tooltip: 'Remove saved brief',
                onPressed: onRemove,
                icon: const Icon(Icons.bookmark_rounded),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressTab extends StatelessWidget {
  const _ProgressTab({
    required this.state,
    required this.onTriggerReview,
  });

  final LearningState state;
  final VoidCallback onTriggerReview;

  String _rankTitle() {
    if (state.earnedXp >= 250) return 'Pattern Master';
    if (state.earnedXp >= 100) return 'Systems Thinker';
    if (state.earnedXp >= 30) return 'Signal Spotter';
    return 'Curious Reader';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                theme.colorScheme.primary,
                theme.colorScheme.tertiary,
              ],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              const MindBriefLogo(size: 46),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _rankTitle(),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '${state.masteredModelCount} models mastered • ${state.streakDays}d streak',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white.withOpacity(0.88),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _StatTile(
                icon: Icons.local_fire_department_rounded,
                color: Colors.deepOrange,
                value: '${state.streakDays} days',
                label: 'Current Streak',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatTile(
                icon: Icons.bolt_rounded,
                color: Colors.indigo,
                value: '${state.earnedXp} XP',
                label: 'Earned Today',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _StatTile(
                icon: Icons.auto_awesome_rounded,
                color: Colors.amber.shade700,
                value: '${state.completedBriefCount}',
                label: 'Briefs Quizzed',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatTile(
                icon: Icons.bookmark_rounded,
                color: Colors.teal,
                value: '${state.savedBriefCount}',
                label: 'Saved for Review',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const Icon(Icons.ac_unit_rounded, color: Colors.lightBlue),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.streakProtected
                            ? 'Streak Protected'
                            : 'Streak Freeze (${state.streakFreezes} left)',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        state.streakProtected
                            ? 'Your ${state.streakDays}-day streak is safe today.'
                            : 'Save your streak on a busy day.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (!state.streakProtected)
                  FilledButton.tonal(
                    onPressed: state.streakFreezes > 0
                        ? state.useStreakFreeze
                        : null,
                    child: const Text('Activate'),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Daily Reminders (7 AM / 6 PM)'),
                subtitle: Text(
                  state.dueReviewBriefs.isEmpty
                      ? 'Notifies when a 3-day review is due • ${state.feedSyncLabel}'
                      : '${state.dueReviewBriefs.length} saved brief(s) ready for 3-day review (+35 XP)',
                ),
                value: state.remindersEnabled,
                onChanged: state.setRemindersEnabled,
              ),
              if (state.remindersEnabled && state.spotlightModel != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.lightbulb_outline_rounded,
                        size: 18,
                        color: Colors.amber,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Spotlight: ${state.spotlightModel!.title}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          final model = state.spotlightModel!;
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ModelReaderScreen(
                                model: model,
                                state: state,
                              ),
                            ),
                          );
                        },
                        child: const Text('Master (+25 XP)'),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Topic Balance',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        _TopicBalanceCard(breakdown: state.topicBreakdown),
        const SizedBox(height: 20),
        FilledButton.tonalIcon(
          onPressed: onTriggerReview,
          icon: const Icon(Icons.replay_rounded),
          label: const Text('Test Spaced Repetition Review (+35 XP)'),
        ),
        const SizedBox(height: 24),
        Text(
          'Daily XP Goal',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 30, label: Text('30 XP')),
            ButtonSegment(value: 60, label: Text('60 XP')),
            ButtonSegment(value: 100, label: Text('100 XP')),
          ],
          selected: {state.dailyGoalXp},
          onSelectionChanged: (values) => state.setDailyGoalXp(values.first),
        ),
      ],
    );
  }
}

class _TopicBalanceCard extends StatelessWidget {
  const _TopicBalanceCard({required this.breakdown});

  final Map<BriefCategory, int> breakdown;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = breakdown.values.fold<int>(0, (sum, v) => sum + v);

    if (total == 0) {
      return Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        child: const Padding(
          padding: EdgeInsets.all(14),
          child: Text('Complete a quick check or intuition guess to map your topics.'),
        ),
      );
    }

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            for (final entry in breakdown.entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          entry.key.label,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${((entry.value / total) * 100).round()}%',
                          style: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: entry.value / total,
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.14),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(label, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
