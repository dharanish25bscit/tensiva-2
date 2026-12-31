import 'dart:math';

import 'package:material_ui/material_ui.dart';

class RandomQuizScreen extends StatefulWidget {
  const RandomQuizScreen({super.key});

  @override
  State<RandomQuizScreen> createState() => _RandomQuizScreenState();
}

class _RandomQuestion {
  const _RandomQuestion({
    required this.topic,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String topic;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class _RandomQuizScreenState extends State<RandomQuizScreen> {
  static const _questionPool = <_RandomQuestion>[
    _RandomQuestion(
      topic: 'Simple Present',
      question: 'My brother _____ cricket every Sunday.',
      options: ['play', 'plays', 'played', 'playing'],
      correctIndex: 1,
      explanation: 'Third-person singular subjects (he/she/it) take -s in Simple Present.',
    ),
    _RandomQuestion(
      topic: 'Present Continuous',
      question: 'Listen! Someone _____ at the door.',
      options: ['knocks', 'knocked', 'is knocking', 'has knocked'],
      correctIndex: 2,
      explanation: 'Use am/is/are + verb-ing for actions happening right now.',
    ),
    _RandomQuestion(
      topic: 'Present Perfect',
      question: 'She _____ never _____ to Japan.',
      options: ['has / been', 'have / been', 'is / being', 'was / been'],
      correctIndex: 0,
      explanation: 'Use "has" + past participle (V3) with "she".',
    ),
    _RandomQuestion(
      topic: 'Present Perfect Continuous',
      question: 'It _____ since early morning.',
      options: ['rains', 'rained', 'has been raining', 'will rain'],
      correctIndex: 2,
      explanation: 'Use has/have been + verb-ing with "since" to show ongoing duration.',
    ),
    _RandomQuestion(
      topic: 'Simple Past',
      question: 'They _____ a new car two days ago.',
      options: ['buy', 'buys', 'bought', 'have bought'],
      correctIndex: 2,
      explanation: 'Use the past verb (V2) "bought" with specific past times like "ago".',
    ),
    _RandomQuestion(
      topic: 'Past Continuous',
      question: 'While I _____ dinner, the lights went out.',
      options: ['cook', 'was cooking', 'cooked', 'am cooking'],
      correctIndex: 1,
      explanation: 'Use was/were + verb-ing for an ongoing past action interrupted by another.',
    ),
    _RandomQuestion(
      topic: 'Past Perfect',
      question: 'By the time we arrived, the movie _____ already _____.',
      options: ['has / started', 'had / started', 'was / starting', 'will / start'],
      correctIndex: 1,
      explanation: 'Use "had" + V3 for an action finished before another past event.',
    ),
    _RandomQuestion(
      topic: 'Past Perfect Continuous',
      question: 'He was tired because he _____ for three hours.',
      options: ['runs', 'ran', 'had been running', 'is running'],
      correctIndex: 2,
      explanation: 'Use had been + verb-ing to emphasize duration before a past point.',
    ),
    _RandomQuestion(
      topic: 'Simple Future',
      question: 'Don\'t worry, I _____ you tomorrow.',
      options: ['help', 'helped', 'will help', 'helping'],
      correctIndex: 2,
      explanation: 'Use "will" + base verb for promises and future decisions.',
    ),
    _RandomQuestion(
      topic: 'Future Continuous',
      question: 'This time tomorrow, we _____ to Mumbai.',
      options: ['fly', 'flew', 'will be flying', 'have flown'],
      correctIndex: 2,
      explanation: 'Use will be + verb-ing for actions in progress at a future time.',
    ),
    _RandomQuestion(
      topic: 'Future Perfect',
      question: 'By Friday, I _____ my assignment.',
      options: ['finish', 'finished', 'will have finished', 'am finishing'],
      correctIndex: 2,
      explanation: 'Use will have + V3 for actions completed before a future deadline.',
    ),
    _RandomQuestion(
      topic: 'Future Perfect Continuous',
      question: 'By next month, she _____ here for five years.',
      options: [
        'works',
        'worked',
        'will have been working',
        'is working',
      ],
      correctIndex: 2,
      explanation: 'Use will have been + verb-ing for duration up to a future point.',
    ),
    _RandomQuestion(
      topic: 'Question Formation',
      question: '_____ you finish the report yesterday?',
      options: ['Do', 'Does', 'Did', 'Have'],
      correctIndex: 2,
      explanation: 'Use "Did" + subject + base verb for Simple Past questions.',
    ),
    _RandomQuestion(
      topic: 'Negative Sentences',
      question: 'He _____ like spicy food.',
      options: ['do not', 'does not', 'is not', 'did not'],
      correctIndex: 1,
      explanation: 'Use "does not" (doesn\'t) + base verb for he/she/it in Simple Present.',
    ),
  ];

  final _random = Random();
  late List<_RandomQuestion> _currentSet;
  final Map<int, int> _selectedAnswers = {};

  @override
  void initState() {
    super.initState();
    _generateNewSet();
  }

  void _generateNewSet() {
    final copy = List<_RandomQuestion>.from(_questionPool)..shuffle(_random);
    setState(() {
      _currentSet = copy.take(5).toList();
      _selectedAnswers.clear();
    });
  }

  int get _score {
    var total = 0;
    for (final entry in _selectedAnswers.entries) {
      if (entry.value == _currentSet[entry.key].correctIndex) {
        total++;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final answered = _selectedAnswers.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Tense Generator'),
        actions: [
          IconButton(
            onPressed: _generateNewSet,
            icon: const Icon(Icons.shuffle_rounded),
            tooltip: 'Generate New Questions',
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Mixed Tense Challenge',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '5 random questions drawn from ${_questionPool.length} topics across all tenses.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Icon(Icons.casino_outlined, color: colors.onPrimaryContainer),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Answered: $answered / ${_currentSet.length} • Marks: $_score',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            for (var i = 0; i < _currentSet.length; i++) ...[
              _buildQuestionCard(context, i, _currentSet[i]),
              const SizedBox(height: 14),
            ],
            const SizedBox(height: 6),
            FilledButton.icon(
              onPressed: _generateNewSet,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.shuffle_rounded),
              label: const Text('Generate New Random Questions'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionCard(
    BuildContext context,
    int index,
    _RandomQuestion q,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final selected = _selectedAnswers[index];
    final isAnswered = selected != null;
    final isCorrect = isAnswered && selected == q.correctIndex;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${index + 1} • ${q.topic}',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              q.question,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var opt = 0; opt < q.options.length; opt++)
                  ChoiceChip(
                    label: Text(q.options[opt]),
                    selected: selected == opt,
                    onSelected: (_) {
                      setState(() => _selectedAnswers[index] = opt);
                    },
                  ),
              ],
            ),
            if (isAnswered) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isCorrect
                      ? Colors.green.withValues(alpha: 0.12)
                      : colors.errorContainer.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      isCorrect ? Icons.check_circle : Icons.cancel,
                      size: 18,
                      color: isCorrect ? Colors.green.shade700 : colors.error,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        isCorrect
                            ? 'Correct! ${q.explanation}'
                            : 'Answer: "${q.options[q.correctIndex]}"\n${q.explanation}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          height: 1.35,
                          fontWeight: FontWeight.w600,
                          color: isCorrect
                              ? Colors.green.shade800
                              : colors.onErrorContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
