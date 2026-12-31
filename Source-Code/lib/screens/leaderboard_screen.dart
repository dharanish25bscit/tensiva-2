import 'package:material_ui/material_ui.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const rankings = [
      (1, 'Riya Sharma', '2,450 pts', '14-day streak'),
      (2, 'Arun Kumar', '2,180 pts', '11-day streak'),
      (3, 'You (Learner)', '1,940 pts', '7-day streak'),
      (4, 'Neha Patel', '1,720 pts', '6-day streak'),
      (5, 'Sam Daniel', '1,590 pts', '5-day streak'),
      (6, 'Maya Nair', '1,340 pts', '4-day streak'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Top Learners',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Rankings based on completed lessons, practice, and quiz points.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 18),
            Card(
              child: Column(
                children: [
                  for (var i = 0; i < rankings.length; i++) ...[
                    if (i > 0) const Divider(height: 1, indent: 64),
                    _RankingTile(
                      rank: rankings[i].$1,
                      name: rankings[i].$2,
                      points: rankings[i].$3,
                      streak: rankings[i].$4,
                      isCurrentUser: rankings[i].$1 == 3,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RankingTile extends StatelessWidget {
  const _RankingTile({
    required this.rank,
    required this.name,
    required this.points,
    required this.streak,
    required this.isCurrentUser,
  });

  final int rank;
  final String name;
  final String points;
  final String streak;
  final bool isCurrentUser;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    Color badgeColor;
    if (rank == 1) {
      badgeColor = const Color(0xFFFFB300);
    } else if (rank == 2) {
      badgeColor = const Color(0xFF90A4AE);
    } else if (rank == 3) {
      badgeColor = const Color(0xFFCD7F32);
    } else {
      badgeColor = colors.surfaceContainerHighest;
    }

    return Container(
      color: isCurrentUser ? colors.primaryContainer.withValues(alpha: 0.35) : null,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: badgeColor,
          foregroundColor: rank <= 3 ? Colors.white : colors.onSurfaceVariant,
          child: Text(
            '#$rank',
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
          ),
        ),
        title: Text(
          name,
          style: TextStyle(
            fontWeight: isCurrentUser ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
        subtitle: Text(streak),
        trailing: Text(
          points,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: colors.primary,
          ),
        ),
      ),
    );
  }
}
