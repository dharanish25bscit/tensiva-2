import 'package:material_ui/material_ui.dart';

import '../widgets/pronunciation_button.dart';

class SpeakingPracticeScreen extends StatefulWidget {
  const SpeakingPracticeScreen({super.key});

  @override
  State<SpeakingPracticeScreen> createState() => _SpeakingPracticeScreenState();
}

class _SpeakingSentence {
  const _SpeakingSentence({
    required this.situation,
    required this.tenseLabel,
    required this.sentence,
    required this.tip,
  });

  final String situation;
  final String tenseLabel;
  final String sentence;
  final String tip;
}

class _SpeakingPracticeScreenState extends State<SpeakingPracticeScreen> {
  static const _sentences = <_SpeakingSentence>[
    _SpeakingSentence(
      situation: 'Morning Routine',
      tenseLabel: 'Simple Present',
      sentence: 'I usually wake up at six and make a cup of tea.',
      tip: 'Keep a steady rhythm and stress "usually" and "six".',
    ),
    _SpeakingSentence(
      situation: 'At Work or Class',
      tenseLabel: 'Present Continuous',
      sentence: 'I am working on a new project right now.',
      tip: 'Blend "I am" softly as "I\'m" for natural speech.',
    ),
    _SpeakingSentence(
      situation: 'Sharing Updates',
      tenseLabel: 'Present Perfect',
      sentence: 'I have already finished my homework for today.',
      tip: 'Emphasize "already" to highlight completion.',
    ),
    _SpeakingSentence(
      situation: 'Talking About Yesterday',
      tenseLabel: 'Simple Past',
      sentence: 'We met our friends at the cafe yesterday evening.',
      tip: 'Pronounce "met" clearly with a short "e" sound.',
    ),
    _SpeakingSentence(
      situation: 'Explaining an Interruption',
      tenseLabel: 'Past Continuous',
      sentence: 'I was walking home when it started to rain.',
      tip: 'Pause slightly before "when" to separate the two clauses.',
    ),
    _SpeakingSentence(
      situation: 'Making Plans',
      tenseLabel: 'Simple Future',
      sentence: 'I will call you as soon as I reach home.',
      tip: 'Practice saying "will" lightly so the sentence flows smoothly.',
    ),
    _SpeakingSentence(
      situation: 'At a Store',
      tenseLabel: 'Question Form',
      sentence: 'Could you please show me where the notebooks are?',
      tip: 'Raise your pitch slightly at the end for a polite question.',
    ),
    _SpeakingSentence(
      situation: 'Long-Term Progress',
      tenseLabel: 'Present Perfect Continuous',
      sentence: 'I have been practicing English speaking for three months.',
      tip: 'Stress "practicing" and "three months" to show duration.',
    ),
  ];

  final Set<int> _practicedIndices = {};
  int? _recordingIndex;

  void _toggleRecording(int index) {
    setState(() {
      if (_recordingIndex == index) {
        _recordingIndex = null;
        _practicedIndices.add(index);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Great job! Sentence marked as practiced.'),
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        _recordingIndex = index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final practicedCount = _practicedIndices.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Speaking Practice'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Speak Everyday English',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Listen, repeat aloud, and build confidence across tenses.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (practicedCount > 0)
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _practicedIndices.clear();
                        _recordingIndex = null;
                      });
                    },
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text('Reset'),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.record_voice_over_outlined,
                        color: colors.onPrimaryContainer,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Practiced: $practicedCount / ${_sentences.length} sentences',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: practicedCount / _sentences.length,
                      minHeight: 7,
                      backgroundColor: colors.onPrimaryContainer.withValues(alpha: 0.18),
                      valueColor: AlwaysStoppedAnimation<Color>(colors.onPrimaryContainer),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            for (var i = 0; i < _sentences.length; i++) ...[
              _buildSentenceCard(context, i, _sentences[i]),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSentenceCard(
    BuildContext context,
    int index,
    _SpeakingSentence item,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isPracticed = _practicedIndices.contains(index);
    final isRecording = _recordingIndex == index;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${item.situation} • ${item.tenseLabel}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.primary,
                    ),
                  ),
                ),
                if (isPracticed)
                  const Icon(Icons.check_circle, size: 20, color: Colors.green),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    '"${item.sentence}"',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                  ),
                ),
                PronunciationButton(text: item.sentence),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Tip: ${item.tip}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                FilledButton.tonalIcon(
                  onPressed: () => _toggleRecording(index),
                  icon: Icon(
                    isRecording ? Icons.stop_rounded : Icons.mic_none_rounded,
                  ),
                  label: Text(isRecording ? 'Stop & Save' : 'Practice Aloud'),
                ),
                const SizedBox(width: 10),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      if (isPracticed) {
                        _practicedIndices.remove(index);
                      } else {
                        _practicedIndices.add(index);
                      }
                    });
                  },
                  icon: Icon(
                    isPracticed
                        ? Icons.check_box_rounded
                        : Icons.check_box_outline_blank_rounded,
                    size: 20,
                  ),
                  label: Text(isPracticed ? 'Done' : 'Mark Done'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
