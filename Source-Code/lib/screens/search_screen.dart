import 'package:material_ui/material_ui.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchItem {
  const _SearchItem({
    required this.category,
    required this.title,
    required this.rule,
    required this.example,
  });

  final String category;
  final String title;
  final String rule;
  final String example;
}

class _SearchScreenState extends State<SearchScreen> {
  static const _allItems = <_SearchItem>[
    _SearchItem(
      category: 'Present',
      title: 'Simple Present',
      rule: 'Subject + Base Verb (+ s/es)',
      example: 'She reads a book every day.',
    ),
    _SearchItem(
      category: 'Present',
      title: 'Present Continuous',
      rule: 'Subject + am/is/are + Verb-ing',
      example: 'They are playing football now.',
    ),
    _SearchItem(
      category: 'Present',
      title: 'Present Perfect',
      rule: 'Subject + have/has + Past Participle (V3)',
      example: 'I have finished my homework.',
    ),
    _SearchItem(
      category: 'Present',
      title: 'Present Perfect Continuous',
      rule: 'Subject + have/has been + Verb-ing',
      example: 'It has been raining since morning.',
    ),
    _SearchItem(
      category: 'Past',
      title: 'Simple Past',
      rule: 'Subject + Past Verb (V2)',
      example: 'He visited his friend yesterday.',
    ),
    _SearchItem(
      category: 'Past',
      title: 'Past Continuous',
      rule: 'Subject + was/were + Verb-ing',
      example: 'I was reading when the phone rang.',
    ),
    _SearchItem(
      category: 'Past',
      title: 'Past Perfect',
      rule: 'Subject + had + Past Participle (V3)',
      example: 'The train had left when we arrived.',
    ),
    _SearchItem(
      category: 'Past',
      title: 'Past Perfect Continuous',
      rule: 'Subject + had been + Verb-ing',
      example: 'She had been waiting for a long time.',
    ),
    _SearchItem(
      category: 'Future',
      title: 'Simple Future',
      rule: 'Subject + will + Base Verb',
      example: 'We will visit the museum tomorrow.',
    ),
    _SearchItem(
      category: 'Future',
      title: 'Future Continuous',
      rule: 'Subject + will be + Verb-ing',
      example: 'I will be studying at 8 PM tonight.',
    ),
    _SearchItem(
      category: 'Future',
      title: 'Future Perfect',
      rule: 'Subject + will have + Past Participle (V3)',
      example: 'I will have finished my project by Friday.',
    ),
    _SearchItem(
      category: 'Future',
      title: 'Future Perfect Continuous',
      rule: 'Subject + will have been + Verb-ing',
      example: 'By June, I will have been learning English for a year.',
    ),
    _SearchItem(
      category: 'Formation',
      title: 'Positive Sentences',
      rule: 'Subject + Helping Verb (if needed) + Main Verb + Object',
      example: 'He finished his project yesterday.',
    ),
    _SearchItem(
      category: 'Formation',
      title: 'Negative Sentences',
      rule: 'Subject + Helping Verb + not + Main Verb + Object',
      example: 'She does not read a book every day.',
    ),
    _SearchItem(
      category: 'Formation',
      title: 'Question Formation',
      rule: '(Wh-word) + Helping Verb + Subject + Main Verb + Object?',
      example: 'Does she read a book every day?',
    ),
  ];

  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<_SearchItem> get _filteredItems {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _allItems;
    return _allItems.where((item) {
      return item.title.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q) ||
          item.rule.toLowerCase().contains(q) ||
          item.example.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final results = _filteredItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Tenses & Rules'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search tense, rule, or example...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(14)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '${results.length} result${results.length == 1 ? '' : 's'} found',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 10),
            for (final item in results) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.category.toUpperCase(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.primary,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Rule: ${item.rule}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Example: "${item.example}"',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontStyle: FontStyle.italic,
                          color: colors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}
