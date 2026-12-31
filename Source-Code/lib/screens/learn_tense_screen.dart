import 'package:material_ui/material_ui.dart';

import 'conversations_screen.dart';
import 'future_tenses_screen.dart';
import 'past_tenses_screen.dart';
import 'present_tenses_screen.dart';
import 'quick_reference_screen.dart';

class LearnTenseScreen extends StatelessWidget {
  const LearnTenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Text(
            'Learn Tense',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Understand how verbs show time with simple examples.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.lightbulb_outline, color: colors.onPrimaryContainer),
                    const SizedBox(width: 8),
                    Text(
                      'What is a Tense?',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'A tense tells us WHEN an action happens: in the past (already happened), '
                  'in the present (happening now or regularly), or in the future (will happen later).',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onPrimaryContainer,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _TenseCard(
            icon: Icons.history_rounded,
            title: 'Past Tense',
            description: 'Used for actions that already happened.',
            examples: const [
              'I walked to school yesterday.',
              'She finished her homework last night.',
              'They played cricket on Sunday.',
            ],
            onExplore: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const PastTensesScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 14),
          _TenseCard(
            icon: Icons.schedule_rounded,
            title: 'Present Tense',
            description: 'Used for actions happening now or every day.',
            examples: const [
              'I walk to school every day.',
              'She is reading a book right now.',
              'The sun rises in the east.',
            ],
            onExplore: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const PresentTensesScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 14),
          _TenseCard(
            icon: Icons.rocket_launch_outlined,
            title: 'Future Tense',
            description: 'Used for actions that will happen later.',
            examples: const [
              'I will walk to school tomorrow.',
              'She will visit her grandmother next week.',
              'They are going to start a new project.',
            ],
            onExplore: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const FutureTensesScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.add_circle_outline, color: colors.onPrimaryContainer),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Positive Sentence Formation',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'Statements that affirm an action or state.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Subject + Helping Verb (if needed) + Main Verb + Object',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '• Present: She reads a book every day.',
                    style: TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Present Continuous: They are playing football.',
                    style: TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Past: He finished his project yesterday.',
                    style: TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Future: We will visit the museum tomorrow.',
                    style: TextStyle(height: 1.45),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colors.errorContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.remove_circle_outline, color: colors.onErrorContainer),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Negative Sentence Formation',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'Statements that deny or negate an action using "not".',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: colors.errorContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Subject + Helping Verb + not + Main Verb + Object',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.onErrorContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '• Present: She does not read a book every day.',
                    style: TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Present Continuous: They are not playing football.',
                    style: TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Past: He did not finish his project yesterday.',
                    style: TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Future: We will not visit the museum tomorrow.',
                    style: TextStyle(height: 1.45),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colors.tertiaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.help_outline, color: colors.onTertiaryContainer),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Question Formation',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'Place the helping verb before the subject to ask questions.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: colors.tertiaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '(Wh-word) + Helping Verb + Subject + Main Verb + Object?',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.onTertiaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '• Simple Present: Does she read a book every day?',
                    style: TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Present Continuous: Are they playing football?',
                    style: TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Simple Past: Did he finish his project yesterday?',
                    style: TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Present Perfect: Have you completed the lesson?',
                    style: TextStyle(height: 1.45),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Simple Future: Will we visit the museum tomorrow?',
                    style: TextStyle(height: 1.45),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const ConversationsScreen(),
                ),
              );
            },
            icon: const Icon(Icons.forum_outlined),
            label: const Text('Everyday Conversation Examples'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const QuickReferenceScreen(),
                ),
              );
            },
            icon: const Icon(Icons.table_chart_outlined),
            label: const Text('All 12 Tenses Quick Reference'),
          ),
        ],
      ),
    );
  }
}

class _TenseCard extends StatelessWidget {
  const _TenseCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.examples,
    this.onExplore,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<String> examples;
  final VoidCallback? onExplore;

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
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: colors.onSecondaryContainer),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        description,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            for (final example in examples)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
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
            if (onExplore != null) ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: onExplore,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('Explore all 4 forms'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
