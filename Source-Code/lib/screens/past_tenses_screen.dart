import 'package:material_ui/material_ui.dart';

class PastTensesScreen extends StatelessWidget {
  const PastTensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Past Tenses'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Master the 4 Past Tenses',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Learn the structure, usage, and simple examples for each form.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            const _PastTenseCard(
              title: 'Simple Past',
              formula: 'Subject + Past Verb (V2)',
              usage: 'Used for completed actions at a specific time in the past.',
              examples: [
                'I visited my friend yesterday.',
                'She cooked dinner last night.',
                'They watched a movie on Sunday.',
              ],
            ),
            const SizedBox(height: 14),
            const _PastTenseCard(
              title: 'Past Continuous',
              formula: 'Subject + was/were + Verb-ing',
              usage: 'Used for ongoing actions that were happening at a past moment.',
              examples: [
                'I was reading when the phone rang.',
                'She was walking to school at 8 AM.',
                'They were playing football all evening.',
              ],
            ),
            const SizedBox(height: 14),
            const _PastTenseCard(
              title: 'Past Perfect',
              formula: 'Subject + had + Past Participle (V3)',
              usage: 'Used for an action completed before another past action.',
              examples: [
                'I had finished my homework before dinner.',
                'The train had left when we arrived.',
                'She had already seen that film.',
              ],
            ),
            const SizedBox(height: 14),
            const _PastTenseCard(
              title: 'Past Perfect Continuous',
              formula: 'Subject + had been + Verb-ing',
              usage: 'Used for an ongoing action that started and continued up to another past time.',
              examples: [
                'I had been studying for two hours before the power went out.',
                'She had been waiting for a long time.',
                'It had been raining all night.',
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PastTenseCard extends StatelessWidget {
  const _PastTenseCard({
    required this.title,
    required this.formula,
    required this.usage,
    required this.examples,
  });

  final String title;
  final String formula;
  final String usage;
  final List<String> examples;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                formula,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              usage,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            for (final example in examples)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_outline, size: 18, color: colors.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        example,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.35),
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
