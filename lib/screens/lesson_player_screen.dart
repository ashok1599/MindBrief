import 'package:flutter/material.dart';
import 'package:bitewise/models/lesson.dart';
import 'package:bitewise/state/learning_state.dart';

/// Interactive card-by-card lesson reader followed by a quick knowledge check.
class LessonPlayerScreen extends StatefulWidget {
  const LessonPlayerScreen({
    super.key,
    required this.lesson,
    required this.state,
  });

  final MicroLesson lesson;
  final LearningState state;

  @override
  State<LessonPlayerScreen> createState() => _LessonPlayerScreenState();
}

class _LessonPlayerScreenState extends State<LessonPlayerScreen> {
  int _stepIndex = 0;
  int? _selectedOption;
  bool _submittedQuiz = false;

  int get _totalSteps => widget.lesson.cards.length + 1;
  bool get _isQuizStep => _stepIndex == widget.lesson.cards.length;

  void _nextStep() {
    if (_stepIndex < _totalSteps - 1) {
      setState(() => _stepIndex += 1);
    }
  }

  void _previousStep() {
    if (_stepIndex > 0) {
      setState(() => _stepIndex -= 1);
    }
  }

  void _submitQuiz() {
    if (_selectedOption == null) return;
    setState(() => _submittedQuiz = true);
    widget.state.completeLesson(widget.lesson);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final category = widget.lesson.category;
    final progress = (_stepIndex + 1) / _totalSteps;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson.title),
        actions: [
          AnimatedBuilder(
            animation: widget.state,
            builder: (context, _) {
              final saved = widget.state.isBookmarked(widget.lesson.id);
              return IconButton(
                tooltip: saved ? 'Remove bookmark' : 'Save lesson',
                icon: Icon(
                  saved ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
                ),
                onPressed: () => widget.state.toggleBookmark(widget.lesson.id),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Chip(
                    avatar: Icon(category.icon, size: 16, color: category.color),
                    label: Text(category.label),
                    visualDensity: VisualDensity.compact,
                  ),
                  const Spacer(),
                  Text(
                    _isQuizStep
                        ? 'Quick Check'
                        : 'Card ${_stepIndex + 1} of ${widget.lesson.cards.length}',
                    style: theme.textTheme.labelLarge,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  color: category.color,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: _isQuizStep
                    ? _buildQuizView(theme, category.color)
                    : _buildCardView(theme, category.color),
              ),
              const SizedBox(height: 16),
              _buildBottomControls(category.color),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardView(ThemeData theme, Color accentColor) {
    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: accentColor.withOpacity(0.25)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: accentColor.withOpacity(0.14),
                  child: Text(
                    '${_stepIndex + 1}',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  widget.lesson.cards[_stepIndex],
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuizView(ThemeData theme, Color accentColor) {
    final quiz = widget.lesson.quiz;
    final isCorrect = _selectedOption == quiz.correctIndex;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            quiz.question,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          for (var i = 0; i < quiz.options.length; i++) ...[
            _QuizOptionTile(
              label: quiz.options[i],
              selected: _selectedOption == i,
              submitted: _submittedQuiz,
              isCorrectOption: i == quiz.correctIndex,
              accentColor: accentColor,
              onTap: _submittedQuiz
                  ? null
                  : () => setState(() => _selectedOption = i),
            ),
            const SizedBox(height: 12),
          ],
          if (_submittedQuiz) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: (isCorrect ? Colors.green : Colors.orange)
                    .withOpacity(0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isCorrect
                        ? 'Spot on! +${widget.lesson.xpReward} XP'
                        : 'Good try! +${widget.lesson.xpReward} XP earned',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isCorrect ? Colors.green.shade800 : Colors.orange.shade900,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(quiz.explanation, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBottomControls(Color accentColor) {
    if (_isQuizStep) {
      return Row(
        children: [
          OutlinedButton.icon(
            onPressed: _previousStep,
            icon: const Icon(Icons.arrow_back_rounded),
            label: const Text('Back'),
          ),
          const Spacer(),
          if (!_submittedQuiz)
            FilledButton(
              onPressed: _selectedOption == null ? null : _submitQuiz,
              style: FilledButton.styleFrom(backgroundColor: accentColor),
              child: const Text('Check Answer'),
            )
          else
            FilledButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              style: FilledButton.styleFrom(backgroundColor: accentColor),
              icon: const Icon(Icons.check_rounded),
              label: const Text('Done'),
            ),
        ],
      );
    }

    return Row(
      children: [
        if (_stepIndex > 0)
          OutlinedButton.icon(
            onPressed: _previousStep,
            icon: const Icon(Icons.arrow_back_rounded),
            label: const Text('Back'),
          )
        else
          const SizedBox.shrink(),
        const Spacer(),
        FilledButton.icon(
          onPressed: _nextStep,
          style: FilledButton.styleFrom(backgroundColor: accentColor),
          icon: Icon(
            _stepIndex == widget.lesson.cards.length - 1
                ? Icons.quiz_rounded
                : Icons.arrow_forward_rounded,
          ),
          label: Text(
            _stepIndex == widget.lesson.cards.length - 1
                ? 'Take Quiz'
                : 'Next',
          ),
        ),
      ],
    );
  }
}

class _QuizOptionTile extends StatelessWidget {
  const _QuizOptionTile({
    required this.label,
    required this.selected,
    required this.submitted,
    required this.isCorrectOption,
    required this.accentColor,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool submitted;
  final bool isCorrectOption;
  final Color accentColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color borderColor = theme.colorScheme.outlineVariant;
    Color? fillColor;

    if (submitted) {
      if (isCorrectOption) {
        borderColor = Colors.green;
        fillColor = Colors.green.withOpacity(0.1);
      } else if (selected) {
        borderColor = Colors.red;
        fillColor = Colors.red.withOpacity(0.08);
      }
    } else if (selected) {
      borderColor = accentColor;
      fillColor = accentColor.withOpacity(0.1);
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: selected ? 1.8 : 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: theme.textTheme.bodyLarge),
            ),
            if (submitted && isCorrectOption)
              const Icon(Icons.check_circle_rounded, color: Colors.green)
            else if (submitted && selected && !isCorrectOption)
              const Icon(Icons.cancel_rounded, color: Colors.red),
          ],
        ),
      ),
    );
  }
}
