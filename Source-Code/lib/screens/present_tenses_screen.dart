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
              'Definition, structure, rules, and examples for each form.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            const _PresentTenseCard(
              title: 'Simple Present',
              definition: 'Describes habits, daily routines, repeated actions, and universal truths.',
              structure: 'Subject + Base Verb (+ s/es)',
              rules: [
                'Add -s or -es to the verb for he, she, it, or singular subjects.',
                'Use do/does for questions and negatives (do not / does not).',
                'Often used with words like always, usually, every day, and often.',
              ],
              examples: [
                'I read every morning.',
                'She works at a bank.',
                'Water boils at 100°C.',
              ],
            ),
            const SizedBox(height: 14),
            const _PresentTenseCard(
              title: 'Present Continuous',
              definition: 'Describes actions happening right now or temporary actions around the present.',
              structure: 'Subject + am/is/are + Verb-ing',
              rules: [
                'Use am with I; is with he/she/it; are with you/we/they.',
                'Drop the final -e before adding -ing (make → making).',
                'Do not usually use with stative verbs like know, believe, or want.',
              ],
              examples: [
                'I am studying English right now.',
                'He is playing football.',
                'They are watching a movie.',
              ],
            ),
            const SizedBox(height: 14),
            const _PresentTenseCard(
              title: 'Present Perfect',
              definition: 'Describes past actions that have a result or connection to the present.',
              structure: 'Subject + have/has + Past Participle (V3)',
              rules: [
                'Use has with he/she/it; have with I/you/we/they.',
                'Do not mention a specific finished past time (like yesterday).',
                'Often used with already, just, yet, ever, never, since, and for.',
              ],
              examples: [
                'I have finished my homework.',
                'She has visited London.',
                'We have lived here for five years.',
              ],
            ),
            const SizedBox(height: 14),
            const _PresentTenseCard(
              title: 'Present Perfect Continuous',
              definition: 'Describes actions that started in the past and are still continuing now.',
              structure: 'Subject + have/has been + Verb-ing',
              rules: [
                'Use has been with he/she/it; have been with I/you/we/they.',
                'Use since for a starting point (since morning) and for for a duration (for two hours).',
                'Focuses on the duration or ongoing nature of the action.',
              ],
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
    required this.definition,
    required this.structure,
    required this.rules,
    required this.examples,
  });

  final String title;
  final String definition;
  final String structure;
  final List<String> rules;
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
            const SizedBox(height: 12),
            Text(
              'Definition',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              definition,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.35),
            ),
            const SizedBox(height: 12),
            Text(
              'Structure',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                structure,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Rules',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 6),
            for (final rule in rules)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.rule_outlined, size: 17, color: colors.secondary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        rule,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.35),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Text(
              'Examples',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 6),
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
