import 'package:material_ui/material_ui.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Manage Tensiva',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Oversee users, lessons, quiz questions, and learning content.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            const Row(
              children: [
                Expanded(
                  child: _AdminStatCard(
                    icon: Icons.people_outline,
                    label: 'Total Users',
                    value: '128',
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _AdminStatCard(
                    icon: Icons.menu_book_outlined,
                    label: 'Lessons',
                    value: '12',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Expanded(
                  child: _AdminStatCard(
                    icon: Icons.quiz_outlined,
                    label: 'Quiz Questions',
                    value: '45',
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _AdminStatCard(
                    icon: Icons.article_outlined,
                    label: 'Guides & Dialogues',
                    value: '18',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              'Management',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            const _ManageCard(
              icon: Icons.manage_accounts_outlined,
              title: 'Manage Users',
              subtitle: 'View accounts, roles, streaks, and deactivate users.',
              actionLabel: 'View Users',
            ),
            const SizedBox(height: 10),
            const _ManageCard(
              icon: Icons.library_books_outlined,
              title: 'Manage Lessons',
              subtitle: 'Add, edit, or organize Present, Past, and Future tense lessons.',
              actionLabel: 'Edit Lessons',
            ),
            const SizedBox(height: 10),
            const _ManageCard(
              icon: Icons.quiz_outlined,
              title: 'Manage Quiz Questions',
              subtitle: 'Create MCQs, fill-in-the-blanks, and error-correction items.',
              actionLabel: 'Edit Questions',
            ),
            const SizedBox(height: 10),
            const _ManageCard(
              icon: Icons.forum_outlined,
              title: 'Manage Learning Content',
              subtitle: 'Update conversation examples, quick references, and rules.',
              actionLabel: 'Edit Content',
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminStatCard extends StatelessWidget {
  const _AdminStatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: colors.onPrimaryContainer),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _ManageCard extends StatelessWidget {
  const _ManageCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String actionLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors.secondaryContainer,
          child: Icon(icon, size: 20, color: colors.onSecondaryContainer),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: TextButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$title panel opened')),
            );
          },
          child: Text(actionLabel),
        ),
      ),
    );
  }
}
