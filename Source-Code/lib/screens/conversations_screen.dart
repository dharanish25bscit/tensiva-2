import 'package:material_ui/material_ui.dart';

class ConversationsScreen extends StatelessWidget {
  const ConversationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Everyday Conversations'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Real-Life English Dialogues',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'See how different tenses are used naturally in daily conversations.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            const _ConversationCard(
              title: 'At a Coffee Shop',
              icon: Icons.coffee_outlined,
              lines: [
                _DialogueLine(
                  speaker: 'Alex',
                  text: 'Hi! Do you usually come here in the morning?',
                  tense: 'Simple Present',
                ),
                _DialogueLine(
                  speaker: 'Maya',
                  text: 'Yes, I grab a coffee here before work every day.',
                  tense: 'Simple Present',
                ),
                _DialogueLine(
                  speaker: 'Alex',
                  text: 'Nice! I am waiting for my friend right now.',
                  tense: 'Present Continuous',
                ),
                _DialogueLine(
                  speaker: 'Maya',
                  text: 'Oh, I will sit by the window then. Enjoy your coffee!',
                  tense: 'Simple Future',
                ),
              ],
            ),
            const SizedBox(height: 14),
            const _ConversationCard(
              title: 'Talking About Yesterday',
              icon: Icons.history_rounded,
              lines: [
                _DialogueLine(
                  speaker: 'Sam',
                  text: 'Did you watch the match last night?',
                  tense: 'Simple Past',
                ),
                _DialogueLine(
                  speaker: 'Riya',
                  text: 'No, I was studying for my English test.',
                  tense: 'Past Continuous',
                ),
                _DialogueLine(
                  speaker: 'Sam',
                  text: 'By the time I reached home, the match had already ended.',
                  tense: 'Past Perfect',
                ),
                _DialogueLine(
                  speaker: 'Riya',
                  text: 'I have watched the highlights this morning—it was great!',
                  tense: 'Present Perfect',
                ),
              ],
            ),
            const SizedBox(height: 14),
            const _ConversationCard(
              title: 'Planning a Weekend Trip',
              icon: Icons.luggage_outlined,
              lines: [
                _DialogueLine(
                  speaker: 'Arun',
                  text: 'What will you be doing this Saturday morning?',
                  tense: 'Future Continuous',
                ),
                _DialogueLine(
                  speaker: 'Neha',
                  text: 'We will leave for the hills at 7 AM.',
                  tense: 'Simple Future',
                ),
                _DialogueLine(
                  speaker: 'Arun',
                  text: 'By noon, you will have arrived at the resort!',
                  tense: 'Future Perfect',
                ),
                _DialogueLine(
                  speaker: 'Neha',
                  text: 'Yes, and we have been planning this trip for weeks.',
                  tense: 'Present Perfect Continuous',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogueLine {
  const _DialogueLine({
    required this.speaker,
    required this.text,
    required this.tense,
  });

  final String speaker;
  final String text;
  final String tense;
}

class _ConversationCard extends StatelessWidget {
  const _ConversationCard({
    required this.title,
    required this.icon,
    required this.lines,
  });

  final String title;
  final IconData icon;
  final List<_DialogueLine> lines;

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
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 20, color: colors.onPrimaryContainer),
                ),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            for (final line in lines) ...[
              Text(
                '${line.speaker}: "${line.text}"',
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
              ),
              const SizedBox(height: 4),
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  line.tense,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
