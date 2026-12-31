import 'package:material_ui/material_ui.dart';

import 'random_quiz_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _McqQuestion {
  const _McqQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
}

class _QuizScreenState extends State<QuizScreen> {
  static const _questions = <_McqQuestion>[
    _McqQuestion(
      question: 'Which sentence is in the Simple Present tense?',
      options: [
        'She is reading a book.',
        'She reads a book every day.',
        'She read a book yesterday.',
        'She will read a book tomorrow.',
      ],
      correctIndex: 1,
    ),
    _McqQuestion(
      question: 'Choose the correct Past Continuous sentence:',
      options: [
        'They were playing cricket at 5 PM.',
        'They played cricket yesterday.',
        'They have played cricket.',
        'They are playing cricket now.',
      ],
      correctIndex: 0,
    ),
    _McqQuestion(
      question: 'Which sentence uses the Present Perfect tense?',
      options: [
        'I finished my work.',
        'I am finishing my work.',
        'I have finished my work.',
        'I will finish my work.',
      ],
      correctIndex: 2,
    ),
    _McqQuestion(
      question: 'Fill in the blank: By next year, she _____ her degree.',
      options: [
        'completes',
        'completed',
        'is completing',
        'will have completed',
      ],
      correctIndex: 3,
    ),
    _McqQuestion(
      question: 'Which helping verb is used for Simple Past questions?',
      options: [
        'Do',
        'Does',
        'Did',
        'Have',
      ],
      correctIndex: 2,
    ),
  ];

  final Map<int, int> _answers = {};
  bool _submitted = false;

  int get _score {
    var total = 0;
    for (final entry in _answers.entries) {
      if (entry.value == _questions[entry.key].correctIndex) {
        total++;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Text(
            'Tense Quiz (MCQ)',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Choose one of the 4 options for each question.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const RandomQuizScreen(),
                ),
              );
            },
            icon: const Icon(Icons.shuffle_rounded),
            label: const Text('Generate Random Tense Questions'),
          ),
          if (_submitted) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Icon(Icons.emoji_events_outlined, color: colors.onPrimaryContainer, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Marks: $_score / ${_questions.length} (${((_score / _questions.length) * 100).round()}%)',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _score == _questions.length
                              ? 'Excellent work! All answers are correct.'
                              : 'Review the correct answers shown below each question.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 18),
          for (var i = 0; i < _questions.length; i++) ...[
            _buildQuestionCard(context, i, _questions[i]),
            const SizedBox(height: 14),
          ],
          const SizedBox(height: 6),
          FilledButton(
            onPressed: _submitted
                ? () {
                    setState(() {
                      _answers.clear();
                      _submitted = false;
                    });
                  }
                : (_answers.length == _questions.length
                    ? () => setState(() => _submitted = true)
                    : null),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(_submitted ? 'Retake Quiz' : 'Submit Quiz'),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(BuildContext context, int index, _McqQuestion q) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final selected = _answers[index];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${index + 1}',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              q.question,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            for (var opt = 0; opt < q.options.length; opt++)
              RadioListTile<int>(
                contentPadding: EdgeInsets.zero,
                dense: true,
                value: opt,
                groupValue: selected,
                onChanged: _submitted
                    ? null
                    : (value) {
                        if (value != null) {
                          setState(() => _answers[index] = value);
                        }
                      },
                title: Text(
                  '${String.fromCharCode(65 + opt)}. ${q.options[opt]}',
                  style: TextStyle(
                    fontWeight: _submitted && opt == q.correctIndex
                        ? FontWeight.w700
                        : FontWeight.normal,
                    color: _submitted && opt == q.correctIndex
                        ? Colors.green.shade700
                        : (_submitted && selected == opt && opt != q.correctIndex
                            ? colors.error
                            : null),
                  ),
                ),
              ),
            if (_submitted) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: selected == q.correctIndex
                      ? Colors.green.withValues(alpha: 0.12)
                      : colors.errorContainer.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  selected == q.correctIndex
                      ? 'Correct! (${String.fromCharCode(65 + q.correctIndex)}. ${q.options[q.correctIndex]})'
                      : 'Correct Answer: ${String.fromCharCode(65 + q.correctIndex)}. ${q.options[q.correctIndex]}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: selected == q.correctIndex
                        ? Colors.green.shade800
                        : colors.onErrorContainer,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
