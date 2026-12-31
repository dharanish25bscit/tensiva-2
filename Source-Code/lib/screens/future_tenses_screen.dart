import 'package:material_ui/material_ui.dart';

class FutureTensesScreen extends StatelessWidget {
  const FutureTensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Future Tenses'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Master the 4 Future Tenses',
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
            const _FutureTenseCard(
              title: 'Simple Future',
              formula: 'Subject + will + Base Verb',
              usage: 'Used for actions, decisions, or predictions about the future.',
              examples: [
                'I will call you tomorrow.',
                'She will visit her parents next week.',
                'It will rain this evening.',
              ],
            ),
            const SizedBox(height: 14),
            const _FutureTenseCard(
              title: 'Future Continuous',
              formula: 'Subject + will be + Verb-ing',
              usage: 'Used for ongoing actions that will be happening at a future time.',
              examples: [
                'I will be studying at 8 PM tonight.',
                'He will be traveling to Delhi tomorrow.',
                'They will be waiting at the gate.',
              ],
            ),
            const SizedBox(height: 14),
            const _FutureTenseCard(
              title: 'Future Perfect',
              formula: 'Subject + will have + Past Participle (V3)',
              usage: 'Used for an action that will be completed before a specific future time.',
              examples: [
                'I will have finished my project by Friday.',
                'She will have graduated by next year.',
                'They will have arrived before sunset.',
              ],
            ),
            const SizedBox(height: 14),
            const _FutureTenseCard(
              title: 'Future Perfect Continuous',
              formula: 'Subject + will have been + Verb-ing',
              usage: 'Used to show how long an ongoing action will have lasted at a future time.',
              examples: [
                'By June, I will have been learning English for a year.',
                'She will have been working here for five years next month.',
                'They will have been driving for six hours by noon.',
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FutureTenseCard extends StatelessWidget {
  const _FutureTenseCard({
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
