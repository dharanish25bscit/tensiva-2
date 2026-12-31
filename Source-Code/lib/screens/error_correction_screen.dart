import 'package:material_ui/material_ui.dart';

class ErrorCorrectionScreen extends StatefulWidget {
  const ErrorCorrectionScreen({super.key});

  @override
  State<ErrorCorrectionScreen> createState() => _ErrorCorrectionScreenState();
}

class _ErrorItem {
  const _ErrorItem({
    required this.tenseLabel,
    required this.incorrectSentence,
    required this.correctedSentence,
    required this.explanation,
  });

  final String tenseLabel;
  final String incorrectSentence;
  final String correctedSentence;
  final String explanation;
}

class _ErrorCorrectionScreenState extends State<ErrorCorrectionScreen> {
  static const _items = <_ErrorItem>[
    _ErrorItem(
      tenseLabel: 'Simple Present',
      incorrectSentence: 'She go to school every day.',
      correctedSentence: 'She goes to school every day.',
      explanation: 'Use "goes" for third-person singular subjects (he/she/it).',
    ),
    _ErrorItem(
      tenseLabel: 'Simple Past',
      incorrectSentence: 'He buyed a new phone yesterday.',
      correctedSentence: 'He bought a new phone yesterday.',
      explanation: '"Buy" is an irregular verb; its past form is "bought".',
    ),
    _ErrorItem(
      tenseLabel: 'Present Continuous',
      incorrectSentence: 'They is playing football now.',
      correctedSentence: 'They are playing football now.',
      explanation: 'Use "are" with plural subjects like "they".',
    ),
    _ErrorItem(
      tenseLabel: 'Present Perfect',
      incorrectSentence: 'I have saw that movie before.',
      correctedSentence: 'I have seen that movie before.',
      explanation: 'Use the past participle (V3) "seen" after "have".',
    ),
    _ErrorItem(
      tenseLabel: 'Simple Future',
      incorrectSentence: 'We will goes to the park tomorrow.',
      correctedSentence: 'We will go to the park tomorrow.',
      explanation: 'Always use the base verb after "will".',
    ),
  ];

  late final List<TextEditingController> _controllers;
  final Set<int> _checkedIndices = {};

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      _items.length,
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

  String _normalize(String text) {
    return text.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }

  bool _isCorrect(int index) {
    return _normalize(_controllers[index].text) ==
        _normalize(_items[index].correctedSentence);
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
    final allChecked = _checkedIndices.length == _items.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fix Tense Mistakes'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Identify & Correct Mistakes',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Rewrite each sentence and tap Check for immediate feedback and explanation.',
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
                      'Score: $_score / ${_items.length} (${_checkedIndices.length} checked)',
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
            for (var i = 0; i < _items.length; i++) ...[
              _buildItemCard(context, i, _items[i]),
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
                    for (var i = 0; i < _items.length; i++) {
                      _checkedIndices.add(i);
                    }
                  });
                }
              },
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(allChecked ? 'Try Again' : 'Check All Corrections'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemCard(BuildContext context, int index, _ErrorItem item) {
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
              'Mistake ${index + 1} • ${item.tenseLabel}',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.error,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.incorrectSentence,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.lineThrough,
                decorationColor: colors.error,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controllers[index],
              enabled: !isChecked,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _checkSingle(index),
              decoration: const InputDecoration(
                labelText: 'Type the corrected sentence',
                border: OutlineInputBorder(),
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
                            ? 'Correct! ${item.explanation}'
                            : 'Correction: "${item.correctedSentence}"\n${item.explanation}',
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
