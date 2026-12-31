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
              'Definition, structure, rules, and examples for each form.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            const _PastTenseCard(
              title: 'Simple Past',
              definition: 'Describes completed actions that happened at a specific time in the past.',
              structure: 'Subject + Past Verb (V2)',
              rules: [
                'Add -ed to regular verbs (walk → walked); learn irregular verbs (go → went).',
                'Use did / did not + base verb for questions and negatives.',
                'Often used with yesterday, last night, ago, and in 2020.',
              ],
              examples: [
                'I visited my friend yesterday.',
                'She cooked dinner last night.',
                'They watched a movie on Sunday.',
              ],
            ),
            const SizedBox(height: 14),
            const _PastTenseCard(
              title: 'Past Continuous',
              definition: 'Describes an ongoing action that was happening at a specific moment in the past.',
              structure: 'Subject + was/were + Verb-ing',
              rules: [
                'Use was with I/he/she/it; were with you/we/they.',
                'Often paired with Simple Past using when or while.',
                'Shows an action in progress before or during another event.',
              ],
              examples: [
                'I was reading when the phone rang.',
                'She was walking to school at 8 AM.',
                'They were playing football all evening.',
              ],
            ),
            const SizedBox(height: 14),
            const _PastTenseCard(
              title: 'Past Perfect',
              definition: 'Describes an action that was completed before another action or time in the past.',
              structure: 'Subject + had + Past Participle (V3)',
              rules: [
                'Use had with all subjects (I, you, he, she, it, we, they).',
                'Always use the past participle (V3) form of the main verb.',
                'Often used with before, after, already, and by the time.',
              ],
              examples: [
                'I had finished my homework before dinner.',
                'The train had left when we arrived.',
                'She had already seen that film.',
              ],
            ),
            const SizedBox(height: 14),
            const _PastTenseCard(
              title: 'Past Perfect Continuous',
              definition: 'Describes an ongoing action that continued up to another point in the past.',
              structure: 'Subject + had been + Verb-ing',
              rules: [
                'Use had been with all subjects.',
                'Use for to show duration and since to show the starting point.',
                'Emphasizes how long the earlier action had been happening.',
              ],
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
