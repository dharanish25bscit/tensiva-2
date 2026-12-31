import 'package:material_ui/material_ui.dart';

class LearningLevelsScreen extends StatefulWidget {
  const LearningLevelsScreen({super.key});

  @override
  State<LearningLevelsScreen> createState() => _LearningLevelsScreenState();
}

class _LearningLevelsScreenState extends State<LearningLevelsScreen> {
  String _selectedLevel = 'Beginner';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const levels = [
      (
        'Beginner',
        Icons.eco_outlined,
        'Build a strong foundation with core everyday tenses.',
        [
          'What is a Tense?',
          'Simple Present, Simple Past & Simple Future',
          'Basic positive & negative sentences',
        ],
      ),
      (
        'Intermediate',
        Icons.trending_up_rounded,
        'Describe ongoing actions, recent events, and ask questions.',
        [
          'Present, Past & Future Continuous',
          'Present Perfect & Question formation',
          'Everyday conversation dialogues',
        ],
      ),
      (
        'Advanced',
        Icons.workspace_premium_outlined,
        'Master complex timelines and sound fluent in every situation.',
        [
          'Past Perfect & Future Perfect',
          'All 3 Perfect Continuous forms',
          'Error correction & mastery quizzes',
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning Levels'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Choose Your Level',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Select a learning path that matches your comfort with English tenses.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 18),
            for (final level in levels) ...[
              _buildLevelCard(
                context,
                title: level.$1,
                icon: level.$2,
                description: level.$3,
                topics: level.$4,
                isSelected: _selectedLevel == level.$1,
                onSelect: () {
                  setState(() => _selectedLevel = level.$1);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${level.$1} level selected')),
                  );
                },
              ),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLevelCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required String description,
    required List<String> topics,
    required bool isSelected,
    required VoidCallback onSelect,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: isSelected
            ? BorderSide(color: colors.primary, width: 2)
            : BorderSide.none,
      ),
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
                    color: isSelected
                        ? colors.primaryContainer
                        : colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: isSelected
                        ? colors.onPrimaryContainer
                        : colors.onSecondaryContainer,
                  ),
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
                if (isSelected)
                  Icon(Icons.check_circle, color: colors.primary),
              ],
            ),
            const SizedBox(height: 12),
            for (final topic in topics)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '• $topic',
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.35),
                ),
              ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: isSelected
                  ? FilledButton(
                      onPressed: onSelect,
                      child: const Text('Selected'),
                    )
                  : OutlinedButton(
                      onPressed: onSelect,
                      child: const Text('Select Level'),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
