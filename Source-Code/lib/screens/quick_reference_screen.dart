import 'package:material_ui/material_ui.dart';

import '../widgets/pronunciation_button.dart';

class QuickReferenceScreen extends StatelessWidget {
  const QuickReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const sections = [
      (
        'Present Tenses',
        [
          ('Simple Present', 'Subject + Base Verb (+ s/es)', 'She writes daily.'),
          ('Present Continuous', 'Subject + am/is/are + Verb-ing', 'She is writing now.'),
          ('Present Perfect', 'Subject + have/has + V3', 'She has written a book.'),
          ('Present Perfect Continuous', 'Subject + have/has been + Verb-ing', 'She has been writing for an hour.'),
        ],
      ),
      (
        'Past Tenses',
        [
          ('Simple Past', 'Subject + Past Verb (V2)', 'She wrote yesterday.'),
          ('Past Continuous', 'Subject + was/were + Verb-ing', 'She was writing at 6 PM.'),
          ('Past Perfect', 'Subject + had + V3', 'She had written before dinner.'),
          ('Past Perfect Continuous', 'Subject + had been + Verb-ing', 'She had been writing all morning.'),
        ],
      ),
      (
        'Future Tenses',
        [
          ('Simple Future', 'Subject + will + Base Verb', 'She will write tomorrow.'),
          ('Future Continuous', 'Subject + will be + Verb-ing', 'She will be writing at 8 PM.'),
          ('Future Perfect', 'Subject + will have + V3', 'She will have written it by Friday.'),
          ('Future Perfect Continuous', 'Subject + will have been + Verb-ing', 'By noon, she will have been writing for 3 hours.'),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Reference'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'All 12 Tenses at a Glance',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Quick cheat sheet with structures and one-line examples.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 18),
            for (final section in sections) ...[
              Text(
                section.$1,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.primary,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Column(
                  children: [
                    for (var i = 0; i < section.$2.length; i++) ...[
                      if (i > 0) const Divider(height: 1, indent: 16, endIndent: 16),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              section.$2[i].$1,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              section.$2[i].$2,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'e.g. "${section.$2[i].$3}"',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontStyle: FontStyle.italic,
                                      color: colors.primary,
                                    ),
                                  ),
                                ),
                                PronunciationButton(text: section.$2[i].$3),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ],
        ),
      ),
    );
  }
}
