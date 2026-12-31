import 'package:material_ui/material_ui.dart';

import 'admin_dashboard_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    this.username = 'learner_tensiva',
    this.onLogout,
  });

  final String username;
  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const completedLessons = [
      'What is a Tense?',
      'Present Tenses (4 Forms)',
      'Past Tenses (4 Forms)',
      'Future Tenses (4 Forms)',
      'Sentence Formation Rules',
    ];

    const achievements = [
      (Icons.local_fire_department_rounded, '7-Day Streak', 'Practiced 7 days in a row'),
      (Icons.emoji_events_outlined, 'Quiz Master', 'Scored 100% on a Tense Quiz'),
      (Icons.menu_book_outlined, 'Grammar Explorer', 'Completed 5 tense modules'),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: colors.primaryContainer,
                    child: Icon(
                      Icons.person_rounded,
                      size: 36,
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '@$username',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${completedLessons.length} lessons completed • 1,940 pts',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Achievements',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                for (var i = 0; i < achievements.length; i++) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colors.secondaryContainer,
                      child: Icon(
                        achievements[i].$1,
                        size: 20,
                        color: colors.onSecondaryContainer,
                      ),
                    ),
                    title: Text(
                      achievements[i].$2,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(achievements[i].$3),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Completed Lessons',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                for (var i = 0; i < completedLessons.length; i++) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: const Icon(Icons.check_circle, color: Colors.green),
                    title: Text(
                      completedLessons[i],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AdminDashboardScreen(),
                ),
              );
            },
            icon: const Icon(Icons.admin_panel_settings_outlined),
            label: const Text('Open Admin Dashboard'),
          ),
          if (onLogout != null) ...[
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: onLogout,
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Log Out'),
            ),
          ],
        ],
      ),
    );
  }
}
