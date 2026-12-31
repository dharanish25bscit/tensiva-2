import 'package:material_ui/material_ui.dart';

import 'error_correction_screen.dart';
import 'fill_in_blank_screen.dart';
import 'matching_activity_screen.dart';
import 'speaking_practice_screen.dart';
import 'write_sentences_screen.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeExercise {
  const _PracticeExercise({
    required this.tenseLabel,
    required this.sentence,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String tenseLabel;
  final String sentence;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class _PracticeScreenState extends State<PracticeScreen> {
  static const _exercises = <_PracticeExercise>[
    _PracticeExercise(
      tenseLabel: 'Simple Present',
      sentence: 'She _____ to school every morning.',
      options: ['go', 'goes', 'going', 'went'],
      correctIndex: 1,
      explanation: 'Add -es to the base verb for singular third-person subjects (he/she/it).',
    ),
    _PracticeExercise(
      tenseLabel: 'Present Continuous',
      sentence: 'They _____ football in the park right now.',
      options: ['play', 'played', 'are playing', 'will play'],
      correctIndex: 2,
      explanation: 'Use am/is/are + verb-ing for actions happening right now.',
    ),
    _PracticeExercise(
      tenseLabel: 'Simple Past',
      sentence: 'I _____ my homework yesterday.',
      options: ['finish', 'finished', 'am finishing', 'will finish'],
      correctIndex: 1,
      explanation: 'Use the past verb (V2) for completed actions at a specific past time.',
    ),
    _PracticeExercise(
      tenseLabel: 'Present Perfect',
      sentence: 'We _____ in this city for five years.',
      options: ['live', 'lived', 'have lived', 'are living'],
      correctIndex: 2,
      explanation: 'Use have/has + past participle (V3) for actions continuing from past to present.',
    ),
    _PracticeExercise(
      tenseLabel: 'Simple Future',
      sentence: 'He _____ you tomorrow morning.',
      options: ['calls', 'called', 'will call', 'calling'],
      correctIndex: 2,
      explanation: 'Use will + base verb for future actions.',
    ),
  ];

  final Map<int, int> _selectedAnswers = {};

  int get _correctCount {
    var count = 0;
    for (final entry in _selectedAnswers.entries) {
      if (entry.value == _exercises[entry.key].correctIndex) {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final answered = _selectedAnswers.length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily Practice',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Complete today\'s 5 grammar exercises.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (answered > 0)
                TextButton.icon(
                  onPressed: () => setState(_selectedAnswers.clear),
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Reset'),
                ),
            ],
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
                Icon(Icons.local_fire_department_rounded, color: colors.onPrimaryContainer),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Progress: $answered / ${_exercises.length} answered • Score: $_correctCount',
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
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const FillInBlankScreen(),
                ),
              );
            },
            icon: const Icon(Icons.text_fields_rounded),
            label: const Text('Open Fill in the Blanks Exercise'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const ErrorCorrectionScreen(),
                ),
              );
            },
            icon: const Icon(Icons.spellcheck_rounded),
            label: const Text('Open Fix Tense Mistakes Exercise'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const MatchingActivityScreen(),
                ),
              );
            },
            icon: const Icon(Icons.compare_arrows_rounded),
            label: const Text('Open Tense Matching Activity'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const SpeakingPracticeScreen(),
                ),
              );
            },
            icon: const Icon(Icons.record_voice_over_outlined),
            label: const Text('Open Speaking Practice Section'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const WriteSentencesScreen(),
                ),
              );
            },
            icon: const Icon(Icons.create_outlined),
            label: const Text('Write Your Own Sentences'),
          ),
          const SizedBox(height: 18),
          for (var i = 0; i < _exercises.length; i++) ...[
            _buildExerciseCard(context, i, _exercises[i]),
            const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }

  Widget _buildExerciseCard(
    BuildContext context,
    int index,
    _PracticeExercise exercise,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final selected = _selectedAnswers[index];
    final isAnswered = selected != null;
    final isCorrect = isAnswered && selected == exercise.correctIndex;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Exercise ${index + 1} • ${exercise.tenseLabel}',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              exercise.sentence,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var optIndex = 0; optIndex < exercise.options.length; optIndex++)
                  ChoiceChip(
                    label: Text(exercise.options[optIndex]),
                    selected: selected == optIndex,
                    onSelected: (_) {
                      setState(() {
                        _selectedAnswers[index] = optIndex;
                      });
                    },
                  ),
              ],
            ),
            if (isAnswered) ...[
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isCorrect ? Icons.check_circle : Icons.cancel,
                    size: 18,
                    color: isCorrect ? Colors.green : colors.error,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      isCorrect
                          ? 'Correct! ${exercise.explanation}'
                          : 'Not quite. Answer: "${exercise.options[exercise.correctIndex]}". ${exercise.explanation}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        height: 1.35,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
