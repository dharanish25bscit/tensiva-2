import 'package:material_ui/material_ui.dart';

class PresentTensesScreen extends StatelessWidget {
  const PresentTensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Present Tenses'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Master the 4 Present Tenses',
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
            const _PresentTenseCard(
              title: 'Simple Present',
              formula: 'Subject + Base Verb (+ s/es)',
              usage: 'Used for habits, daily routines, and general facts.',
              examples: [
                'I read every morning.',
                'She works at a bank.',
                'Water boils at 100°C.',
              ],
            ),
            const SizedBox(height: 14),
            const _PresentTenseCard(
              title: 'Present Continuous',
              formula: 'Subject + am/is/are + Verb-ing',
              usage: 'Used for actions happening right now or around now.',
              examples: [
                'I am studying English right now.',
                'He is playing football.',
                'They are watching a movie.',
              ],
            ),
            const SizedBox(height: 14),
            const _PresentTenseCard(
              title: 'Present Perfect',
              formula: 'Subject + have/has + Past Participle (V3)',
              usage: 'Used for past actions with a result or connection to the present.',
              examples: [
                'I have finished my homework.',
                'She has visited London.',
                'We have lived here for five years.',
              ],
            ),
            const SizedBox(height: 14),
            const _PresentTenseCard(
              title: 'Present Perfect Continuous',
              formula: 'Subject + have/has been + Verb-ing',
              usage: 'Used for actions that started in the past and are still continuing now.',
              examples: [
                'I have been reading for two hours.',
                'It has been raining since morning.',
                'They have been waiting at the station.',
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PresentTenseCard extends StatelessWidget {
  const _PresentTenseCard({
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
