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
              'Definition, structure, rules, and examples for each form.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            const _FutureTenseCard(
              title: 'Simple Future',
              definition: 'Describes actions, promises, quick decisions, or predictions about the future.',
              structure: 'Subject + will + Base Verb',
              rules: [
                'Use will + base verb (no -s, -ed, or -ing) for all subjects.',
                'Use will not (won\'t) for negative sentences.',
                'Place will before the subject to form questions.',
              ],
              examples: [
                'I will call you tomorrow.',
                'She will visit her parents next week.',
                'It will rain this evening.',
              ],
            ),
            const SizedBox(height: 14),
            const _FutureTenseCard(
              title: 'Future Continuous',
              definition: 'Describes an ongoing action that will be in progress at a specific time in the future.',
              structure: 'Subject + will be + Verb-ing',
              rules: [
                'Use will be + verb-ing for all subjects.',
                'Use will not be (won\'t be) for negatives.',
                'Often used with future time markers like at 8 PM tomorrow or this time next week.',
              ],
              examples: [
                'I will be studying at 8 PM tonight.',
                'He will be traveling to Delhi tomorrow.',
                'They will be waiting at the gate.',
              ],
            ),
            const SizedBox(height: 14),
            const _FutureTenseCard(
              title: 'Future Perfect',
              definition: 'Describes an action that will be completed before a specific time or event in the future.',
              structure: 'Subject + will have + Past Participle (V3)',
              rules: [
                'Use will have + past participle (V3) for all subjects.',
                'Commonly used with by, by the time, and before.',
                'Focuses on completion prior to a future deadline.',
              ],
              examples: [
                'I will have finished my project by Friday.',
                'She will have graduated by next year.',
                'They will have arrived before sunset.',
              ],
            ),
            const SizedBox(height: 14),
            const _FutureTenseCard(
              title: 'Future Perfect Continuous',
              definition: 'Shows how long an ongoing action will have continued at a specific point in the future.',
              structure: 'Subject + will have been + Verb-ing',
              rules: [
                'Use will have been + verb-ing for all subjects.',
                'Usually paired with by ... for ... to express duration.',
                'Highlights the continuous effort leading up to a future moment.',
              ],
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
