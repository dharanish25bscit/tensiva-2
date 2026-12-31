import 'package:material_ui/material_ui.dart';

class MatchingActivityScreen extends StatefulWidget {
  const MatchingActivityScreen({super.key});

  @override
  State<MatchingActivityScreen> createState() => _MatchingActivityScreenState();
}

class _MatchItem {
  const _MatchItem({
    required this.tenseName,
    required this.rule,
    required this.example,
  });

  final String tenseName;
  final String rule;
  final String example;
}

class _MatchingActivityScreenState extends State<MatchingActivityScreen> {
  static const _items = <_MatchItem>[
    _MatchItem(
      tenseName: 'Simple Present',
      rule: 'Subject + Base Verb (+ s/es)',
      example: 'She walks to school every day.',
    ),
    _MatchItem(
      tenseName: 'Present Continuous',
      rule: 'Subject + am/is/are + Verb-ing',
      example: 'They are playing football now.',
    ),
    _MatchItem(
      tenseName: 'Simple Past',
      rule: 'Subject + Past Verb (V2)',
      example: 'He finished his homework yesterday.',
    ),
    _MatchItem(
      tenseName: 'Present Perfect',
      rule: 'Subject + have/has + Past Participle (V3)',
      example: 'I have already eaten lunch.',
    ),
    _MatchItem(
      tenseName: 'Simple Future',
      rule: 'Subject + will + Base Verb',
      example: 'We will visit the park tomorrow.',
    ),
  ];

  // Shuffled option lists for matching
  late final List<String> _ruleOptions;
  late final List<String> _exampleOptions;
  final Map<int, String> _selectedRules = {};
  final Map<int, String> _selectedExamples = {};
  bool _checked = false;

  @override
  void initState() {
    super.initState();
    _ruleOptions = [
      _items[2].rule,
      _items[4].rule,
      _items[0].rule,
      _items[3].rule,
      _items[1].rule,
    ];
    _exampleOptions = [
      _items[3].example,
      _items[1].example,
      _items[4].example,
      _items[0].example,
      _items[2].example,
    ];
  }

  int get _score {
    var total = 0;
    for (var i = 0; i < _items.length; i++) {
      if (_selectedRules[i] == _items[i].rule) total++;
      if (_selectedExamples[i] == _items[i].example) total++;
    }
    return total;
  }

  bool get _allSelected =>
      _selectedRules.length == _items.length &&
      _selectedExamples.length == _items.length;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final maxScore = _items.length * 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tense Matching Activity'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Match Tenses, Rules & Examples',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'For each tense name, select its matching rule and example sentence.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            if (_checked) ...[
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
                      'Score: $_score / $maxScore matches',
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
              _buildMatchCard(context, i, _items[i]),
              const SizedBox(height: 14),
            ],
            const SizedBox(height: 6),
            FilledButton(
              onPressed: _checked
                  ? () {
                      setState(() {
                        _selectedRules.clear();
                        _selectedExamples.clear();
                        _checked = false;
                      });
                    }
                  : (_allSelected
                      ? () => setState(() => _checked = true)
                      : null),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(_checked ? 'Try Again' : 'Check Matches'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchCard(BuildContext context, int index, _MatchItem item) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final ruleCorrect = _checked && _selectedRules[index] == item.rule;
    final exampleCorrect = _checked && _selectedExamples[index] == item.example;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.tenseName,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedRules[index],
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Match Rule',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final rule in _ruleOptions)
                  DropdownMenuItem(value: rule, child: Text(rule)),
              ],
              onChanged: _checked
                  ? null
                  : (value) {
                      if (value != null) {
                        setState(() => _selectedRules[index] = value);
                      }
                    },
            ),
            if (_checked) ...[
              const SizedBox(height: 6),
              Text(
                ruleCorrect ? 'Rule: Correct!' : 'Rule: ${item.rule}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: ruleCorrect ? Colors.green.shade700 : colors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedExamples[index],
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Match Example',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final ex in _exampleOptions)
                  DropdownMenuItem(value: ex, child: Text(ex)),
              ],
              onChanged: _checked
                  ? null
                  : (value) {
                      if (value != null) {
                        setState(() => _selectedExamples[index] = value);
                      }
                    },
            ),
            if (_checked) ...[
              const SizedBox(height: 6),
              Text(
                exampleCorrect ? 'Example: Correct!' : 'Example: ${item.example}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: exampleCorrect ? Colors.green.shade700 : colors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
