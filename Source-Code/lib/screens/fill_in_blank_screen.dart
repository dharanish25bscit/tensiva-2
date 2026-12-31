import 'package:material_ui/material_ui.dart';

class FillInBlankScreen extends StatefulWidget {
  const FillInBlankScreen({super.key});

  @override
  State<FillInBlankScreen> createState() => _FillInBlankScreenState();
}

class _BlankQuestion {
  const _BlankQuestion({
    required this.tenseLabel,
    required this.prompt,
    required this.hint,
    required this.answer,
    required this.explanation,
  });

  final String tenseLabel;
  final String prompt;
  final String hint;
  final String answer;
  final String explanation;
}

class _FillInBlankScreenState extends State<FillInBlankScreen> {
  static const _questions = <_BlankQuestion>[
    _BlankQuestion(
      tenseLabel: 'Simple Present',
      prompt: 'The sun _____ in the east.',
      hint: 'rise',
      answer: 'rises',
      explanation: 'Add -s to the base verb for singular third-person subjects like "The sun".',
    ),
    _BlankQuestion(
      tenseLabel: 'Present Continuous',
      prompt: 'I _____ a letter right now.',
      hint: 'am + write',
      answer: 'am writing',
      explanation: 'Use am/is/are + verb-ing for actions happening right now; drop the final "e".',
    ),
    _BlankQuestion(
      tenseLabel: 'Simple Past',
      prompt: 'She _____ to the market yesterday.',
      hint: 'go',
      answer: 'went',
      explanation: '"Go" is an irregular verb; its Simple Past (V2) form is "went".',
    ),
    _BlankQuestion(
      tenseLabel: 'Present Perfect',
      prompt: 'They _____ their homework already.',
      hint: 'have + finish',
      answer: 'have finished',
      explanation: 'Use "have" + past participle (V3) with plural subjects like "they".',
    ),
    _BlankQuestion(
      tenseLabel: 'Simple Future',
      prompt: 'We _____ you next Monday.',
      hint: 'will + meet',
      answer: 'will meet',
      explanation: 'Use "will" + base verb to talk about future actions.',
    ),
  ];

  late final List<TextEditingController> _controllers;
  final Set<int> _checkedIndices = {};

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      _questions.length,
      (_) => TextEditingController(),
    );
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  bool _isCorrect(int index) {
    final input = _controllers[index].text.trim().toLowerCase();
    return input == _questions[index].answer.toLowerCase();
  }

  int get _score {
    var count = 0;
    for (final i in _checkedIndices) {
      if (_isCorrect(i)) count++;
    }
    return count;
  }

  void _checkSingle(int index) {
    setState(() => _checkedIndices.add(index));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final allChecked = _checkedIndices.length == _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fill in the Blanks'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Test Your Tense Knowledge',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Type the correct verb form and tap Check for immediate feedback.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            if (_checkedIndices.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(Icons.fact_check_outlined, color: colors.onPrimaryContainer),
                    const SizedBox(width: 12),
                    Text(
                      'Score: $_score / ${_questions.length} (${_checkedIndices.length} checked)',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colors.onPrimaryContainer,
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
              onPressed: () {
                if (allChecked) {
                  setState(() {
                    for (final c in _controllers) {
                      c.clear();
                    }
                    _checkedIndices.clear();
                  });
                } else {
                  setState(() {
                    for (var i = 0; i < _questions.length; i++) {
                      _checkedIndices.add(i);
                    }
                  });
                }
              },
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(allChecked ? 'Try Again' : 'Check All Answers'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionCard(
    BuildContext context,
    int index,
    _BlankQuestion q,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isChecked = _checkedIndices.contains(index);
    final correct = isChecked && _isCorrect(index);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${index + 1} • ${q.tenseLabel}',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              q.prompt,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controllers[index],
              enabled: !isChecked,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _checkSingle(index),
              decoration: InputDecoration(
                labelText: 'Hint: (${q.hint})',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            if (!isChecked)
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.tonal(
                  onPressed: () => _checkSingle(index),
                  child: const Text('Check'),
                ),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: correct
                      ? Colors.green.withValues(alpha: 0.12)
                      : colors.errorContainer.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      correct ? Icons.check_circle : Icons.cancel,
                      size: 18,
                      color: correct ? Colors.green.shade700 : colors.error,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        correct
                            ? 'Correct! ${q.explanation}'
                            : 'Correct answer: "${q.answer}"\n${q.explanation}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          height: 1.35,
                          fontWeight: FontWeight.w600,
                          color: correct
                              ? Colors.green.shade800
                              : colors.onErrorContainer,
                        ),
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
